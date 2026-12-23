/*
 * 用本机 Edge(Chromium) headless + CDP 给网页版截图并收集控制台报错
 * 用法：node app/dev/web_snaps.js [outDir] [url]
 */
const { spawn } = require('child_process');
const fs = require('fs'), path = require('path'), os = require('os');

const OUT = path.resolve(process.argv[2] || path.join(__dirname, '..', '..', 'web_shots'));
const URL = process.argv[3] || 'http://127.0.0.1:8765/index.html';
const PORT = 9400 + Math.floor(Math.random() * 500);
const EDGE = 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe';
const profile = path.join(os.tmpdir(), 'xc-edge-prof-' + Date.now());

fs.mkdirSync(OUT, { recursive: true });

function sleep(ms) { return new Promise(r => setTimeout(r, ms)); }

async function main() {
  const proc = spawn(EDGE, [
    '--headless=new', '--disable-gpu', '--no-first-run', '--no-default-browser-check', '--hide-scrollbars',
    '--remote-debugging-port=' + PORT, '--user-data-dir=' + profile, '--window-size=390,844', 'about:blank'
  ], { stdio: 'ignore' });
  let wsUrl = null;
  for (let i = 0; i < 60; i++) {
    await sleep(250);
    try {
      const r = await fetch('http://127.0.0.1:' + PORT + '/json/list');
      const list = await r.json();
      const pg = list.find(t => t.type === 'page');
      if (pg) { wsUrl = pg.webSocketDebuggerUrl; break; }
    } catch (e) { }
  }
  if (!wsUrl) { try { require('child_process').execSync('taskkill /pid ' + proc.pid + ' /T /F', { stdio: 'ignore' }); } catch (e) { } throw new Error('无法连接 Edge CDP'); }

  const ws = new WebSocket(wsUrl);
  await new Promise((res, rej) => { ws.onopen = res; ws.onerror = rej; });
  let id = 0; const pending = {}; const consoleMsgs = []; const errors = [];
  ws.onmessage = (ev) => {
    const m = JSON.parse(ev.data);
    if (m.id && pending[m.id]) { const p = pending[m.id]; delete pending[m.id]; m.error ? p.rej(new Error(m.error.message)) : p.res(m.result); return; }
    if (m.method === 'Runtime.consoleAPICalled') {
      const t = (m.params.args || []).map(a => a.value !== undefined ? String(a.value) : (a.description || a.type)).join(' ');
      consoleMsgs.push('[' + m.params.type + '] ' + t);
    }
    if (m.method === 'Runtime.exceptionThrown') {
      const d = m.params.exceptionDetails;
      errors.push('EXCEPTION: ' + (d.exception && d.exception.description || d.text) + ' @' + (d.url || '') + ':' + d.lineNumber);
    }
    if (m.method === 'Log.entryAdded') {
      const e = m.params.entry;
      if (e.level === 'error' || e.level === 'warning') { consoleMsgs.push('[' + e.level + '] ' + e.text + ' ' + (e.url || '')); }
    }
  };
  const send = (method, params) => new Promise((res, rej) => { const i = ++id; pending[i] = { res, rej }; ws.send(JSON.stringify({ id: i, method, params: params || {} })); });
  const evalJs = async (expr) => {
    const r = await send('Runtime.evaluate', { expression: expr, awaitPromise: true, returnByValue: true, userGesture: true });
    if (r.exceptionDetails) { errors.push('EVAL: ' + expr.slice(0, 60) + ' -> ' + (r.exceptionDetails.exception && r.exceptionDetails.exception.description || r.exceptionDetails.text)); return null; }
    return r.result ? r.result.value : null;
  };
  const DSF = Number(process.env.XC_DSF || 2); const setMetrics = (w, h, mobile) => send('Emulation.setDeviceMetricsOverride', { width: w, height: h, deviceScaleFactor: DSF, mobile: !!mobile });
  const setScheme = (s) => send('Emulation.setEmulatedMedia', { features: [{ name: 'prefers-color-scheme', value: s }] });

  await send('Page.enable'); await send('Runtime.enable'); await send('Log.enable');
  await setMetrics(390, 844, true); await setScheme('dark');
  await send('Page.navigate', { url: URL });
  await sleep(1200);

  // 场景：由调用者传入 --plan 文件（JS 模块导出 steps）
  const planFile = process.argv[4];
  const shot = async (name) => {
    const r = await send('Page.captureScreenshot', { format: 'png', captureBeyondViewport: false });
    fs.writeFileSync(path.join(OUT, name + '.png'), Buffer.from(r.data, 'base64'));
    console.log('shot ->', name + '.png');
  };
  if (planFile) {
    const steps = require(path.resolve(planFile));
    for (const st of steps) {
      if (st.scheme) { await setScheme(st.scheme); await sleep(120); }
      if (st.width) { await setMetrics(st.width, st.height || 844, st.mobile !== false); await sleep(120); }
      if (st.eval) { const v = await evalJs(st.eval); if (st.print) { console.log('[' + (st.name || 'eval') + '] =>', JSON.stringify(v)); } }
      if (st.scroll !== undefined) { await evalJs('window.scrollTo(0,' + st.scroll + ')'); await sleep(180); }
      if (st.wait) { await sleep(st.wait); }
      if (st.shot) { await sleep(150); await shot(st.shot); }
    }
  } else {
    await shot('home');
  }
  console.log('--- console ---');
  consoleMsgs.slice(0, 60).forEach(m => console.log(m));
  if (errors.length) { console.log('--- EXCEPTIONS ---'); errors.forEach(e => console.log(e)); }
  ws.close(); try { require('child_process').execSync('taskkill /pid ' + proc.pid + ' /T /F', { stdio: 'ignore' }); } catch (e) { } proc.kill();
  await sleep(300);
  process.exit(errors.length ? 2 : 0);
}
main().catch(e => { console.error('FAIL', e); process.exit(1); });
