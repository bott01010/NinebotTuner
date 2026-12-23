// 通过 WebView 远程调试端口在 APK 内执行 JS（验证原生桥 & 页面交互）
// 用法：node app/dev/apk_cdp.js <port> <expr1> <expr2> ...
const port = process.argv[2] || '9555';
const exprs = process.argv.slice(3);

async function main() {
  const list = await (await fetch('http://127.0.0.1:' + port + '/json/list')).json();
  const pg = list.find(t => t.type === 'page') || list[0];
  if (!pg) { throw new Error('no page'); }
  console.log('target:', pg.title, '|', pg.url);
  const ws = new WebSocket(pg.webSocketDebuggerUrl);
  await new Promise((res, rej) => { ws.onopen = res; ws.onerror = rej; });
  let id = 0; const pending = {};
  ws.onmessage = (ev) => {
    const m = JSON.parse(ev.data);
    if (m.id && pending[m.id]) { const p = pending[m.id]; delete pending[m.id]; m.error ? p.rej(new Error(m.error.message)) : p.res(m.result); }
  };
  const send = (method, params) => new Promise((res, rej) => { const i = ++id; pending[i] = { res, rej }; ws.send(JSON.stringify({ id: i, method, params: params || {} })); });
  await send('Runtime.enable');
  for (const ex of exprs) {
    if (ex.startsWith('wait:')) { await new Promise(r => setTimeout(r, Number(ex.slice(5)))); continue; }
    const r = await send('Runtime.evaluate', { expression: ex, awaitPromise: true, returnByValue: true, userGesture: true });
    const v = r.exceptionDetails ? ('EXCEPTION: ' + (r.exceptionDetails.exception && r.exceptionDetails.exception.description || r.exceptionDetails.text)) : JSON.stringify(r.result && r.result.value);
    console.log('>>', ex.slice(0, 70), '\n   =>', v);
  }
  ws.close();
}
main().catch(e => { console.error('FAIL', e.message); process.exit(1); });
