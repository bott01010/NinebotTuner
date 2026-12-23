// 模拟车端 peer：验证 handshake(5B → 3×5D 试探 → 5C → 确认 → 5D AUTH) + 读写寄存器
const fs = require('fs'), vm = require('vm'), nc = require('crypto');
const store = {};
const ctx = {
  console, setTimeout, clearTimeout, Math, Date, Promise, Uint8Array, ArrayBuffer, DataView, crypto: nc.webcrypto,
  localStorage: { getItem: k => (k in store ? store[k] : null), setItem: (k, v) => { store[k] = String(v); } }
};
vm.createContext(ctx);
vm.runInContext(fs.readFileSync(__dirname + '/app/web/protocol.js', 'utf8'), ctx);
const XP = ctx.XCProtocol;
const hex = XP.bytesToHex, unhex = XP.hexToBytes;
const X = new XP.Crypto('x');

const NAME = 'NB-9F3K2A1B';
const AUTH_PARAM = unhex('00112233445566778899aabbccddeeff');
const SN = 'TSTX1234567890'; // 14 bytes

// ---------- 假 GATT ----------
const rxListeners = [];
const rx = {
  addEventListener(t, f) { rxListeners.push(f); }, removeEventListener() { },
  async startNotifications() { return this; }
};
function emit(u8) { if(!rxListeners.length) console.log("[mock] no rx listener"); const ev = { target: { value: new DataView(u8.buffer, u8.byteOffset, u8.byteLength) } }; rxListeners.slice().forEach(f => f(ev)); }
const tx = { async writeValueWithoutResponse(b) { try { peerRx(b); } catch (e) { console.log('PEER ERR', e.message, e.stack.split('\n')[1]); } }, async writeValueWithResponse(b) { try { peerRx(b); } catch (e) { console.log('PEER ERR', e.message); } } };
const server = { async getPrimaryService() { return { async getCharacteristic(u) { return u === XP.NUS.tx ? tx : rx; } }; } };
const device = { id: 'mock', name: NAME, gatt: { connected: false, async connect() { this.connected = true; return server; }, disconnect() { } }, addEventListener() { } };

