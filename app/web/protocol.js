/*
 * 原厂控蓝牙调参 · 协议层
 * ---------------------------------------------------------------
 * 1) 纯 JS 的 SHA-1 / AES-128（不依赖 WebCrypto，file:// / WKWebView 都可用）
 * 2) 九号 Encryption2（5B 预通信 → 5C 配对 → 5D 认证 → CTR+MAC 加密帧）
 * 3) 5A A5 寄存器帧（0x01 读 / 0x02 写带应答 / 0x03 写无应答 / 0x04 读应答 / 0x05 写应答）
 *
 * 协议细节来自对 XiaoChen_2.0.apk 内存中解密出来的 dex 的静态还原：
 *   NUS 6e400001.. / TX 6e400002.. / RX 6e400003..
 *   PRE_COMM  : 5A A5 00 3E 04 5B 00        （keyA = SHA1(pad16(广播名) || pad16(FIXED_KEY))[:16]）
 *   配对      : 5A A5 20 3E 04 5C 00 + 32 字节随机数 randomC
 *   认证      : 5A A5 0E 3E 04 5D 00 + 14 字节 SN
 *   会话密钥  : authKey = SHA1(pad16(password16) || pad16(authParam16))[:16]
 *   读寄存器  : 5A A5 01 3E [板号] 01 [寄存器] 02   → 应答 cmd=0x04
 *   写寄存器  : 5A A5 02 3E [板号] 02 [寄存器] lo hi → 应答 cmd=0x05
 */
