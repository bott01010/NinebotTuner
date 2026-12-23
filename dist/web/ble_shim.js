/*
 * ble_shim.js — Web Bluetooth 兼容层（供 Android / iOS 原生壳注入）
 * ---------------------------------------------------------------
 * 纯浏览器（Chrome / Edge）里 navigator.bluetooth 原生可用，本文件不生效。
 * 在 APK / IPA 的 WebView 里由原生代码注入 window.NB（JS 桥），本文件把
 * navigator.bluetooth 改写成走原生 BLE 栈的实现，接口与标准 Web Bluetooth 对齐，
 * 这样 protocol.js 里的同一套会话代码在三种形态下完全通用。
 *
 * 原生 ↔ JS 约定：
 *   原生 → JS：window.NB.call(id, method, argsJson)
 *              method ∈ requestDevice | getDevices | connect | disconnect |
 *                       getService | getCharacteristic | read | write |
 *                       startNotifications | stopNotifications
 *   JS → 原生：window.__nb.resolve(id, json)
 *              window.__nb.reject(id, code, message)
 *              window.__nb.notify(handle, base64)
 *              window.__nb.disconnected(deviceId)
 *   handle 约定：deviceId|serviceUuid|charUuid（Android 端也可直接用它做索引）
 */
(function () {
  if (!window.NB) { return; }
  if (window.__xcShim) { return; }
  window.__xcShim = true;
  var seq = 0;
  var pending = {};
  var devices = {};
  var chars = {};

  function b64enc(u8) {
    var s = '', CH = 0x8000, i;
    for (i = 0; i < u8.length; i += CH) {
      s += String.fromCharCode.apply(null, u8.subarray(i, i + CH));
    }
    return btoa(s);
  }
  function b64dec(b64) {
    var bin = atob(b64), n = bin.length, u8 = new Uint8Array(n), i;
    for (i = 0; i < n; i++) { u8[i] = bin.charCodeAt(i); }
    return u8;
  }
  function toU8(v) {
    if (!v) { return new Uint8Array(0); }
    if (v instanceof Uint8Array) { return v; }
    if (v instanceof ArrayBuffer) { return new Uint8Array(v); }
    if (v.buffer) { return new Uint8Array(v.buffer, v.byteOffset || 0, v.byteLength || v.buffer.byteLength); }
    return new Uint8Array(0);
  }
  function mkEvent(type, target) {
    var ev = null;
    try { ev = new Event(type); } catch (e) { ev = null; }
    if (!ev) {
      try { ev = document.createEvent('Event'); ev.initEvent(type, false, false); } catch (e2) { ev = null; }
    }
    if (ev) {
      try {
        Object.defineProperty(ev, 'target', { value: target, configurable: true });
        if (ev.target === target) { return ev; }
      } catch (e3) { }
    }
    return {
      type: type, target: target, currentTarget: target, srcElement: target,
      preventDefault: function () { }, stopPropagation: function () { }, stopImmediatePropagation: function () { }
    };
  }
  function addL(o, t, f) { (o._listeners[t] = o._listeners[t] || []).push(f); }
  function remL(o, t, f) {
    var a = o._listeners[t]; if (!a) { return; }
    var i = a.indexOf(f); if (i >= 0) { a.splice(i, 1); }
  }
  function disp(o, ev) {
    var a = o._listeners[ev.type]; if (!a) { return; }
    var list = a.slice(), i;
    for (i = 0; i < list.length; i++) {
      try { list[i].call(o, ev); } catch (e) { }
    }
  }
  function call(method, args) {
    return new Promise(function (resolve, reject) {
      var id = ++seq;
      pending[id] = { resolve: resolve, reject: reject };
      try { NB.call(String(id), method, JSON.stringify(args || {})); }
      catch (err) { delete pending[id]; reject(err); }
    });
  }

  window.__nb = {
    resolve: function (id, json) {
      var p = pending[id]; if (!p) { return; }
      delete pending[id];
      var v = null;
      try { v = JSON.parse(json || 'null'); } catch (e) { v = null; }
      p.resolve(v);
    },
    reject: function (id, code, msg) {
      var p = pending[id]; if (!p) { return; }
      delete pending[id];
      var e = new Error(msg || code || '蓝牙操作失败');
      e.name = code || 'Error';
      p.reject(e);
    },
    notify: function (handle, b64) {
      var c = chars[handle]; if (!c) { return; }
      var u8 = b64dec(b64);
      c.value = new DataView(u8.buffer, u8.byteOffset, u8.byteLength);
      c._dispatch(mkEvent('characteristicvaluechanged', c));
    },
    disconnected: function (deviceId) {
      var d = devices[deviceId]; if (!d) { return; }
      d.gatt.connected = false;
      d._dispatch(mkEvent('gattserverdisconnected', d));
    }
  };

  function makeChar(device, serviceUuid, charUuid, handle, props) {
    var c = {
      service: null, uuid: charUuid, value: null, properties: props || {},
      _listeners: {},
      addEventListener: function (t, f) { addL(this, t, f); },
      removeEventListener: function (t, f) { remL(this, t, f); },
      writeValue: function (v) {
        var noResp = !!(this.properties && this.properties.writeWithoutResponse);
        return call('write', { h: handle, data: b64enc(toU8(v)), resp: !noResp });
      },
      writeValueWithResponse: function (v) {
        return call('write', { h: handle, data: b64enc(toU8(v)), resp: true });
      },
      writeValueWithoutResponse: function (v) {
        return call('write', { h: handle, data: b64enc(toU8(v)), resp: false });
      },
      readValue: function () {
        return call('read', { h: handle }).then(function (r) {
          c.value = new DataView(b64dec(r.data).buffer);
          return c.value;
        });
      },
      startNotifications: function () {
        return call('startNotifications', { h: handle }).then(function () { return c; });
      },
      stopNotifications: function () {
        return call('stopNotifications', { h: handle }).then(function () { return c; });
      }
    };
    c._dispatch = function (ev) { disp(c, ev); };
    chars[handle] = c;
    return c;
  }

  function makeService(device, uuid) {
    var svc = {
      device: device, uuid: uuid,
      getCharacteristic: function (cu) {
        return call('getCharacteristic', { d: device.id, s: uuid, c: cu }).then(function (info) {
          // 句柄统一大写，保证与原生回调里的 handle 完全一致（Android/iOS 通用）
          var handle = (device.id + '|' + uuid + '|' + cu).toUpperCase();
          var ch = makeChar(device, uuid, cu, handle, (info && info.properties) || {});
          ch.service = svc;
          return ch;
        });
      },
      getCharacteristics: function () {
        return Promise.reject(new Error('getCharacteristics 未实现'));
      }
    };
    return svc;
  }

  function makeDevice(info) {
    var id = info.id;
    if (devices[id]) {
      if (info.name) { devices[id].name = info.name; }
      return devices[id];
    }
    var d = {
      id: id, name: info.name || '', _listeners: {},
      addEventListener: function (t, f) { addL(this, t, f); },
      removeEventListener: function (t, f) { remL(this, t, f); }
    };
    d._dispatch = function (ev) { disp(d, ev); };
    var server = {
      device: d, connected: true,
      getPrimaryService: function (u) {
        return call('getService', { d: id, s: u }).then(function () { return makeService(d, u); });
      },
      getPrimaryServices: function () { return Promise.reject(new Error('getPrimaryServices 未实现')); }
    };
    d.gatt = {
      device: d, connected: false,
      connect: function () {
        return call('connect', { d: id }).then(function () {
          d.gatt.connected = true;
          return server;
        });
      },
      disconnect: function () {
        d.gatt.connected = false;
        try { NB.call('0', 'disconnect', JSON.stringify({ d: id })); } catch (e) { }
      }
    };
    devices[id] = d;
    return d;
  }

  var bt = {
    requestDevice: function (opts) {
      return call('requestDevice', { opts: opts || {} }).then(makeDevice);
    },
    getDevices: function () {
      return call('getDevices', {}).then(function (list) {
        return (list || []).map(makeDevice);
      });
    },
    getAvailability: function () { return Promise.resolve(true); }
  };

  try {
    Object.defineProperty(navigator, 'bluetooth', { value: bt, configurable: true, enumerable: true });
  } catch (e) {
    try { navigator.bluetooth = bt; } catch (e2) { }
  }
  if (window.console && console.log) { console.log('[XC] Web Bluetooth 原生桥已注入'); }
})();