// ---------- 车端 ----------
const nameCrypto = new XP.Crypto(NAME); nameCrypto.establishNameSession(AUTH_PARAM);
let pwdCrypto = null, vCtr = 1, pairedOnce = false;
function vSend(c, frame) { const out = c.encryptFrame(vCtr++, frame); console.log("[peer] send ctr="+(vCtr-1)+" len="+out.length); setTimeout(() => emit(out), 12); }
function frame5(dst, cmd, arg, payload) {
  const f = new Uint8Array(7 + payload.length); f.set([0x5a, 0xa5, payload.length, dst, 0x3e, cmd, arg], 0); f.set(payload, 7); return f;
}
function tryKey(lastCrypto) {
  // 尝试用已知会话解帧
  const raw = lastRawFrame;
  if (pwdCrypto) { const r = pwdCrypto.decryptFrame(raw); if (r.macOk) return ['pwd', pwdCrypto, r]; }
  const r2 = nameCrypto.decryptFrame(raw); if (r2.macOk) return ['name', nameCrypto, r2];
  // 试探帧是用 pwd 加密的
  if (pwdCrypto) { const r3 = pwdCrypto.decryptFrame(raw); if (r3.macOk) return ['pwd', pwdCrypto, r3]; }
  return [null, null, null];
}
let lastRawFrame = null;
let decay = 0;
function peerRx(buf) {
  const raw = new Uint8Array(buf);
  if (raw.length === 13) {
    // PRE_COMM
    const plain = nameCrypto.decryptPreComm(raw);
    if (plain[5] !== 0x5b) throw new Error('bad pre');
    const reply = new Uint8Array(37);
    reply.set([0x5a, 0xa5, 30, 0x04, 0x3e, 0x5b, 0x00], 0);
    reply.set(AUTH_PARAM, 7);
    reply.set(Buffer.from(SN), 23);
    const enc = nameCrypto.encryptPreComm(reply);
    setTimeout(() => emit(enc), 12);
    return;
  }
  lastRawFrame = raw;
  const [tag, c, r] = tryKey();
  if (!r) { console.log('[peer] cannot decrypt TX', hex(raw)); return; }
  const p = r.plain, cmd = p[5];
  console.log('[peer] got cmd=0x' + cmd.toString(16) + ' ctr=' + r.ctr + ' via=' + tag + ' plain=' + hex(p).slice(0, 40));
  if (cmd === 0x5d) {
    // 试探(用 pwdCrypto 但 pwdCrypto 尚未存在) 或 正式认证
    if (tag === 'pwd' && pairedOnce) {
      const ok = hex(p.subarray(7, 21)) === hex(Buffer.from(SN));
      vSend(c, frame5(0x04, 0x5d, ok ? 1 : 2, []));
    } else {
      // 试探阶段：拒绝（用名字会话回复）
      vSend(nameCrypto, frame5(0x04, 0x5d, 2, []));
    }
  } else if (cmd === 0x5c) {
    if (tag !== 'name') { console.log('[peer] 5C must be under name session!'); return; }
    const randomC = p.subarray(7, 39);
    pwdCrypto = new XP.Crypto(NAME); pwdCrypto.setSession(new Uint8Array(randomC.subarray(0, 16)), AUTH_PARAM);
    console.log('[peer] SET_PWD ok; replying status=0, then confirming after 900ms');
    vSend(nameCrypto, frame5(0x04, 0x5c, 0, []));
    setTimeout(() => { pairedOnce = true; vSend(nameCrypto, frame5(0x04, 0x5c, 1, [])); }, 900);
  } else if (cmd === 0x01) {
    const board = p[4], reg = p[6], val = 0x1200 ^ reg;
    const rf = frame5(board, 0x04, reg, [val & 255, (val >> 8) & 255]); console.log("[mock] read board="+board+" reg="+reg.toString(16)+" frame="+hex(rf)); vSend(pwdCrypto, rf);
  } else if (cmd === 0x02 || cmd === 0x03) {
    const board = p[4], reg = p[6];
    const f = frame5(board, 0x05, reg, [0]);
    if (cmd === 0x02) vSend(pwdCrypto, f);
  }
}

// ---------- 客户端 ----------
(async () => {
  const logs = [];
  const session = new XP.Session(m => { logs.push(m); global.__logs=logs; });
  const t0 = Date.now();
  await session.attachDevice(device);
  console.log('== 握手完成 用时', Date.now() - t0, 'ms paired=', session.paired, 'sn=' + session.sn, 'txCtr=' + session.txCtr);
  const oh=session._handleRawFrame.bind(session); session._handleRawFrame=function(raw){ try{ const d=this.crypto.decryptFrame(raw); console.log("[cli] RX raw", hex(raw), "mac", d.macOk, "plain", hex(d.plain), "ctr", d.ctr); }catch(e){ console.log("[cli] RX err", e.message); } return oh(raw); }; const r = await session.readReg(0x01, 0x5a, 2);
  console.log('readReg -> raw=' + hex(r.raw) + ' value=0x' + r.value.toString(16) + ' expect=0x' + (0x1200 ^ 0x5a).toString(16));
  const w = await session.writeReg(0x20, 0x0200, 0x00f0, 2);
  console.log('writeReg -> status=' + w.status);
  const r2 = await session.readReg(0x01, 0x5a, 2);
  console.log('readReg2 ok=' + (r2.value === (0x1200 ^ 0x5a)));
  console.log('cached key:', Object.keys(store));
  // 第二次连接：应走缓存密钥，不再发 5C
  session.disconnect();
  const s2 = new XP.Session(m => logs.push('2:' + m));
  const ok2 = await s2.attachDevice(device);
  console.log('== 第二次连接(newPair=' + ok2.newPair + ', paired=' + s2.paired + ') 用例', Date.now() - t0, 'ms');
  console.log('---- logs ----'); logs.forEach(l => console.log(' ', l));
  process.exit(0);
})().catch(e => { console.error('FAIL', e && e.stack || e); const L=global.__logs||[]; L.forEach(l=>console.log('  '+l)); process.exit(1); });