(function (global) {
  'use strict';

  // ============================================================
  // 工具
  // ============================================================
  function hexToBytes(s) {
    s = String(s).replace(/[^0-9a-fA-F]/g, '');
    if (s.length % 2) { s = '0' + s; }
    var out = new Uint8Array(s.length / 2);
    for (var i = 0; i < out.length; i++) { out[i] = parseInt(s.substr(i * 2, 2), 16); }
    return out;
  }
  function bytesToHex(u8) {
    var s = '';
    for (var i = 0; i < u8.length; i++) { s += (u8[i] < 16 ? '0' : '') + u8[i].toString(16); }
    return s;
  }
  function asciiBytes(str) {
    var out = [];
    for (var i = 0; i < str.length; i++) {
      var c = str.charCodeAt(i);
      out.push(c > 127 ? 63 : c);
    }
    return new Uint8Array(out);
  }
  function utf8Bytes(str) {
    if (typeof TextEncoder !== 'undefined') { return new TextEncoder().encode(str); }
    var out = [];
    for (var i = 0; i < str.length; i++) {
      var c = str.charCodeAt(i);
      if (c < 0x80) { out.push(c); }
      else if (c < 0x800) { out.push(0xc0 | (c >> 6), 0x80 | (c & 63)); }
      else { out.push(0xe0 | (c >> 12), 0x80 | ((c >> 6) & 63), 0x80 | (c & 63)); }
    }
    return new Uint8Array(out);
  }
  function concat() {
    var n = 0, i;
    for (i = 0; i < arguments.length; i++) { n += arguments[i].length; }
    var out = new Uint8Array(n), o = 0;
    for (i = 0; i < arguments.length; i++) { out.set(arguments[i], o); o += arguments[i].length; }
    return out;
  }
  function pad16(u8) {
    var out = new Uint8Array(16);
    if (u8) { out.set(u8.subarray(0, Math.min(16, u8.length))); }
    return out;
  }
  function xor16(a, b) {
    var o = new Uint8Array(16);
    for (var i = 0; i < 16; i++) { o[i] = a[i] ^ b[i]; }
    return o;
  }
  function equalBytes(a, b) {
    if (!a || !b || a.length !== b.length) { return false; }
    var d = 0;
    for (var i = 0; i < a.length; i++) { d |= a[i] ^ b[i]; }
    return d === 0;
  }

  // ============================================================
  // SHA-1（同步）
  // ============================================================
  function sha1(bytes) {
    var ml = bytes.length * 8;
    var withOne = new Uint8Array((((bytes.length + 8) >> 6) + 1) * 64);
    withOne.set(bytes);
    withOne[bytes.length] = 0x80;
    var dv = new DataView(withOne.buffer);
    dv.setUint32(withOne.length - 8, Math.floor(ml / 0x100000000), false);
    dv.setUint32(withOne.length - 4, ml >>> 0, false);
    var h0 = 0x67452301, h1 = 0xefcdab89, h2 = 0x98badcfe, h3 = 0x10325476, h4 = 0xc3d2e1f0;
    var w = new Int32Array(80);
    for (var off = 0; off < withOne.length; off += 64) {
      var i;
      for (i = 0; i < 16; i++) { w[i] = dv.getInt32(off + i * 4, false); }
      for (i = 16; i < 80; i++) {
        var x = w[i - 3] ^ w[i - 8] ^ w[i - 14] ^ w[i - 16];
        w[i] = (x << 1) | (x >>> 31);
      }
      var a = h0, b = h1, c = h2, d = h3, e = h4;
      for (i = 0; i < 80; i++) {
        var f, k;
        if (i < 20) { f = (b & c) | (~b & d); k = 0x5a827999; }
        else if (i < 40) { f = b ^ c ^ d; k = 0x6ed9eba1; }
        else if (i < 60) { f = (b & c) | (b & d) | (c & d); k = 0x8f1bbcdc; }
        else { f = b ^ c ^ d; k = 0xca62c1d6; }
        var t = (((a << 5) | (a >>> 27)) + f + e + k + w[i]) | 0;
        e = d; d = c; c = (b << 30) | (b >>> 2); b = a; a = t;
      }
      h0 = (h0 + a) | 0; h1 = (h1 + b) | 0; h2 = (h2 + c) | 0; h3 = (h3 + d) | 0; h4 = (h4 + e) | 0;
    }
    var out = new Uint8Array(20);
    new DataView(out.buffer).setUint32(0, h0 >>> 0, false);
    new DataView(out.buffer).setUint32(4, h1 >>> 0, false);
    new DataView(out.buffer).setUint32(8, h2 >>> 0, false);
    new DataView(out.buffer).setUint32(12, h3 >>> 0, false);
    new DataView(out.buffer).setUint32(16, h4 >>> 0, false);
    return out;
  }

  // ============================================================
  // AES-128（仅加密方向，ECB 单块；CTR / CBC-MAC 都只需要加密）
  // ============================================================
  var SBOX = new Uint8Array([
    0x63,0x7c,0x77,0x7b,0xf2,0x6b,0x6f,0xc5,0x30,0x01,0x67,0x2b,0xfe,0xd7,0xab,0x76,
    0xca,0x82,0xc9,0x7d,0xfa,0x59,0x47,0xf0,0xad,0xd4,0xa2,0xaf,0x9c,0xa4,0x72,0xc0,
    0xb7,0xfd,0x93,0x26,0x36,0x3f,0xf7,0xcc,0x34,0xa5,0xe5,0xf1,0x71,0xd8,0x31,0x15,
    0x04,0xc7,0x23,0xc3,0x18,0x96,0x05,0x9a,0x07,0x12,0x80,0xe2,0xeb,0x27,0xb2,0x75,
    0x09,0x83,0x2c,0x1a,0x1b,0x6e,0x5a,0xa0,0x52,0x3b,0xd6,0xb3,0x29,0xe3,0x2f,0x84,
    0x53,0xd1,0x00,0xed,0x20,0xfc,0xb1,0x5b,0x6a,0xcb,0xbe,0x39,0x4a,0x4c,0x58,0xcf,
    0xd0,0xef,0xaa,0xfb,0x43,0x4d,0x33,0x85,0x45,0xf9,0x02,0x7f,0x50,0x3c,0x9f,0xa8,
    0x51,0xa3,0x40,0x8f,0x92,0x9d,0x38,0xf5,0xbc,0xb6,0xda,0x21,0x10,0xff,0xf3,0xd2,
    0xcd,0x0c,0x13,0xec,0x5f,0x97,0x44,0x17,0xc4,0xa7,0x7e,0x3d,0x64,0x5d,0x19,0x73,
    0x60,0x81,0x4f,0xdc,0x22,0x2a,0x90,0x88,0x46,0xee,0xb8,0x14,0xde,0x5e,0x0b,0xdb,
    0xe0,0x32,0x3a,0x0a,0x49,0x06,0x24,0x5c,0xc2,0xd3,0xac,0x62,0x91,0x95,0xe4,0x79,
    0xe7,0xc8,0x37,0x6d,0x8d,0xd5,0x4e,0xa9,0x6c,0x56,0xf4,0xea,0x65,0x7a,0xae,0x08,
    0xba,0x78,0x25,0x2e,0x1c,0xa6,0xb4,0xc6,0xe8,0xdd,0x74,0x1f,0x4b,0xbd,0x8b,0x8a,
    0x70,0x3e,0xb5,0x66,0x48,0x03,0xf6,0x0e,0x61,0x35,0x57,0xb9,0x86,0xc1,0x1d,0x9e,
    0xe1,0xf8,0x98,0x11,0x69,0xd9,0x8e,0x94,0x9b,0x1e,0x87,0xe9,0xce,0x55,0x28,0xdf,
    0x8c,0xa1,0x89,0x0d,0xbf,0xe6,0x42,0x68,0x41,0x99,0x2d,0x0f,0xb0,0x54,0xbb,0x16
  ]);
  var RCON = [0x01, 0x02, 0x04, 0x08, 0x10, 0x20, 0x40, 0x80, 0x1b, 0x36];

  function xtime(a) { return ((a << 1) ^ ((a & 0x80) ? 0x1b : 0)) & 0xff; }

  function aesExpandKey(key) {
    var rk = new Uint8Array(176);
    rk.set(key.subarray(0, 16));
    var rconIdx = 0;
    for (var i = 16; i < 176; i += 4) {
      var t0 = rk[i - 4], t1 = rk[i - 3], t2 = rk[i - 2], t3 = rk[i - 1];
      if (i % 16 === 0) {
        var tmp = t0;
        t0 = SBOX[t1] ^ RCON[rconIdx++];
        t1 = SBOX[t2]; t2 = SBOX[t3]; t3 = SBOX[tmp];
      }
      rk[i] = rk[i - 16] ^ t0;
      rk[i + 1] = rk[i - 15] ^ t1;
      rk[i + 2] = rk[i - 14] ^ t2;
      rk[i + 3] = rk[i - 13] ^ t3;
    }
    return rk;
  }

  function aesEncryptBlock(rk, block) {
    var s = new Uint8Array(16);
    var i;
    for (i = 0; i < 16; i++) { s[i] = block[i] ^ rk[i]; }
    for (var round = 1; round <= 10; round++) {
      // SubBytes
      for (i = 0; i < 16; i++) { s[i] = SBOX[s[i]]; }
      // ShiftRows (column-major state)
      var t = s[1]; s[1] = s[5]; s[5] = s[9]; s[9] = s[13]; s[13] = t;
      t = s[2]; s[2] = s[10]; s[10] = t; t = s[6]; s[6] = s[14]; s[14] = t;
      t = s[3]; s[3] = s[15]; s[15] = s[11]; s[11] = s[7]; s[7] = t;
      // MixColumns
      if (round !== 10) {
        for (var c = 0; c < 4; c++) {
          var a0 = s[c * 4], a1 = s[c * 4 + 1], a2 = s[c * 4 + 2], a3 = s[c * 4 + 3];
          var x = a0 ^ a1 ^ a2 ^ a3;
          s[c * 4] = a0 ^ x ^ xtime(a0 ^ a1);
          s[c * 4 + 1] = a1 ^ x ^ xtime(a1 ^ a2);
          s[c * 4 + 2] = a2 ^ x ^ xtime(a2 ^ a3);
          s[c * 4 + 3] = a3 ^ x ^ xtime(a3 ^ a0);
        }
      }
      // AddRoundKey
      var base = round * 16;
      for (i = 0; i < 16; i++) { s[i] ^= rk[base + i]; }
    }
    return s;
  }

  // ============================================================
  // Ninebot Encryption2
  // ============================================================
  var FIXED_KEY = hexToBytes('97CFB802844143DE56002B3B34780A5D');
  var NUS = {
    service: '6e400001-b5a3-f393-e0a9-e50e24dcca9e',
    tx: '6e400002-b5a3-f393-e0a9-e50e24dcca9e',  // 手机 → 车辆（write）
    rx: '6e400003-b5a3-f393-e0a9-e50e24dcca9e'   // 车辆 → 手机（notify）
  };
  // 九号品牌变种 UUID：部分批次 / 车型使用该命名空间（语义与 NUS 相同）
  var NUS_ALT = {
    service: '6e400001-0000-0000-006e-696e65626f74',
    tx: '6e400002-0000-0000-006e-696e65626f74',
    rx: '6e400003-0000-0000-006e-696e65626f74'
  };

  function NinebotCrypto(name) {
    var nb = asciiBytes(name || '');
    // 与 APK 一致：nameKeyMaterial 超长时取末尾 16 字节；keyA 用前 16 字节
    var tail16 = nb.length > 16 ? nb.subarray(nb.length - 16) : nb;
    this.nameKeyMaterial = pad16(tail16);
    this.keyA = sha1(concat(pad16(nb), pad16(FIXED_KEY))).subarray(0, 16);
    this.preMask = aesEncryptBlock(aesExpandKey(this.keyA), FIXED_KEY);
    this.authKey = null;
    this.authParam = null;
    this._rk = null;
  }
  NinebotCrypto.prototype.setSession = function (password16, authParam16) {
    this.authParam = new Uint8Array(authParam16);
    this.authKey = sha1(concat(pad16(password16), pad16(authParam16))).subarray(0, 16);
    this._rk = aesExpandKey(this.authKey);
    return this.authKey;
  };
  NinebotCrypto.prototype.establishNameSession = function (authParam16) {
    this.setSession(this.nameKeyMaterial, authParam16);
  };
  NinebotCrypto.prototype.buildNonce = function (i) {
    var n = new Uint8Array(13);
    n[2] = (i >>> 8) & 255; n[3] = i & 255;
    for (var k = 0; k < 8; k++) { n[4 + k] = this.authParam[k]; }
    return n;
  };
  NinebotCrypto.prototype._aes = function (block) {
    return aesEncryptBlock(this._rk, block);
  };
  NinebotCrypto.prototype.ctrXor = function (i, data) {
    var out = new Uint8Array(data.length);
    var nonce = this.buildNonce(i);
    var blk = new Uint8Array(16), bn = 1;
    for (var off = 0; off < data.length; off += 16, bn++) {
      blk[0] = 1; blk.set(nonce, 1); blk[14] = 0; blk[15] = bn & 255;
      var ks = this._aes(blk);
      var n = Math.min(16, data.length - off);
      for (var k = 0; k < n; k++) { out[off + k] = data[off + k] ^ ks[k]; }
    }
    return out;
  };
  NinebotCrypto.prototype.cbcMac = function (i, frame) {
    var data = frame.subarray(3);
    var nonce = this.buildNonce(i);
    var b = new Uint8Array(16);
    b[0] = 0x59; b.set(nonce, 1); b[15] = data.length & 255;
    var enc = this._aes(b);
    var hdr = new Uint8Array(16);
    hdr.set(frame.subarray(0, Math.min(3, frame.length)), 0);
    enc = this._aes(xor16(enc, hdr));
    for (var off = 0; off < data.length; off += 16) {
      var chunk = new Uint8Array(16);
      chunk.set(data.subarray(off, Math.min(off + 16, data.length)), 0);
      enc = this._aes(xor16(enc, chunk));
    }
    var mac = enc.subarray(0, 4);
    var b1 = new Uint8Array(16);
    b1[0] = 1; b1.set(nonce, 1); b1[14] = 0; b1[15] = 0;
    var k = this._aes(b1);
    var out = new Uint8Array(4);
    for (var j = 0; j < 4; j++) { out[j] = mac[j] ^ k[j]; }
    return out;
  };
  NinebotCrypto.prototype.encryptPreComm = function (frame) {
    var payload = frame.subarray(3);
    var x = new Uint8Array(payload.length);
    var sum = 0;
    for (var i = 0; i < payload.length; i++) {
      x[i] = payload[i] ^ this.preMask[i & 15];
      sum = (sum + payload[i]) & 0xffff;
    }
    var ck = (~sum) & 0xffff;
    var out = new Uint8Array(frame.length + 6);
    out.set(frame.subarray(0, 3), 0);
    out.set(x, 3);
    var o = frame.length;
    out[o] = 0; out[o + 1] = 0;
    out[o + 2] = ck & 255; out[o + 3] = (ck >>> 8) & 255;
    out[o + 4] = 0; out[o + 5] = 0;
    return out;
  };
  NinebotCrypto.prototype.decryptPreComm = function (raw) {
    var body = raw.subarray(3, raw.length - 6);
    var out = new Uint8Array(body.length + 3);
    out.set(raw.subarray(0, 3), 0);
    for (var i = 0; i < body.length; i++) { out[3 + i] = body[i] ^ this.preMask[i & 15]; }
    return out;
  };
  // 用指定 password 派生临时会话尝试解密一帧，不改变当前会话
  NinebotCrypto.prototype.tryDecryptWith = function (password16, raw) {
    if (!this.authParam || !raw || raw.length < 9) { return null; }
    var key = sha1(concat(pad16(password16), pad16(this.authParam))).subarray(0, 16);
    var oldKey = this.authKey, oldRk = this._rk;
    this.authKey = key; this._rk = aesExpandKey(key);
    var out = null;
    try { out = this.decryptFrame(raw); } catch (e) { out = null; }
    this.authKey = oldKey; this._rk = oldRk;
    return out;
  };
  NinebotCrypto.prototype.encryptFrame = function (ctr, frame) {
    var body = this.ctrXor(ctr, frame.subarray(3));
    var mac = this.cbcMac(ctr, frame);
    var out = new Uint8Array(frame.length + 6);
    out.set(frame.subarray(0, 3), 0);
    out.set(body, 3);
    out.set(mac, frame.length);
    out[frame.length + 4] = (ctr >>> 8) & 255;
    out[frame.length + 5] = ctr & 255;
    return out;
  };
  NinebotCrypto.prototype.decryptFrame = function (raw) {
    if (!this.authKey) { throw new Error('session not established'); }
    if (!raw || raw.length < 9) { throw new Error('short Enc2 frame'); }
    var ctr = ((raw[raw.length - 2] & 255) << 8) | (raw[raw.length - 1] & 255);
    var body = this.ctrXor(ctr, raw.subarray(3, raw.length - 6));
    var plain = new Uint8Array(body.length + 3);
    plain.set(raw.subarray(0, 3), 0);
    plain.set(body, 3);
    var mac = this.cbcMac(ctr, plain);
    var macOk = equalBytes(mac, raw.subarray(raw.length - 6, raw.length - 2));
    return { ctr: ctr, macOk: macOk, plain: plain };
  };

  // ============================================================
  // 5A A5 帧
  // ============================================================
  function mkFrame(dst, cmd, arg, payload, src) {
    payload = payload || [];
    var out = new Uint8Array(7 + payload.length);
    out[0] = 0x5a; out[1] = 0xa5; out[2] = payload.length;
    out[3] = src === undefined ? 0x3e : src;
    out[4] = dst & 255; out[5] = cmd & 255; out[6] = arg & 255;
    out.set(payload, 7);
    return out;
  }
  function readFrame(board, reg, len) {
    return mkFrame(board, 0x01, reg, [len || 2]);
  }
  function writeFrame(board, reg, raw, dec) {
    var v = raw & 0xffff;
    var n = dec === 1 ? 1 : 2;
    return mkFrame(board, 0x02, reg, n === 2 ? [v & 255, (v >>> 8) & 255] : [v & 255]);
  }
  function writeNoReplyFrame(board, reg, raw, dec) {
    var f = writeFrame(board, reg, raw, dec);
    f[5] = 0x03;
    return f;
  }
  var PRE_COMM_FRAME = hexToBytes('5AA5003E045B00');
  function authFrame(sn14) {
    var f = new Uint8Array(21);
    f.set(hexToBytes('5AA50E3E045D00'), 0);
    f.set(sn14, 7);
    return f;
  }
  function setPwdFrame(randomC32) {
    var f = new Uint8Array(39);
    f.set(hexToBytes('5AA5203E045C00'), 0);
    f.set(randomC32, 7);
    return f;
  }

  function sleep(ms) { return new Promise(function (r) { setTimeout(r, ms); }); }

  // ============================================================
  // BLE 会话
  // ============================================================
  function NinebotSession(logFn) {
    this.log = logFn || function () {};
    this.device = null;
    this.server = null;
    this.tx = null;
    this.rx = null;
    this.crypto = null;
    this.connected = false;
    this.paired = false;
    this.sn = '';
    this.authParam = null;
    this.name = '';
    this.txCtr = 2;
    this.buffer = new Uint8Array(0);
    this.waiters = [];
    this.listeners = [];
    this.onDisconnected = null;
    this._notifyHandler = null;
    this._disconnectHandler = null;
    this.writeChain = Promise.resolve();
    this.mtuWarned = false;
    this.pendingPassword = null; // 自定义密钥（16 字节 Uint8Array）
    this._manualPwd = null;
    this._pairAltKey = null;
    this.lastError = '';
  }

  NinebotSession.prototype._emit = function (obj) {
    for (var i = 0; i < this.listeners.length; i++) {
      try { this.listeners[i](obj); } catch (e) { }
    }
  };

  NinebotSession.prototype.connect = async function () {
    var self = this;
    if (typeof navigator === 'undefined' || !navigator.bluetooth) {
      throw new Error('当前环境不支持 Web Bluetooth（请用 Chrome / Edge / Bluefy，或直接用 APK / IPA）');
    }
    this.lastError = '';
    this.buffer = new Uint8Array(0);
    this.paired = false;
    this.txCtr = 2;
    var device;
    var opts = {
      acceptAllDevices: true,
      optionalServices: [NUS.service, NUS_ALT.service]
    };
    try {
      device = await navigator.bluetooth.requestDevice(opts);
    } catch (e) {
      // 某些实现需要 filters；降级别名
      if (e && (e.name === 'TypeError' || e.name === 'NotSupportedError')) {
        device = await navigator.bluetooth.requestDevice({ filters: [{ namePrefix: 'N' }], optionalServices: [NUS.service, NUS_ALT.service] });
      } else { throw e; }
    }
    return await this.attachDevice(device);
  };

  NinebotSession.prototype.attachDevice = async function (device) {
    var self = this;
    this.device = device;
    this.name = device.name || device.id || '';
    this.log('BLE 设备：' + this.name);
    if (!device.gatt) { throw new Error('设备不支持 GATT'); }
    var server = await device.gatt.connect();
    this.server = server;
    this.log('已连接 GATT，查找九号 NUS / Ninebot 变种服务…');
    var pairs = [NUS, NUS_ALT];
    var svc = null, tx = null, rx = null;
    for (var pi = 0; pi < pairs.length; pi++) {
      try {
        svc = await server.getPrimaryService(pairs[pi].service);
        tx = await svc.getCharacteristic(pairs[pi].tx);
        rx = await svc.getCharacteristic(pairs[pi].rx);
        this._gattKind = pi === 0 ? 'NUS' : 'Ninebot';
        this.log('使用 GATT 服务：' + this._gattKind + '（' + pairs[pi].service + '）');
        break;
      } catch (e) {
        svc = null; tx = null; rx = null;
      }
    }
    if (!svc) {
      try {
        var all = await server.getPrimaryServices();
        this.log('未找到九号服务；该设备暴露的服务：' + all.map(function (x) { return x.uuid; }).join(', '));
      } catch (e2) { /* ignore */ }
      throw new Error('该设备没有九号官方 GATT 服务（NUS / Ninebot 变种均无）。请确认连接的是原厂控制器；第三方控制器（凌博 / 智科等）使用各自协议，本工具不支持。');
    }
    this.tx = tx; this.rx = rx;
    this.connected = true;
    if (typeof device.addEventListener === 'function') {
      this._disconnectHandler = function () {
        self.connected = false; self.paired = false;
        self.log('BLE 已断开');
        if (self.onDisconnected) { self.onDisconnected(); }
      };
      device.addEventListener('gattserverdisconnected', this._disconnectHandler);
    }
    // 通知
    this._notifyHandler = function (ev) {
      var v = ev.target && ev.target.value;
      if (!v) { return; }
      var u8;
      if (v instanceof Uint8Array) { u8 = v; }
      else if (ArrayBuffer.isView(v)) { u8 = new Uint8Array(v.buffer, v.byteOffset, v.byteLength); }
      else if (v instanceof ArrayBuffer) { u8 = new Uint8Array(v); }
      else { return; }
      self._onNotify(u8);
    };
    rx.addEventListener('characteristicvaluechanged', this._notifyHandler);
    await rx.startNotifications();
    this.log('Notify 已开启；开始 5B 预通信');
    return await this._handshake();
  };

  NinebotSession.prototype._writeRaw = function (bytes) {
    var self = this;
    // 串行化写，避免 GATT 忙
    var p = this.writeChain.then(async function () {
      if (!self.tx) { throw new Error('TX 未就绪'); }
      var b = bytes;
      try {
        if (typeof self.tx.writeValueWithoutResponse === 'function') {
          await self.tx.writeValueWithoutResponse(b);
        } else {
          await self.tx.writeValue(b);
        }
      } catch (e) {
        try {
          if (typeof self.tx.writeValueWithResponse === 'function') {
            await self.tx.writeValueWithResponse(b);
          } else {
            await self.tx.writeValue(b);
          }
        } catch (e2) {
          // 帧长超过当前 MTU 时降级分片（20 字节）
          if (typeof self.tx.writeValueWithResponse === 'function') {
            if (!self.mtuWarned) { self.mtuWarned = true; self.log('写入超长，按 20 字节分片发送'); }
            for (var off = 0; off < b.length; off += 20) {
              await self.tx.writeValueWithResponse(b.subarray(off, Math.min(off + 20, b.length)));
              await sleep(12);
            }
          } else { throw e2; }
        }
      }
    });
    this.writeChain = p.catch(function () { });
    return p;
  };

  NinebotSession.prototype._onNotify = function (u8) {
    // 拼帧：5A A5 LEN，加密帧总长 = LEN + 13
    var buf = new Uint8Array(this.buffer.length + u8.length);
    buf.set(this.buffer, 0); buf.set(u8, this.buffer.length);
    this.buffer = buf;
    var i = 0;
    while (true) {
      // 找到 5A A5
      var start = -1;
      for (var k = 0; k + 1 < this.buffer.length; k++) {
        if (this.buffer[k] === 0x5a && this.buffer[k + 1] === 0xa5) { start = k; break; }
      }
      if (start < 0) {
        this.buffer = this.buffer.subarray(Math.max(0, this.buffer.length - 1));
        return;
      }
      if (start > 0) { this.buffer = this.buffer.subarray(start); }
      if (this.buffer.length < 3) { return; }
      var payloadLen = this.buffer[2];
      // 0x70/0x71 诊断命令走明文帧：总长 = LEN + 7（加密帧是 LEN + 13）
      var isPlainDiag = this.buffer.length >= 7 && this.buffer[3] === 0x01 &&
        this.buffer[4] === 0x3e && this.buffer[5] === 0x71;
      var total = isPlainDiag ? (payloadLen + 7) : (payloadLen + 13);
      if (this.buffer.length < total) { return; }
      var raw = this.buffer.slice(0, total);
      this.buffer = this.buffer.subarray(total);
      this._handleRawFrame(raw);
    }
  };

  NinebotSession.prototype._handleRawFrame = function (raw) {
    var obj;
    try {
      // 0x71 诊断应答为明文帧（不经 Encryption2 封装）
      if (raw.length >= 7 && raw[0] === 0x5a && raw[1] === 0xa5 &&
          raw[3] === 0x01 && raw[4] === 0x3e && raw[5] === 0x71) {
        obj = { kind: 'plain', raw: raw, plain: raw };
      } else if (!this.crypto) {
        return;
      } else if (this.crypto.authKey) {
        var r = this.crypto.decryptFrame(raw);
        if (!r.macOk && this._pairAltKey) {
          // 配对确认帧可能用名字会话或 randomC 会话加密：失败则换 alt 重试
          var alt = this._pairAltKey;
          var r2 = this.crypto.tryDecryptWith(alt, raw);
          if (r2 && r2.macOk) {
            this.crypto.setSession(alt, this.authParam);
            r = r2; r.macOk = true;
          }
        }
        if (!r.macOk) {
          this.log('RX MAC 校验失败 raw=' + bytesToHex(raw).slice(0, 32) + '…');
          return;
        }
        if (r.ctr + 1 > this.txCtr) { this.txCtr = r.ctr + 1; }
        obj = { kind: 'enc', raw: raw, plain: r.plain, ctr: r.ctr };
      } else {
        var plain = this.crypto.decryptPreComm(raw);
        obj = { kind: 'pre', raw: raw, plain: plain };
      }
    } catch (e) {
      this.log('RX 解密异常：' + (e && e.message));
      return;
    }
    // 等待者优先
    for (var i = 0; i < this.waiters.length; i++) {
      var w = this.waiters[i];
      var hit = false;
      try { hit = w.pred(obj); } catch (e) { hit = false; }
      if (hit) {
        this.waiters.splice(i, 1);
        clearTimeout(w.timer);
        w.resolve(obj);
        return;
      }
    }
    this._emit(obj);
  };

  NinebotSession.prototype.waitFor = function (pred, timeoutMs, label) {
    var self = this;
    return new Promise(function (resolve, reject) {
      var w = { pred: pred, resolve: resolve };
      w.timer = setTimeout(function () {
        var idx = self.waiters.indexOf(w);
        if (idx >= 0) { self.waiters.splice(idx, 1); }
        reject(new Error((label || '等待应答') + ' 超时'));
      }, timeoutMs);
      self.waiters.push(w);
    });
  };

  NinebotSession.prototype._sendEncrypted = async function (frame) {
    var ctr = this.txCtr++;
    var enc = this.crypto.encryptFrame(ctr, frame);
    await this._writeRaw(enc);
    return ctr;
  };
  NinebotSession.prototype._sendPlain = async function (frame) {
    await this._writeRaw(frame);
  };
  // 0x70 明文诊断命令（来自 NinebotDebug 实车验证），返回 0x71 明文应答
  NinebotSession.prototype.readDiag = async function (index, timeoutMs) {
    var wait = this.waitFor(function (o) {
      return o.kind === 'plain' && o.plain && o.plain.length >= 7 &&
        o.plain[3] === 0x01 && o.plain[4] === 0x3e && o.plain[5] === 0x71 &&
        o.plain[6] === (index & 255);
    }, timeoutMs || 240, '诊断 0x' + index.toString(16));
    await this._sendPlain(mkFrame(0x01, 0x70, index, []));
    var r = await wait;
    return { index: index, raw: r.plain };
  };

  // 握手：5B → (已缓存密钥 ? 5D : 5C 配对 → 5D)
  NinebotSession.prototype._handshake = async function () {
    var self = this;
    var nameForCrypto = this.name || this.device.id || '';
    this.crypto = new NinebotCrypto(nameForCrypto);
    // 1) 5B
    var preWait = this.waitFor(function (o) {
      return o.kind === 'pre' && o.plain.length >= 37 && o.plain[3] === 0x04 && o.plain[4] === 0x3e && o.plain[5] === 0x5b;
    }, 5000, 'PRE_COMM(5B) 应答');
    await this._writeRaw(this.crypto.encryptPreComm(PRE_COMM_FRAME));
    var reply = await preWait;
    var p = reply.plain;
    this.authParam = p.slice(7, 23);
    var snBytes = p.slice(23, 37);
    var sn = '';
    for (var i = 0; i < snBytes.length; i++) { sn += String.fromCharCode(snBytes[i]); }
    sn = sn.replace(/[^\x21-\x7e]/g, '').trim();
    this.sn = sn;
    this.log('车辆 SN = ' + sn + '，authParam = ' + bytesToHex(this.authParam));

    // 2) 密钥来源：自定义密钥 / 本地缓存
    var pwd = null;
    if (this.pendingPassword && this.pendingPassword.length >= 16) {
      pwd = this.pendingPassword.slice(0, 16);
      this.log('使用自定义密钥认证');
    } else if (sn) {
      var cached = null;
      try { cached = localStorage.getItem('xc.pwd.' + sn); } catch (e) { }
      if (cached) {
        var b = hexToBytes(cached);
        if (b.length >= 16) { pwd = b.slice(0, 16); this.log('使用本机已缓存的配对密钥'); }
      }
    }

    if (pwd) {
      this.crypto.setSession(pwd, this.authParam);
      await this._doAuth(sn);
      return { sn: sn, paired: true, newPair: false };
    }

    // 3) 新配对（严格按 APK 流程）：
    //    randomC 32 字节 → 先用 randomC[:16] 会话发 3 次 5D 试探（间隔 510ms）
    //    → 切名字会话发 5C SET_PWD（计数器继续递增）→ 等 5C 确认（可能用名字会话
    //    或 randomC 会话加密）→ 切回 randomC[:16] 会话发 5D AUTH
    var randomC = new Uint8Array(32);
    if (global.crypto && crypto.getRandomValues) { crypto.getRandomValues(randomC); }
    else { for (var j = 0; j < 32; j++) { randomC[j] = Math.floor(Math.random() * 256); } }
    var sn14 = snBytes.slice(0, 14);
    if (sn14.length < 14) { throw new Error('SN 长度异常'); }

    var tempKey = randomC.slice(0, 16);
    this.crypto.setSession(tempKey, this.authParam);
    this.txCtr = 2;
    for (var t = 0; t < 3; t++) {
      await this._sendEncrypted(authFrame(sn14));
      this.log('AUTH 试探 ' + (t + 1) + '/3');
      await sleep(t === 2 ? 510 : 510);
    }
    // 切名字会话发 5C（计数器沿用）
    this.crypto.establishNameSession(this.authParam);
    this._pairAltKey = tempKey;
    await this._sendEncrypted(setPwdFrame(randomC));
    this.log('已发送 5C 配对请求，请在车辆上按键确认（电源键 / 仪表确认）…');

    // 4) 等 5C 应答（最长 60 秒；状态 0 = 车端等待按键）
    var deadline = Date.now() + 60000;
    var confirmed = false;
    while (Date.now() < deadline && !confirmed) {
      var remain = Math.max(1000, deadline - Date.now());
      var got = null;
      try {
        got = await this.waitFor(function (o) {
          return o.kind === 'enc' && o.plain && o.plain.length >= 7 && o.plain[3] === 0x04 &&
            o.plain[4] === 0x3e && o.plain[5] === 0x5c;
        }, Math.min(1500, remain), '5C');
      } catch (e) {
        if (Date.now() > deadline) { break; }
        continue;
      }
      if (got) {
        this.txCtr = Math.max(this.txCtr, got.ctr + 1);
        var st = got.plain[6];
        if (st === 0) { this.log('车端尚未确认，继续等待按键…'); continue; }
        if (st === 1) { confirmed = true; }
        else { this._pairAltKey = null; throw new Error('车辆拒绝了配对请求'); }
      }
    }
    this._pairAltKey = null;
    if (!confirmed) { throw new Error('配对超时：车端未确认'); }
    this.log('车端已确认配对，保存密钥并认证…');
    this.crypto.setSession(tempKey, this.authParam);
    await this._doAuth(sn);
    try {
      if (sn) { localStorage.setItem('xc.pwd.' + sn, bytesToHex(randomC)); }
    } catch (e) { }
    this.pendingPassword = null;
    return { sn: sn, paired: true, newPair: true };
  };

  NinebotSession.prototype._doAuth = async function (sn) {
    var sn14 = asciiBytes(sn);
    if (sn14.length !== 14) {
      // 尝试截断/补零
      var tmp = new Uint8Array(14);
      tmp.set(sn14.subarray(0, 14));
      sn14 = tmp;
    }
    var wait = this.waitFor(function (o) {
      return o.kind === 'enc' && o.plain && o.plain.length >= 7 && o.plain[3] === 0x04 &&
        o.plain[4] === 0x3e && o.plain[5] === 0x5d;
    }, 6000, 'AUTH(5D) 应答');
    await this._sendEncrypted(authFrame(sn14));
    var r = await wait;
    if ((r.plain[6] & 255) !== 1) {
      var err = new Error('AUTH 被车辆拒绝（密钥可能已失效，请重新配对）');
      err.code = 'AUTH_REJECTED';
      throw err;
    }
    this.paired = true;
    this.log('AUTH 成功，已进入加密会话');
    this._emit({ kind: 'paired', sn: sn });
  };

  // 读寄存器 → { value, raw }（2 字节小端）
  NinebotSession.prototype.readReg = async function (board, reg, len, timeoutMs) {
    len = len || 2;
    var wait = this.waitFor(function (o) {
      if (o.kind !== 'enc' || !o.plain || o.plain.length < 8) { return false; }
      var p = o.plain;
      return p[3] === (board & 255) && p[4] === 0x3e && p[5] === 0x04 && p[6] === (reg & 255);
    }, timeoutMs || 600, '读寄存器 0x' + reg.toString(16));
    await this._sendEncrypted(readFrame(board, reg, len));
    var r = await wait;
    var p = r.plain;
    var val = p.length > 7 ? p[7] : 0;
    if (p.length > 8) { val |= (p[8] << 8); }
    return { value: val, raw: p.slice(7) };
  };

  NinebotSession.prototype.writeReg = async function (board, reg, raw, dec, timeoutMs) {
    var wait = this.waitFor(function (o) {
      if (o.kind !== 'enc' || !o.plain || o.plain.length < 7) { return false; }
      var p = o.plain;
      return p[3] === (board & 255) && p[4] === 0x3e && p[5] === 0x05 && p[6] === (reg & 255);
    }, timeoutMs || 700, '写寄存器 0x' + reg.toString(16));
    await this._sendEncrypted(writeFrame(board, reg, raw, dec));
    var r = await wait;
    return { status: r.plain.length > 7 ? r.plain[7] : 0, raw: r.plain };
  };

  // 无应答写（高频场景）
  NinebotSession.prototype.writeRegNR = async function (board, reg, raw, dec) {
    await this._sendEncrypted(writeNoReplyFrame(board, reg, raw, dec));
  };

  NinebotSession.prototype.disconnect = function () {
    try {
      if (this.rx && this._notifyHandler) { this.rx.removeEventListener('characteristicvaluechanged', this._notifyHandler); }
      if (this.device && this.device.gatt && this.device.gatt.connected) { this.device.gatt.disconnect(); }
    } catch (e) { }
    this.connected = false; this.paired = false;
    this.tx = null; this.rx = null; this.server = null;
    this.waiters.forEach(function (w) { clearTimeout(w.timer); });
    this.waiters = [];
    this.buffer = new Uint8Array(0);
  };

  // ============================================================
  // 导出
  // ============================================================
  global.XCProtocol = {
    NUS: NUS,
    NUS_ALT: NUS_ALT,
    NUS_SERVICE: NUS.service,
    Crypto: NinebotCrypto,
    Session: NinebotSession,
    frame: mkFrame,
    readFrame: readFrame,
    writeFrame: writeFrame,
    authFrame: authFrame,
    hexToBytes: hexToBytes,
    bytesToHex: bytesToHex,
    sha1: sha1,
    aesEncryptBlock: function (key16, block16) {
      return aesEncryptBlock(aesExpandKey(key16), block16);
    },
    // 自检向量（用于开发期校验）
    selfTest: function () {
      var out = [];
      var k = hexToBytes('000102030405060708090a0b0c0d0e0f');
      var pt = hexToBytes('00112233445566778899aabbccddeeff');
      out.push(['aes-128', bytesToHex(aesEncryptBlock(aesExpandKey(k), pt)), '69c4e0d86a7b0430d8cdb78070b4c55a']);
      out.push(['sha1-abc', bytesToHex(sha1(asciiBytes('abc'))), 'a9993e364706816aba3e25717850c26c9cd0d89d']);
      var c = new NinebotCrypto('TESTNAME12345678');
      out.push(['keyA', bytesToHex(c.keyA), '']);
      return out;
    }
  };
})(typeof window !== 'undefined' ? window : this);
