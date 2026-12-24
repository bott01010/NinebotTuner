/*
 * 九号控调参 · 应用逻辑
 * ---------------------------------------------------------------
 * 依赖：params.js（XCParams：参数表/寄存器映射/格式化）
 *       protocol.js（XCProtocol：Encryption2 握手、帧编解码、BLE 会话）
 *       ble_shim.js（仅在 APK/IPA 的 WebView 中生效：原生 BLE 桥）
 */
(function () {
  'use strict';

  var XP = window.XCParams;
  var XM = window.XCModels;
  var XProto = window.XCProtocol;
  var doc = document;

  // ============================================================
  // 小工具
  // ============================================================
  function $(sel, root) { return (root || doc).querySelector(sel); }
  function $$(sel, root) { return Array.prototype.slice.call((root || doc).querySelectorAll(sel)); }
  function clamp(v, a, b) { return v < a ? a : (v > b ? b : v); }
  function roundTo(v, dec) {
    var m = Math.pow(10, dec || 0);
    var r = Math.round(v * m) / m;
    return Object.is(r, -0) ? 0 : r;
  }
  function enc(p, v) { return Math.round(Number(v) * Math.pow(10, p.dec)); }
  function pad2(n) { return (n < 10 ? '0' : '') + n; }
  function timeStr() {
    var d = new Date();
    return pad2(d.getHours()) + ':' + pad2(d.getMinutes()) + ':' + pad2(d.getSeconds());
  }
  function el(tag, attrs) {
    var n = doc.createElement(tag);
    if (attrs) {
      for (var k in attrs) {
        if (!Object.prototype.hasOwnProperty.call(attrs, k)) { continue; }
        var v = attrs[k];
        if (v === null || v === undefined || v === false) { continue; }
        if (k === 'class') { n.className = v; }
        else if (k === 'html') { n.innerHTML = v; }
        else if (k === 'text') { n.textContent = v; }
        else if (k.indexOf('on') === 0 && typeof v === 'function') { n.addEventListener(k.slice(2).toLowerCase(), v); }
        else { n.setAttribute(k, v === true ? '' : v); }
      }
    }
    for (var i = 2; i < arguments.length; i++) {
      var c = arguments[i];
      if (c === null || c === undefined || c === false) { continue; }
      if (Array.isArray(c)) {
        for (var j = 0; j < c.length; j++) { if (c[j]) { n.appendChild(c[j]); } }
      } else if (typeof c === 'string') { n.appendChild(doc.createTextNode(c)); }
      else { n.appendChild(c); }
    }
    return n;
  }
  function svgWrap(inner, vb, stroke) {
    return '<svg viewBox="' + (vb || '0 0 24 24') + '" fill="none" stroke="' + (stroke || 'currentColor') +
      '" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round">' + inner + '</svg>';
  }
  var ICON = {
    minus: svgWrap('<circle cx="12" cy="12" r="9"/><path d="M8 12h8"/>', '0 0 24 24', 'currentColor'),
    plus: svgWrap('<circle cx="12" cy="12" r="9"/><path d="M8 12h8M12 8v8"/>'),
    check: svgWrap('<path d="M5 12.5l4.5 4.5L19 7"/>'),
    auto: svgWrap('<circle cx="12" cy="12" r="8.5"/><path d="M12 7.5v9M8.5 10.5 12 7.5l3.5 3M8.5 13.5 12 16.5l3.5-3"/>'),
    apply: svgWrap('<circle cx="12" cy="12" r="9"/><path d="M8.2 12.4l2.7 2.7 5-5.4"/>'),
    manual: svgWrap('<path d="M9 11V5.5a1.5 1.5 0 0 1 3 0V10"/><path d="M12 10V4.8a1.5 1.5 0 0 1 3 0V10"/><path d="M15 10.2V7a1.5 1.5 0 0 1 3 0v6.5c0 3.6-2.4 6-5.6 6-2.4 0-3.8-1-5-2.8L5 12.6a1.5 1.5 0 0 1 2.5-1.6L9 13"/>'),
    chev: svgWrap('<path d="M6 15l6-6 6 6"/>'),
    flash: svgWrap('<path d="M13 2.5 5 13.5h5.5L9.5 21.5 19 10h-5.8z"/>'),
    sync: svgWrap('<path d="M12 19V6"/><path d="M6.5 11.5 12 6l5.5 5.5"/><path d="M5 20h14"/>'),
    copy: svgWrap('<rect x="8" y="8" width="11" height="12" rx="2"/><path d="M5 16V6a2 2 0 0 1 2-2h9"/>')
  };

  // ============================================================
  // 状态
  // ============================================================
  var LS_VALUES = 'xc.values.v1';
  var LS_THEME = 'xc.theme';
  var LS_REGMAP = 'xc.regmap';
  var LS_MANUAL = 'xc.manualPwd';
  var LS_COLLAPSE = 'xc.collapsed';
  var LS_GEAR = 'xc.gear';
  var LS_MODEL = 'xc.model';
  var LS_BATT = 'xc.battery';
  var LS_TAB = 'xc.modeltab';
  var LS_PAGE = 'xc.page';

  // 应用版本与更新源（GitHub Releases）
  var APP_VERSION = '1.2.3';
  // GitHub 仓库：改成你真实的「用户名/仓库名」
  var GH_REPO = 'bott01010/NinebotTuner';
  // GitHub Releases 更新检查 API（返回 JSON，可精确比对版本）
  var UPDATE_URL = 'https://api.github.com/repos/' + GH_REPO + '/releases/latest';
  // 下载线路：GitHub 直连 + 加速镜像（国内下载慢时可切换）
  var GH_PROXIES = [
    { name: 'GitHub 直连', host: '' },
    { name: 'gh-proxy 加速', host: 'https://gh-proxy.com/' },
    { name: 'github.tbap.top', host: 'https://github.tbap.top/' }
  ];

  var state = {
    values: XP.defaults(),
    synced: null,            // 上次同步（已读取/已写入）的快照
    gear: 'D',
    theme: 'auto',           // auto | light | dark
    collapsed: {},
    // 电池与计量模块（本地设置 + 写入计量模块）
    battery: { chem: 'lead', nomV: 72, capAh: 20, optimized: true, calibratedSoc: '', lastSoc: '' },
    modelTab: 'ebike',       // 车型选择当前标签：ebike | emoto
    page: 'monitor',         // 顶层页面：monitor=监控 | param=参数 | mine=我的
    paramTab: 'motor',       // 参数页子标签：motor=电机 | regen=动能回收 | battery=电池计量
    regenMode: 'ramp',       // 动能回收模式：stock=原厂 | brakeOnly=刹车才有 | ramp=优化版(缓慢增加)
    regenLevel: 'mid',       // 动能回收强度：low=慢 | mid=中 | high=快
    monitorTab: 'model',     // 监控页子标签：model=车型识别与电流推荐 | sample=电机采样
    bv: null,                // 电池实时估算 { soc, fullV, emptyV, series }
    bvLive: '',              // 估算来源（'' | 'live' | 'manual'）
    mode: 'idle',            // idle | ble | sim
    busy: false,
    session: null,           // XCProtocol.Session
    sn: '',
    deviceName: '',
    live: null,              // { speed, rpm, power, busI, phaseI, volt, temp, soc }
    liveFrom: '',            // '' | 'ble' | 'sim'
    liveTimer: null,
    liveBusy: false,
    liveFails: 0,
    writtenFlag: false,
    sample: null,
    sampleFrom: '',          // '' | 'sim'（采样结果来源；目前仅模拟演示会生成）
    sampling: null,
    detected: null,          // 自动识别结果 { model, basis } | null（仅 BLE 已连接时有效）
    manualModel: '',         // 手动选择 / 记住的车型 id
    sim: null,
    logs: [],
    rowEls: {},
    secEls: {},
    liveTileEls: {}
  };

  // ============================================================
  // 持久化
  // ============================================================
  function loadValues() {
    try {
      var raw = localStorage.getItem(LS_VALUES);
      if (raw) {
        var o = JSON.parse(raw);
        if (o && typeof o === 'object') {
          for (var id in state.values) {
            if (Object.prototype.hasOwnProperty.call(o, id) && typeof o[id] !== 'object' && !isNaN(Number(o[id]))) {
              var p = XP.byId[id];
              if (p) { state.values[id] = roundTo(clamp(Number(o[id]), p.min, p.max), p.dec); }
            }
          }
          if (typeof o.throttlePreset === 'string') { state.values.throttlePreset = o.throttlePreset; }
        }
      }
    } catch (e) { }
    try {
      var g = localStorage.getItem(LS_GEAR);
      if (g === 'E' || g === 'D' || g === 'S') { state.gear = g; }
      var mid = localStorage.getItem(LS_MODEL);
      if (mid && XM.byId[mid]) { state.manualModel = mid; }
      var col = localStorage.getItem(LS_COLLAPSE);
      if (col) { state.collapsed = JSON.parse(col) || {}; }
      var tab = localStorage.getItem(LS_TAB);
      if (tab === 'ebike' || tab === 'emoto') { state.modelTab = tab; }
      var pg = localStorage.getItem(LS_PAGE);
      if (pg === 'param' || pg === 'mine') { state.page = pg; }
      var bat = localStorage.getItem(LS_BATT);
      if (bat) {
        try {
          var bo = JSON.parse(bat);
          if (bo && typeof bo === 'object') {
            if (XP.chemById(bo.chem)) { state.battery.chem = bo.chem; }
            if (!isNaN(Number(bo.nomV))) { state.battery.nomV = Number(bo.nomV); }
            if (!isNaN(Number(bo.capAh))) { state.battery.capAh = Number(bo.capAh); }
            state.battery.optimized = !!bo.optimized;
          }
        } catch (e3) { }
      }
    } catch (e2) { }
  }
  function saveValues() {
    try { localStorage.setItem(LS_VALUES, JSON.stringify(state.values)); } catch (e) { }
  }
  function snapshot() { return JSON.parse(JSON.stringify(state.values)); }

  function loadRegMap() {
    try {
      var raw = localStorage.getItem(LS_REGMAP);
      if (raw) { XP.applyRegMap(JSON.parse(raw)); return JSON.parse(raw); }
    } catch (e) { }
    return null;
  }
  function manualPwdBytes() {
    try {
      var h = (localStorage.getItem(LS_MANUAL) || '').replace(/[^0-9a-fA-F]/g, '');
      if (h.length >= 32) { return XProto.hexToBytes(h.slice(0, 32)); }
    } catch (e) { }
    return null;
  }
  function cachedKeys() {
    var out = [];
    try {
      for (var i = 0; i < localStorage.length; i++) {
        var k = localStorage.key(i);
        if (k && k.indexOf('xc.pwd.') === 0) { out.push({ sn: k.slice(7), key: localStorage.getItem(k) || '' }); }
      }
    } catch (e) { }
    return out;
  }

  // ============================================================
  // 主题
  // ============================================================
  var mq = window.matchMedia ? window.matchMedia('(prefers-color-scheme: dark)') : null;
  function applyTheme() {
    var t = state.theme;
    if (t === 'auto') { t = (mq && !mq.matches) ? 'light' : 'dark'; }
    doc.documentElement.setAttribute('data-theme', t);
    var meta = $('meta[name="theme-color"]');
    if (meta) { meta.setAttribute('content', t === 'dark' ? '#0d0d0a' : '#f3f0e5'); }
    // iOS 壳：同步状态栏 / 系统外观（让状态栏文字颜色与页面主题一致）
    try {
      if (window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.xcUi) {
        window.webkit.messageHandlers.xcUi.postMessage({ theme: t });
      }
    } catch (e) { }
  }
  function cycleTheme() {
    var order = ['auto', 'light', 'dark'];
    state.theme = order[(order.indexOf(state.theme) + 1) % order.length];
    try { localStorage.setItem(LS_THEME, state.theme); } catch (e) { }
    applyTheme();
    toast('主题：' + (state.theme === 'auto' ? '跟随系统' : (state.theme === 'light' ? '浅色' : '深色')));
  }
  if (mq) {
    var onMq = function () { if (state.theme === 'auto') { applyTheme(); } };
    if (mq.addEventListener) { mq.addEventListener('change', onMq); } else if (mq.addListener) { mq.addListener(onMq); }
  }

  // ============================================================
  // Toast / 日志
  // ============================================================
  var toastTimer = null;
  function toast(msg, ms) {
    var t = $('#toast');
    t.textContent = msg;
    t.classList.add('show');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(function () { t.classList.remove('show'); }, ms || 2600);
  }
  function pushLog(msg, cls) {
    var line = { t: timeStr(), msg: String(msg), cls: cls || '' };
    state.logs.push(line);
    if (state.logs.length > 400) { state.logs.shift(); }
    try { console.log('[XC ' + line.t + '] ' + line.msg); } catch (e) { }
    var box = $('#logBox');
    if (box) { appendLogLine(box, line); }
  }
  function appendLogLine(box, line) {
    box.appendChild(el('div', { class: line.cls ? 'l-' + line.cls : '', text: line.t + '  ' + line.msg }));
    box.scrollTop = box.scrollHeight;
  }

  // ============================================================
  // 参数值读写
  // ============================================================
  function valueText(p, v) {
    if (p.zeroText && Number(v) === 0) { return p.zeroText + ' (0 ' + p.unit + ')'; }
    return XP.fmt(p, v);
  }
  function setParam(id, raw, opts) {
    var p = XP.byId[id];
    if (!p) { return; }
    var v = Number(raw);
    if (isNaN(v)) { updateRow(id); return; }
    v = roundTo(clamp(v, p.min, p.max), p.dec);
    if (state.values[id] !== v) {
      state.values[id] = v;
      saveValues();
      refreshSync();
      if (p.group === 'gear') { updateGearChips(); }
    }
    updateRow(id, opts && opts.fromSlider);
    refreshModelMarks();
  }
  function nudge(p, dir) {
    var cur = Number(state.values[p.id]);
    var step = p.step;
    var dec = Math.max(p.dec, (String(step).split('.')[1] || '').length);
    var nv = roundTo(cur + dir * step, dec);
    if (nv === cur) { nv = roundTo(cur + dir * step, dec + 2); }
    setParam(p.id, nv);
  }
  function dirtyIds() {
    var out = [];
    for (var i = 0; i < XP.params.length; i++) {
      var p = XP.params[i];
      var a = enc(p, state.values[p.id]);
      var b = state.synced && state.synced[p.id] !== undefined ? enc(p, state.synced[p.id]) : a;
      if (a !== b) { out.push(p.id); }
    }
    return out;
  }

  // ============================================================
  // 同步状态条
  // ============================================================
  function refreshSync() {
    var n = dirtyIds().length;
    var btn = $('#btnSync');
    var txt = $('#syncText');
    if (!btn || !txt) { return; }
    btn.classList.remove('dirty', 'written');
    if (state.busy === 'write') { txt.textContent = '正在写入…'; return; }
    if (n > 0) {
      txt.textContent = '未同步 · ' + n + ' 项改动';
      btn.classList.add('dirty');
    } else if (state.writtenFlag) {
      txt.textContent = '已写入 Flash · 待断电重启';
      btn.classList.add('written');
    } else {
      txt.textContent = '已同步';
    }
  }

  // ============================================================
  // 行渲染
  // ============================================================
  function createRow(p, opts) {
    opts = opts || {};
    var title = opts.title || p.title;
    var pill = el('button', {
      class: 'pill', type: 'button', title: '点击输入精确数值',
      onclick: function () { editValue(p); }
    });
    var head = el('div', { class: 'row-head' },
      el('div', { class: 'row-head-main' },
        el('div', { class: 'row-title', text: title }),
        p.desc ? el('div', { class: 'row-desc', text: p.desc }) : null
      ),
      pill
    );
    var slider = el('input', {
      class: 'slider', type: 'range', min: String(p.min), max: String(p.max), step: String(p.step),
      'aria-label': p.title
    });
    var minus = el('button', { class: 'step-btn', type: 'button', 'aria-label': '减小', html: ICON.minus });
    var plus = el('button', { class: 'step-btn', type: 'button', 'aria-label': '增大', html: ICON.plus });
    minus.addEventListener('click', function () { nudge(p, -1); });
    plus.addEventListener('click', function () { nudge(p, +1); });
    slider.addEventListener('input', function () { setParam(p.id, parseFloat(slider.value), { fromSlider: true }); });
    var row = el('div', { class: 'row', 'data-id': p.id }, head, el('div', { class: 'row-ctrl' }, minus, slider, plus));
    state.rowEls[p.id] = { row: row, pill: pill, slider: slider };
    updateRow(p.id);
    return row;
  }

  function updateRow(id, fromSlider) {
    var p = XP.byId[id];
    var r = state.rowEls[id];
    if (!p || !r) { return; }
    var v = state.values[id];
    if (!fromSlider) { r.slider.value = String(v); }
    var pct = (v - p.min) / (p.max - p.min) * 100;
    r.slider.style.setProperty('--pct', clamp(pct, 0, 100).toFixed(2) + '%');
    r.pill.textContent = valueText(p, v);
    var base = state.synced && state.synced[id] !== undefined ? state.synced[id] : p.def;
    r.pill.classList.toggle('changed', enc(p, v) !== enc(p, base));
  }
  function updateAllRows() {
    for (var i = 0; i < XP.params.length; i++) { updateRow(XP.params[i].id); }
    updateGearChips();
  }

  function editValue(p) {
    var cur = state.values[p.id];
    var input = el('input', {
      type: 'text', inputmode: p.dec > 0 ? 'decimal' : 'numeric', value: String(cur),
      style: 'width:100%;background:var(--card-2);border:1px solid var(--line);border-radius:10px;padding:10px 12px;font-size:16px;outline:none'
    });
    var sheet = showModal(
      '<h3>精确输入</h3>' +
      '<p style="margin-bottom:10px">' + p.title + '（范围 ' + p.min + ' ~ ' + p.max + ' ' + p.unit + '）</p>' +
      '<div id="dlgInput"></div>' +
      '<div class="sheet-actions"><button class="btn" data-act="cancel">取消</button><button class="btn primary" data-act="ok">确定</button></div>',
      'dialog'
    );
    $('#dlgInput', sheet).appendChild(input);
    setTimeout(function () { try { input.focus(); input.select(); } catch (e) { } }, 60);
    function ok() {
      var v = parseFloat(String(input.value).replace(',', '.'));
      if (isNaN(v)) { toast('请输入数字'); return; }
      closeModal();
      setParam(p.id, v);
    }
    input.addEventListener('keydown', function (e) { if (e.key === 'Enter') { ok(); } });
    $('button[data-act="cancel"]', sheet).addEventListener('click', closeModal);
    $('button[data-act="ok"]', sheet).addEventListener('click', ok);
  }

  // ============================================================
  // 电机采样
  // ============================================================
  // 只有「模拟演示」里采样才会生成演示数据；未连接 / 实车连接时绝不显示或生成
  // 任何未实测的采样结果（state.sample 为 null，state.sampleFrom 标记来源）。
  function computeDemoSample() {
    var poles = Number(state.values.poles) || 30;
    function j(a) { return 1 + (Math.random() - 0.5) * a; }
    var kv = roundTo(8.99 * j(0.06), 2);
    var rpm72 = Math.round(kv * 72);
    var maxRpm = Math.round(rpm72 * (700 / 647));
    var vmax = Math.round(rpm72 * 0.0912);
    var psiF = roundTo(19.04 * (30 / poles) * j(0.04), 2);
    var ls = Math.round(86 * j(0.08));
    var rsEst = roundTo(28.5 * j(0.06), 1);
    var dI = roundTo(14.99 * j(0.05), 2);
    var dV = Math.round(427 * j(0.05));
    var diff = roundTo(0.3 * j(0.6) + 0.05, 1);
    var base = [0.0, 2.0, -2.6, 1.4, -2.6, 1.6];
    var hall = base.map(function (x) {
      var v = roundTo(x + (Math.random() - 0.5) * 0.8, 1);
      return Math.abs(v) < 0.05 ? 0 : v;
    });
    return {
      progress: 100, psiF: psiF, ls: ls, rsEst: rsEst, rsCfg: state.sample ? state.sample.rsCfg : 30.5,
      dI: dI, dV: dV, diff: diff, maxRpm: maxRpm, rpm72: rpm72, kv: kv, vmax: vmax,
      hallOk: 6, hallSamples: 255, hall: hall
    };
  }
  function degText(v) { return (v >= 0 ? '+' : '') + Number(v).toFixed(1) + '°'; }

  function renderSampleCard(card) {
    card.innerHTML = '';
    var sm = state.sample;
    var has = !!sm;
    var from = state.sampleFrom || '';
    var sampling = state.sampling;
    var stText, pctText, pctCls, badgeCls, barPct;
    if (sampling) {
      stText = sampling.phase;
      pctText = Math.round(sampling.progress) + '%'; pctCls = '';
      badgeCls = from === 'sim' ? 'badge-ok badge-demo' : 'badge-ok';
      barPct = sampling.progress;
    } else if (has) {
      stText = from === 'sim'
        ? '模拟采样完成 · 演示数据（非实车辨识）'
        : '采样完成 · 应用参数会保留已配置的 Rs';
      pctText = '100%'; pctCls = '';
      badgeCls = from === 'sim' ? 'badge-ok badge-demo' : 'badge-ok';
      barPct = 100;
    } else if (state.mode === 'ble') {
      stText = '尚未采样 · 实车采样不可用（不会生成假数据）';
      pctText = '--'; pctCls = ' idle';
      badgeCls = 'badge-ok badge-idle';
      barPct = 0;
    } else {
      stText = '尚未采样 · 未连接车辆';
      pctText = '--'; pctCls = ' idle';
      badgeCls = 'badge-ok badge-idle';
      barPct = 0;
    }
    var banner = el('div', { class: 'sample-banner' },
      el('span', { class: badgeCls, html: ICON.check }),
      el('span', { class: 'st', id: 'smpSt', text: stText }),
      el('span', { class: 'pct num' + pctCls, id: 'smpPct', text: pctText })
    );
    var bar = el('div', { class: 'progress' }, el('i', { id: 'smpBar', style: 'width: ' + barPct + '%' }));
    card.appendChild(banner); card.appendChild(bar);

    function tileVal(main, unit) {
      if (!has) { return '<span class="num mut">—</span>'; }
      return '<span class="num">' + main + '</span> <small>' + unit + '</small>';
    }
    card.appendChild(el('div', { class: 'tiles c3' },
      tile('辨识磁链 ψf', tileVal(has ? sm.psiF.toFixed(2) : '', 'mWb')),
      tile('辨识电感 Ls', tileVal(has ? String(sm.ls) : '', 'μH')),
      tile('回路估算', tileVal(has ? sm.rsEst.toFixed(1) : '', 'mΩ'))
    ));
    var noteText;
    if (has) {
      noteText = '已配置 Rs ' + sm.rsCfg.toFixed(1) + ' mΩ · 回路估算含线路和功率器件，保留原 Rs。 ΔI ' + sm.dI.toFixed(2) +
        ' A · ΔV ' + sm.dV + ' mV · 两次相差 ' + sm.diff.toFixed(1) + ' mΩ' +
        (from === 'sim' ? '（演示值按极对数与历史基准随机生成）' : '');
    } else {
      noteText = '采样需要车辆配合注入测试脉冲并由控制器回传结果；本版本尚未获得控制器的辨识 / 采样指令，' +
        '因此未连接或已连接车辆时都不会生成采样数据（仅「模拟演示」可查看采样流程与演示值）。';
    }
    card.appendChild(el('div', { class: 'sample-note' + (has ? '' : ' dim'), text: noteText }));
    card.appendChild(el('div', { class: 'tiles c3' },
      tile('实测最高转速', tileVal(has ? String(sm.maxRpm) : '', 'RPM')),
      tile('72V 折算定转', tileVal(has ? String(sm.rpm72) : '', 'RPM')),
      tile('电机 KV / 极速', tileVal(has ? sm.kv.toFixed(2) + ' · ' + sm.vmax + 'k' : '', ''))
    ));

    // 极对数 / 安全封顶 两行
    var polesRow = createRow(XP.byId.poles);
    card.appendChild(polesRow);
    card.appendChild(createRow(XP.byId.rpmCap));

    // 霍尔扇区
    var hallOk = has && sm.hallOk >= 6;
    var hallRight = has
      ? (sm.hallOk + '/6 扇区' + (hallOk ? '正常' : '异常') + ' · 样本 ' + sm.hallSamples)
      : '未采样 · 样本 --';
    card.appendChild(el('div', { class: 'hall-head' },
      el('span', { class: 'l', text: '霍尔扇区' }),
      el('span', { class: 'r' + (has ? (hallOk ? '' : ' bad') : ' idle'), id: 'hallRight', text: hallRight })
    ));
    var grid = el('div', { class: 'hall-grid' });
    for (var hi = 0; hi < 6; hi++) {
      grid.appendChild(el('div', { class: 'hall-cell' },
        el('div', { class: 'k', text: 'H' + (hi + 1) }),
        el('div', { class: 'v num' + (has ? '' : ' mut'), text: has ? degText(sm.hall[hi]) : '—' })
      ));
    }
    card.appendChild(grid);

    var btnAuto = el('button', { class: 'btn btn-auto', type: 'button', html: ICON.auto + '<span>自动采样</span>' });
    var btnApply = el('button', { class: 'btn btn-apply', type: 'button', html: ICON.apply + '<span>应用参数</span>' });
    if (sampling) { btnAuto.disabled = true; }
    if (sampling || !has) { btnApply.disabled = true; }
    btnAuto.addEventListener('click', function () { runSample('auto'); });
    btnApply.addEventListener('click', applySample);
    card.appendChild(el('div', { class: 'sample-actions' }, btnAuto, btnApply));

    var btnManual = el('button', { class: 'btn-manual', type: 'button', html: ICON.manual + '<span>手动采样</span>' });
    if (sampling) { btnManual.disabled = true; }
    btnManual.addEventListener('click', function () { runSample('manual'); });
    card.appendChild(btnManual);
  }
  function tile(k, vHtml) {
    return el('div', { class: 'tile' }, el('div', { class: 'k', text: k }), el('div', { class: 'v', html: vHtml }));
  }
  function updateSampleProgress() {
    var s = state.sampling;
    if (!s) { return; }
    var st = $('#smpSt'), pct = $('#smpPct'), bar = $('#smpBar');
    if (st) { st.textContent = s.phase; }
    if (pct) { pct.textContent = Math.round(s.progress) + '%'; }
    if (bar) { bar.style.width = s.progress + '%'; }
  }
  function runSample(kind) {
    if (state.sampling) { return; }
    if (state.mode === 'ble') {
      pushLog('采样取消：未获得控制器辨识指令，实车采样不可用（不生成模拟数据）', 'err');
      toast('已连接车辆，但自动采样需要控制器专用辨识指令（APK 中未包含），本版本不会伪造采样结果；可点「模拟演示」查看采样演示', 4600);
      return;
    }
    if (state.mode !== 'sim') {
      pushLog('采样取消：尚未连接车辆，未生成任何数据');
      toast('未连接车辆，无法采样：请先点「连接车辆」；没有车辆可点「模拟演示」体验采样流程', 4000);
      return;
    }
    var duration = kind === 'manual' ? 4200 : 1900;
    state.sampling = { progress: 0, phase: '准备模拟采样…' };
    renderSection('sample');
    pushLog((kind === 'manual' ? '手动' : '自动') + '模拟采样开始（演示）：极对数 ' + state.values.poles);
    var t0 = (window.performance && performance.now) ? performance.now() : Date.now();
    var timer = setInterval(function () {
      var s = state.sampling;
      if (!s) { clearInterval(timer); return; }
      var now = (window.performance && performance.now) ? performance.now() : Date.now();
      var p = Math.min(100, (now - t0) / duration * 100);
      s.progress = p;
      var pre = (kind === 'manual' ? '手动' : '自动') + '模拟采样：';
      if (p < 25) { s.phase = pre + '注入模拟测试脉冲…'; }
      else if (p < 55) { s.phase = '模拟辨识磁链与电感…'; }
      else if (p < 80) { s.phase = '模拟校验霍尔扇区…'; }
      else if (p < 100) { s.phase = '计算定转 / KV / 极速…'; }
      updateSampleProgress();
      if (p >= 100) {
        clearInterval(timer);
        var res = computeDemoSample();
        res.progress = 100;
        state.sample = res;
        state.sampling = null;
        state.sampleFrom = 'sim';
        renderSection('sample');
        pushLog('模拟采样完成（演示数据，非实车）：最高转速 ' + res.maxRpm + ' RPM，KV ' + res.kv + '，ψf ' + res.psiF.toFixed(2) + ' mWb', 'ok');
        toast('模拟采样完成（演示数据，非实车）：最高转速 ' + res.maxRpm + ' RPM · KV ' + res.kv, 3400);
      }
    }, 90);
  }
  function applySample() {
    var sm = state.sample;
    if (!sm) { return; }
    if (state.sampleFrom === 'sim') {
      pushLog('应用模拟采样结果（演示数据，仅本机界面，未写入车辆）：极对数 ' + state.values.poles, 'ok');
      toast('已应用模拟采样结果（演示数据，未写入车辆）', 3000);
      return;
    }
    pushLog('应用采样参数：极对数 ' + state.values.poles, 'ok');
    toast('已应用采样参数', 3000);
  }

  // ============================================================
  // 实时数据
  // ============================================================
  var LIVE_TILES = [
    { key: 'speed', k: '车速', u: 'km/h', d: 1 },
    { key: 'rpm', k: '电机转速', u: 'RPM', d: 0 },
    { key: 'power', k: '输出功率', u: 'W', d: 0 },
    { key: 'busI', k: '母线电流', u: 'A', d: 1 },
    { key: 'phaseI', k: '相电流', u: 'A', d: 1 },
    { key: 'volt', k: '母线电压', u: 'V', d: 1 },
    { key: 'temp', k: '控制器温度', u: '℃', d: 1 },
    { key: 'soc', k: '电量 SOC', u: '%', d: 0 },
    { key: 'gear', k: '当前档位', u: '', d: 0 }
  ];
  function renderLiveCard(card) {
    card.innerHTML = '';
    var head = el('div', { class: 'live-head' },
      el('span', { class: 'live-src', id: 'liveSrc', html: liveSourceHtml() })
    );
    card.appendChild(head);
    var grid = el('div', { class: 'tiles c3' });
    state.liveTileEls = {};
    LIVE_TILES.forEach(function (t) {
      var v = el('span', { class: 'num', id: 'lv_' + t.key, text: '--' });
      var tileEl = el('div', { class: 'tile live-tile' },
        el('div', { class: 'k', text: t.k }),
        el('div', { class: 'v' }, v, t.u ? el('small', { text: t.u }) : null)
      );
      state.liveTileEls[t.key] = { val: v, tile: tileEl };
      grid.appendChild(tileEl);
    });
    card.appendChild(grid);
    card.appendChild(el('div', { class: 'live-bar' }, el('i', { id: 'liveBar' })));
    updateLiveTiles();
  }
  function liveSourceHtml() {
    if (state.mode === 'sim') { return '数据来源：<b>模拟演示</b> · 按当前档位参数实时推算'; }
    if (state.mode === 'ble') {
      if (state.liveFrom === 'ble') { return '数据来源：<b>实车读取</b> · DIS 0x01 实时寄存器'; }
      if (state.liveFrom === 'sim') { return '车端未返回实时寄存器，已切换 <b>模拟推算</b>'; }
      return '正在读取实时数据…';
    }
    return '未连接 · 点击上方「连接车辆」或「模拟演示」查看实时数据';
  }
  function updateLiveSource() {
    var n = $('#liveSrc');
    if (n) { n.innerHTML = liveSourceHtml(); }
  }
  function updateLiveTiles() {
    var L = state.live;
    LIVE_TILES.forEach(function (t) {
      var e = state.liveTileEls[t.key];
      if (!e) { return; }
      if (!L) { e.val.textContent = '--'; e.tile.classList.remove('regen'); return; }
      if (t.key === 'gear') {
        e.val.textContent = state.gear + ' 档';
      } else {
        var v = L[t.key];
        if (v === undefined || v === null || isNaN(v)) { e.val.textContent = '--'; }
        else { e.val.textContent = Number(v).toFixed(t.d); }
      }
      if (t.key === 'busI') { e.tile.classList.toggle('regen', Number(L.busI) < -0.5); }
    });
    var bar = $('#liveBar');
    if (bar) {
      var lim = Number(state.values['limit' + state.gear]) || 150;
      var sp = L ? Number(L.speed) || 0 : 0;
      bar.style.width = clamp(sp / lim * 100, 0, 100).toFixed(1) + '%';
    }
  }

  // ---------- 模拟引擎 ----------
  function startSim() {
    if (state.mode === 'ble') { disconnectBle(true); }
    stopLivePoll();
    state.mode = 'sim';
    state.sn = 'SIM-0001';
    state.deviceName = '模拟车辆';
    state.liveFrom = 'sim';
    state.writtenFlag = false;
    state.sim = {
      t: 0, speed: 0, target: 0, throttle: 0, throttleTarget: 0, nextChange: 0,
      temp: 31.5, volt: 72.6, acc: 0
    };
    state.live = { speed: 0, rpm: 0, power: 0, busI: 0, phaseI: 0, volt: 72.6, temp: 31.5, soc: 78 };
    state.liveTimer = setInterval(function () { tickSimModel(); updateLiveTiles(); }, 350);
    updateConnUI();
    updateLiveSource();
    updateAllRows();
    renderSection('model');
    refreshSync();
    pushLog('进入模拟演示：SN SIM-0001，档位 ' + state.gear + '（模拟数据随参数实时变化，不会写入真实车辆）', 'ok');
    toast('模拟演示已开启：拖动参数 / 切换档位，实时数据会跟着变化', 3200);
  }
  function stopSim() {
    if (state.mode !== 'sim') { return; }
    stopLivePoll();
    state.mode = 'idle'; state.sn = ''; state.deviceName = '';
    state.live = null; state.liveFrom = ''; state.sim = null;
    // 退出模拟后，模拟采样结果一并作废，避免被误当成实车数据
    state.sampling = null;
    if (state.sampleFrom === 'sim') { state.sample = null; state.sampleFrom = ''; }
    renderSection('sample');
    renderSection('model');
    updateConnUI(); updateLiveSource(); updateLiveTiles(); updateAllRows(); refreshSync();
  }
  function tickSimModel() {
    var sp = state.sim;
    if (!sp) { return; }
    var v = state.values;
    var g = state.gear;
    sp.t += 0.35;
    var lim = Number(v['limit' + g]) || 150;
    if (sp.t >= sp.nextChange) {
      var r = Math.random();
      if (r < 0.16) { sp.target = 0; sp.throttleTarget = 0; }
      else { sp.target = lim * (0.28 + Math.random() * 0.6); sp.throttleTarget = 0.48 + Math.random() * 0.52; }
      sp.nextChange = sp.t + 4 + Math.random() * 5;
    }
    var maxPhase = Number(v['maxPhase_' + g]) || 240;
    var busCont = Number(v['busCont_' + g]) || 60;
    var ebrake = Number(v['ebrake_' + g]) || 0;
    var coast = Number(v['coast_' + g]) || 0;
    var regenLim = Number(v['regenLimit_' + g]) || 20;
    var nitro = Number(v.nitro) || 85;
    var target = Math.min(sp.target, lim);

    sp.throttle = clamp(sp.throttleTarget - sp.throttle, -0.14, 0.14) + sp.throttle;
    if (sp.speed < target) {
      sp.speed = Math.min(target, sp.speed + 0.8 + sp.throttle * 6.2);
      sp.acc = 1;
    } else if (sp.speed > target + 0.3) {
      sp.speed = Math.max(target, sp.speed - (target === 0 ? 2.6 : 3.4));
      sp.acc = -1;
    } else { sp.acc = 0; }

    var busI = 0, phaseI = 0, dir = 0;
    var load = 0.5 + 0.5 * Math.min(1, sp.speed / Math.max(35, lim * 0.7));
    if (sp.acc > 0) {
      dir = 1;
      phaseI = Math.min(maxPhase, sp.throttle * maxPhase * (0.6 + 0.4 * load));
      busI = Math.min(busCont, sp.throttle * busCont * (0.62 + 0.38 * load));
    } else if (sp.acc >= 0 && sp.throttle > 0.08 && sp.speed > 0.5) {
      // 匀速巡航：维持车速仍需输出电流
      dir = 1;
      phaseI = Math.min(maxPhase, sp.throttle * maxPhase * (0.42 + 0.38 * load));
      busI = Math.min(busCont, sp.throttle * busCont * (0.40 + 0.34 * load));
    } else if (sp.throttle > 0.05 && sp.speed <= 0.5) {
      dir = 1;
      phaseI = Math.min(maxPhase, sp.throttle * maxPhase * 0.55 * (state.sim.t % 3 < 0.6 ? 0.12 : 1)); // 起步前段
      busI = Math.min(busCont, sp.throttle * busCont * 0.35 * (state.sim.t % 3 < 0.6 ? 0.12 : 1));
    } else if (sp.speed > 0.5) {
      dir = -1;
      if (ebrake > 0) {
        phaseI = ebrake * 0.72;
        busI = -Math.min(regenLim, ebrake * 0.30 + coast * 0.45);
      } else if (coast > 0) {
        phaseI = coast * 0.45;
        busI = -Math.min(regenLim, coast * 0.42);
        sp.speed = Math.max(target, sp.speed - 1.2);
      }
    }
    if (dir > 0 && sp.throttle > 0.93 && nitro > busCont) {
      busI = Math.min(nitro, Math.max(busI, busCont) + (nitro - busCont) * 0.55);
    }

    // 电压：带载下垂 / 回收上浮
    var vTarget = 74.2 - busI * 0.036 - (sp.acc > 0 ? 0.4 : 0);
    sp.volt += (vTarget - sp.volt) * 0.35;
    sp.volt = clamp(sp.volt, 60, 84.5);
    // 温度
    sp.temp += (phaseI / Math.max(1, maxPhase)) * 0.16 - (sp.temp - 30.5) * 0.006;
    sp.temp = clamp(sp.temp, 25, 98);

    var rpm = Math.round(sp.speed * 1000 / (60 * 1.35));
    state.live = {
      speed: sp.speed, rpm: rpm, power: Math.round(sp.volt * busI),
      busI: busI, phaseI: phaseI, volt: sp.volt, temp: sp.temp,
      soc: Math.max(30, 78 - sp.t * 0.002)
    };
    if (state.mode === 'sim' && state.liveFrom !== 'sim') { state.liveFrom = 'sim'; updateLiveSource(); }
  }

  // ============================================================
  // 分组渲染
  // ============================================================
  function gearOf(id) {
    for (var i = 0; i < XP.GEARS.length; i++) { if (XP.GEARS[i].id === id) { return XP.GEARS[i]; } }
    return null;
  }
  function gearChip(g) {
    var v = state.values;
    var l1 = '相' + v['maxPhase_' + g.id] + 'A · 母' + v['busCont_' + g.id] + 'A';
    var l2 = '刹' + v['ebrake_' + g.id] + 'A · 收' + (Number(v['coast_' + g.id]) > 0 ? v['coast_' + g.id] + 'A' : '0A');
    return el('button', {
      class: 'gear-chip' + (state.gear === g.id ? ' sel' : ''), type: 'button', 'data-gear': g.id,
      onclick: function () { selectGear(g.id); }
    }, el('b', { text: g.name }), el('span', { class: 'num', text: l1 }), el('span', { class: 'num', text: l2 }));
  }
  function gearChipsEl() {
    var wrap = el('div', { class: 'gear-chips' });
    XP.GEARS.forEach(function (g) { wrap.appendChild(gearChip(g)); });
    return wrap;
  }
  function updateGearChips() {
    var wrap = $('.gear-chips');
    if (!wrap) { return; }
    wrap.innerHTML = '';
    XP.GEARS.forEach(function (g) { wrap.appendChild(gearChip(g)); });
  }
  function selectGear(id) {
    if (state.gear === id) { return; }
    state.gear = id;
    try { localStorage.setItem(LS_GEAR, id); } catch (e) { }
    renderSection('gear');
    updateLiveTiles();
    pushLog('切换到 ' + id + ' 档（限速 ' + state.values['limit' + id] + ' km/h）');
  }

  function renderGearCard(card) {
    card.innerHTML = '';
    card.appendChild(gearChipsEl());
    var g = gearOf(state.gear);
    var list = XP.params.filter(function (p) { return p.group === 'gear' && (!p.gear || p.gear === state.gear); });
    list.forEach(function (p) {
      var title = p.title;
      if (p.gear && g) { title = g.name + '（' + g.tier + '） · ' + p.title; }
      card.appendChild(createRow(p, { title: title }));
    });
  }

  // ============================================================
  // 车型识别与电流 / 弱磁推荐
  // ============================================================
  function activeModel() {
    if (state.mode === 'ble') {
      if (state.detected && state.detected.model) {
        return { model: state.detected.model, auto: true, basis: state.detected.basis, from: 'auto' };
      }
      var mm = XM.byId[state.manualModel];
      if (mm) { return { model: mm, auto: false, basis: '手动指定（未自动识别或已手动覆盖）', from: 'manual' }; }
      return null;
    }
    var m2 = XM.byId[state.manualModel];
    if (m2) {
      return {
        model: m2, auto: false,
        basis: state.mode === 'sim' ? '模拟演示车型（手动选择）' : '手动选择（未连接车辆，仅预览推荐）',
        from: state.mode === 'sim' ? 'sim' : 'manual'
      };
    }
    return null;
  }

  function presetChanges(pre) {
    var ids = Object.keys(pre.values), out = [];
    ids.forEach(function (id) {
      var p = XP.byId[id];
      if (!p) { return; }
      if (enc(p, state.values[id]) !== enc(p, pre.values[id])) {
        out.push({ id: id, p: p, from: state.values[id], to: pre.values[id] });
      }
    });
    return out;
  }

  function onModelSelect(id) {
    state.manualModel = (id && XM.byId[id]) ? id : '';
    try { localStorage.setItem(LS_MODEL, state.manualModel); } catch (e) { }
    if (state.mode === 'ble') {
      if (state.detected && (!state.manualModel || state.detected.model.id !== state.manualModel)) {
        state.detected = null;
        pushLog('已手动更改车型：' + (state.manualModel ? XM.byId[state.manualModel].name : '不指定'));
      }
    } else if (state.manualModel) {
      pushLog((state.mode === 'sim' ? '演示车型设为 ' : '手动选择车型：') + XM.byId[state.manualModel].name);
    }
    renderSection('model');
  }

  function detectModelForVehicle() {
    state.detected = null;
    var det = XM.identify(state.sn, (state.session && state.session.name) || state.deviceName);
    if (det) {
      state.detected = det;
      state.manualModel = det.model.id;
      try { localStorage.setItem(LS_MODEL, state.manualModel); } catch (e) { }
      pushLog('自动识别车型：' + det.model.name + '（依据：' + det.basis + '）', 'ok');
      return det;
    }
    pushLog('未能从广播名 / SN 自动识别车型（SN ' + (state.sn || '—') + '），请在「车型识别与电流 / 弱磁推荐」中手动选择', 'err');
    return null;
  }

  function presetSummary(pre) {
    var v = pre.values;
    return 'S 档：母 ' + v.busCont_S + 'A · 相 ' + v.maxPhase_S + 'A · ' + v.limitS + ' km/h ｜ 弱磁 ' +
      v.fwBase + ' / ' + v.fwLow + ' A';
  }

  function refreshModelMarks() {
    var am = activeModel();
    var wrap = $('#modelPresets');
    if (!am || !wrap) { return; }
    var any = false;
    $$('.mp', wrap).forEach(function (btn) {
      var lv = btn.getAttribute('data-level');
      var sel = presetChanges(XM.buildPreset(am.model, lv)).length === 0;
      if (sel) { any = true; }
      btn.classList.toggle('sel', sel);
    });
    var cur = $('#modelCur');
    if (any) {
      if (cur && cur.parentNode) { cur.parentNode.removeChild(cur); }
    } else if (!cur) {
      wrap.parentNode.appendChild(el('div', { class: 'model-cur', id: 'modelCur', text: '当前参数：自定义（与以上四档推荐均不一致）' }));
    }
  }

  function renderModelCard(card) {
    card.innerHTML = '';
    var am = activeModel();
    var m = am ? am.model : null;
    if (m) {
      var sub = (am.auto ? '已自动识别' : '未自动识别 · 当前为手动选择') + ' · 依据：' + am.basis;
      card.appendChild(el('div', { class: 'model-head' },
        el('div', { class: 'model-badge ' + (am.auto ? 'ok' : 'warn'), text: am.auto ? '识' : '选' }),
        el('div', null,
          el('div', { class: 'model-title', id: 'modelTitle', text: m.name + '（' + m.cls + '）' }),
          el('div', { class: 'model-sub', id: 'modelBasis', text: sub })
        )
      ));
    } else {
      var sub0 = state.mode === 'ble'
        ? '未能自动识别车型（SN ' + (state.sn || '—') + '），请在下方手动选择'
        : (state.mode === 'sim' ? '模拟演示中：请在下方选择演示车型以查看推荐' : '未连接车辆：连接后自动识别，或先在下方选择车型预览推荐');
      card.appendChild(el('div', { class: 'model-head' },
        el('div', { class: 'model-badge', text: '?' }),
        el('div', null,
          el('div', { class: 'model-title', id: 'modelTitle', text: '未识别车型' }),
          el('div', { class: 'model-sub', id: 'modelBasis', text: sub0 })
        )
      ));
    }

    if (m) {
      function kv(k, v) {
        return el('div', { class: 'model-kv' }, el('span', { class: 'k', text: k }), el('span', { class: 'v', text: v }));
      }

      // —— 电流推荐置顶：档位电流、弱磁与限速推荐 ——
      card.appendChild(el('div', { class: 'model-preset-label' },
        el('b', { text: '档位电流、弱磁与限速推荐' }),
        el('small', { text: state.mode === 'ble' ? '仅为建议，不会自动写入车辆' : (state.mode === 'sim' ? '模拟演示：仅修改本机参数' : '离线预览：未连接车辆') })
      ));
      var wrap = el('div', { class: 'model-presets', id: 'modelPresets' });
      var anySel = false;
      XM.LEVELS.forEach(function (lv) {
        var pre = XM.buildPreset(m, lv.id);
        var sel = presetChanges(pre).length === 0;
        if (sel) { anySel = true; }
        wrap.appendChild(el('button', {
          class: 'mp' + (sel ? ' sel' : ''), type: 'button', 'data-level': lv.id,
          onclick: function () { applyModelPreset(lv.id); }
        },
          el('div', { class: 'mp-top' }, el('span', { class: 'mp-name', text: lv.label }), el('span', { class: 'mp-tick', html: ICON.check })),
          el('div', { class: 'mp-desc', text: lv.desc }),
          el('div', { class: 'mp-nums' + (lv.id === 'aggressive' ? ' warn' : ''), text: presetSummary(pre) })
        ));
      });
      card.appendChild(wrap);
      if (!anySel) {
        card.appendChild(el('div', { class: 'model-cur', id: 'modelCur', text: '当前参数：自定义（与以上四档推荐均不一致）' }));
      }

      // —— 车型详情（平台 / 控制器 / 限流 / 极速 / 解除限速）——
      card.appendChild(el('div', { class: 'model-preset-label' },
        el('b', { text: '车型详情' })));
      card.appendChild(kv('平台 / 电机', m.platform));
      card.appendChild(kv('控制器', m.ctrl));
      card.appendChild(kv('原厂限流',
        '母线 ' + m.bus + ' A' + (m.busEst ? '（估算）' : '') + ' · 相电流上限 ' + m.phase + ' A' + (m.phaseEst ? '（估算）' : '') +
        ' · 建议上限：母线 ' + m.hard.bus + ' A / 相 ' + m.hard.phase + ' A'));
      card.appendChild(kv('原厂极速',
        m.top + ' km/h' + (m.topEst ? '（估算）' : '') + ' · 极对数 ' + m.poles + (m.ebike ? ' · 新国标电自（法定 25 km/h）' : '')));
      var ul = m.unlock;
      if (m.ebike && ul) {
        card.appendChild(kv('解除限速后（参考）',
          (ul.topText || ('约 ' + ul.top + ' km/h')) + ' · 母线放流约 ' + ul.bus + ' A' + (ul.busEst ? '（估算）' : '') +
          ' · 相电流约 ' + ul.phase + ' A' + (ul.phaseEst ? '（估算）' : '') +
          '（前提：原厂控制器 + 原厂电机 + 换高倍率/高压锂电，非原厂 48V 电池；数据来自网络实测/整理，非官方）'));
      } else {
        card.appendChild(kv('解除限速后（参考）',
          '电摩无法定 25 km/h 限速；此档仅放开 E/D 档限速至原厂极速 ' + m.top + ' km/h，电流沿用原厂'));
      }
      card.appendChild(el('div', { class: 'model-source',
        text: '数据来源：' + m.src + (m.unlock && m.unlock.src ? '；解除限速后：' + m.unlock.src : '') +
          '。各档分配与弱磁值为参考推算，不代表固件真实标定，年款 / 批次不同可能有差异，以实车为准。' }));
      card.appendChild(el('div', { class: 'model-warn',
        text: '⚠ 风险提示：电流、弱磁与限速越高，控制器 / 电机 / 电池的电流和发热越大，可能导致烧毁、起火、续航骤降、失去质保或行车事故。请一次只改一档、小步实测；一切后果由使用者自行承担。电自本身车速法定只有 25 km/h，本工具只供个人研究测试，只准在赛道、封闭道路自行实验，自行上路后的责任与本人无关，再次强调！' }));
    }
    if (m) { refreshModelMarks(); }

    // 车型选择：左「电自」右「电摩」两个按钮 Tab，按系列分组展示
    var pickerLabel = state.mode === 'sim' ? '演示车型' : ((state.mode === 'ble' && am && am.auto) ? '手动更改车型' : '手动选择车型');
    var tabs = el('div', { class: 'model-tabs', role: 'tablist', 'aria-label': '车型分类' });
    function tabBtn(key, label, cnt) {
      var b = el('button', {
        class: 'mtab' + (state.modelTab === key ? ' sel' : ''), type: 'button', role: 'tab',
        'aria-selected': state.modelTab === key ? 'true' : 'false',
        onclick: function () {
          state.modelTab = key;
          try { localStorage.setItem(LS_TAB, key); } catch (e) { }
          renderSection('model');
        }
      },
        el('span', { class: 'mtab-name', text: label }),
        el('span', { class: 'mtab-cnt', text: String(cnt) + ' 款' })
      );
      tabs.appendChild(b);
    }
    var ebikes = XM.list.filter(function (mm) { return mm.ebike; });
    var emotos = XM.list.filter(function (mm) { return !mm.ebike; });
    tabBtn('ebike', '电自（新国标 25）', ebikes.length);
    tabBtn('emoto', '电摩 / 电轻摩', emotos.length);

    var pool = state.modelTab === 'ebike' ? ebikes : emotos;
    // 按系列分组
    function seriesOf(mm) { return mm.series || '其他'; }
    var grpOrder = [], grpMap = {};
    pool.forEach(function (mm) {
      var k = seriesOf(mm);
      if (!grpMap[k]) { grpMap[k] = []; grpOrder.push(k); }
      grpMap[k].push(mm);
    });
    grpOrder.sort(function (a, b) { return a < b ? -1 : (a > b ? 1 : 0); });
    var listWrap = el('div', { class: 'model-list' });
    grpOrder.forEach(function (g) {
      var items = grpMap[g];
      items.sort(function (a, b) { return a.name < b.name ? -1 : (a.name > b.name ? 1 : 0); });
      listWrap.appendChild(el('div', { class: 'model-group', text: g + ' 系列（' + items.length + '）' }));
      items.forEach(function (mm) {
        var isSel = state.manualModel === mm.id;
        var optTxt = mm.name.replace(/^九号\s*/, '') + ' · 原厂 ' + mm.top + ' km/h';
        var subTxt = mm.ctrl || mm.platform || '';
        if (mm.ebike && mm.unlock) { subTxt = '解限约 ' + mm.unlock.top + ' km/h · 放流约 ' + mm.unlock.bus + 'A' + (subTxt ? ' · ' + subTxt : ''); }
        var it = el('button', {
          class: 'mitem' + (isSel ? ' sel' : ''), type: 'button', 'data-id': mm.id,
          onclick: function () { onModelSelect(mm.id); }
        },
          el('span', { class: 'mitem-main' },
            el('span', { class: 'mitem-name', text: optTxt }),
            el('span', { class: 'mitem-sub', text: subTxt })
          ),
          isSel ? el('span', { class: 'mitem-tick', html: ICON.check }) : null
        );
        listWrap.appendChild(it);
      });
    });
    card.appendChild(el('div', { class: 'model-picker' },
      el('div', { class: 'model-picker-label', text: pickerLabel }),
      tabs, listWrap
    ));
  }

  async function applyModelPreset(level) {
    var am = activeModel();
    if (!am) { toast('请先连接车辆自动识别，或在下方手动选择车型', 3000); return; }
    var m = am.model;
    var pre = XM.buildPreset(m, level);
    var ch = presetChanges(pre);
    if (!ch.length) { toast('当前参数已与「' + pre.label + '」推荐值一致'); return; }

    var lines = ch.map(function (c) {
      var nm = c.p.title.replace(/（.*?）/g, '');
      var pref = c.p.gear ? (c.p.gear + ' 档 ') : '';
      return '· ' + pref + nm + '：' + valueText(c.p, c.from) + ' → ' + valueText(c.p, c.to);
    });
    var body = '车型：' + m.name + '（' + (am.auto ? '自动识别' : '手动选择') + '）\n' +
      '预设：' + pre.label + ' — ' + pre.desc + '\n\n' +
      '将套用 ' + ch.length + ' 项改动：\n' + lines.join('\n') + '\n\n' +
      '⚠ 风险提示：\n' +
      '· 调高母线 / 相电流、弱磁或限速会加大控制器、电机、电池的电流与发热，可能导致烧毁、起火、续航下降、质保失效或行车事故；\n' +
      '· 车型参考值来自网络公开资料与推算，可能与你的车辆年款 / 固件不符；\n' +
      '· 电自「解除限速后」按「原厂控制器 + 原厂电机 + 换高倍率/高压锂电（非原厂 48V 电池）」测算，来自网络实测与车主反馈，非官方数据；电自本身车速法定只有 25 km/h；\n' +
      '· 请逐项核对、分步小幅实测，车辆静止时操作；一切后果由使用者自行承担。\n' +
      '· 本工具只供个人研究测试，只准在赛道、封闭道路自行实验，自行上路后的责任与本人无关，再次强调！\n' +
      '套用后需再点底部「写入 Flash*」才会写入车辆。';
    var go = await confirmDialog('套用「' + pre.label + '」预设', body, '确认套用', '取消');
    if (!go) { return; }
    ch.forEach(function (c) { setParam(c.id, c.to); });
    saveValues();
    pushLog('已套用车型预设：' + m.name + ' · ' + pre.label + '（' + ch.length + ' 项改动）', 'ok');
    renderSection('model');
    refreshSync();
    toast('已套用「' + pre.label + '」' + ch.length + ' 项改动：请核对后点「写入 Flash*」生效', 3600);
  }

  // ============================================================
  // 启动声明（免责与责任划分）
  // ============================================================
  function bindLegal() {
    var ov = $('#legal');
    if (!ov) { return; }
    var ag = $('#legalAgree'), dn = $('#legalDeny');
    if (ag) {
      ag.addEventListener('click', function () {
        ov.classList.add('hide');
        pushLog('已阅读并同意使用前声明');
      });
    }
    if (dn) {
      dn.addEventListener('click', function () {
        $('#app').classList.add('hidden');
        var bar = doc.querySelector('.bottombar');
        if (bar) { bar.classList.add('hidden'); }
        var t = $('#toast');
        if (t) { t.classList.remove('show'); }
        var cardEl = $('#legalCard');
        if (cardEl) {
          cardEl.className = 'legal-card denied';
          cardEl.innerHTML = '<div class="legal-icon">×</div><h2>已退出</h2>' +
            '<p class="legal-lead">你未同意使用前声明，本工具不会启用，也不会读取或修改任何车辆数据。可直接关闭本页面 / 退出 App。</p>';
        }
      });
    }
  }

  var PRESET_VALUES = {
    '运动丝滑': { launchSlope: 300, throttleWeight: 40, standRes: 160, midResp: 380, highResp: 520, satBand: 80, throttleDeadzone: 3.0 },
    '线性均衡': { launchSlope: 420, throttleWeight: 55, standRes: 220, midResp: 480, highResp: 640, satBand: 72, throttleDeadzone: 2.5 },
    '弹射暴躁': { launchSlope: 620, throttleWeight: 80, standRes: 300, midResp: 640, highResp: 820, satBand: 55, throttleDeadzone: 1.5 }
  };
  function selectPreset(name) {
    state.values.throttlePreset = name;
    var pv = PRESET_VALUES[name];
    if (pv) {
      for (var id in pv) {
        if (XP.byId[id]) { setParam(id, pv[id]); }
      }
      pushLog('油门风格预设：' + name + '（已套用对应油门/响应斜率参数）', 'ok');
      toast('已套用「' + name + '」预设，可继续微调各斜率');
    } else {
      pushLog('油门曲线类型：' + name);
      toast('已选择「' + name + '」曲线（随参数一并下发）');
    }
    saveValues();
    updatePresetChips();
    refreshSync();
  }
  function presetChip(name) {
    var sel = state.values.throttlePreset === name;
    return el('button', {
      class: 'preset-chip' + (sel ? ' sel' : ''), type: 'button',
      html: (sel ? '<span class="tick">' + ICON.check + '</span>' : '') + '<span>' + name + '</span>',
      onclick: function () { selectPreset(name); }
    });
  }
  function updatePresetChips() {
    var wrap = $('.preset-chips');
    if (!wrap) { return; }
    wrap.innerHTML = '';
    var tp = XP.throttlePresets;
    tp.primary.concat(tp.secondary).forEach(function (n) {
      var c = presetChip(n);
      if (tp.secondary.indexOf(n) >= 0) { c.style.marginTop = '2px'; }
      wrap.appendChild(c);
    });
    // 次级选项换行：加一个行分隔
    wrap.innerHTML = '';
    var row1 = el('div', { class: 'preset-row' });
    tp.primary.forEach(function (n) { row1.appendChild(presetChip(n)); });
    var row2 = el('div', { class: 'preset-row' });
    tp.secondary.forEach(function (n) { row2.appendChild(presetChip(n)); });
    wrap.appendChild(row1); wrap.appendChild(row2);
  }
  function renderThrottleCard(card) {
    card.innerHTML = '';
    var tp = XP.throttlePresets;
    card.appendChild(el('div', { class: 'preset-label', text: tp.title }));
    var wrap = el('div', { class: 'preset-chips' });
    card.appendChild(wrap);
    updatePresetChips();
    var list = XP.params.filter(function (p) { return p.group === 'throttle'; });
    list.forEach(function (p) { card.appendChild(createRow(p)); });
  }

  // ============================================================
  // 电池与计量模块（容量 / SOC 校准）
  // ============================================================
  function saveBattery() {
    try { localStorage.setItem(LS_BATT, JSON.stringify(state.battery)); } catch (e) { }
  }
  // 估算当前 SOC（优化算法：开路电压 + 温度 + 回差平滑）
  function batteryEstimate() {
    var b = state.battery;
    var packV = (state.live && state.live.volt) ? state.live.volt : b.nomV;
    var info = XP.packInfo(b.chem, b.nomV);
    var soc = XP.estimateSoc({
      chem: b.chem, nomV: b.nomV, packV: packV, optimized: b.optimized,
      tempC: state.live && state.live.temp != null ? state.live.temp : 25,
      lastSoc: b.lastSoc
    });
    state.bv = { soc: soc, fullV: info.fullV, emptyV: info.emptyV, series: info.series, packV: packV };
    state.bvLive = (state.live && state.live.volt) ? 'live' : 'manual';
    return state.bv;
  }
  // 写入计量模块（电池类型 / 电压 / 容量 / 算法）
  async function writeBattery() {
    var b = state.battery;
    if (state.mode === 'sim') {
      state.battery.lastSoc = batteryEstimate().soc;
      saveBattery();
      pushLog('模拟写入计量模块：' + b.nomV + 'V ' + b.capAh + 'Ah', 'ok');
      toast('模拟模式：已按设置更新计量模块（未操作真实车辆）', 3200);
      renderSection('battery');
      return;
    }
    if (state.mode !== 'ble' || !state.session || !state.session.paired) {
      toast('请先点「连接车辆」完成蓝牙认证；没有车辆可点「模拟演示」体验', 3200);
      return;
    }
    // 找最接近的容量档 index + 电压码 → profile 字节
    var vCode = XP.BATT.voltageCode[b.nomV];
    if (vCode === undefined) {
      toast('标称电压需为 48V / 60V / 72V 之一');
      return;
    }
    var targetMah = Math.round(b.capAh * 1000);
    var idx = 0, bestDiff = Infinity;
    XP.bfgCapacityTable.forEach(function (mah, i) {
      var d = Math.abs(mah - targetMah);
      if (d < bestDiff) { bestDiff = d; idx = i; }
    });
    var profile = XP.encodeBfgProfile(idx, vCode);
    var actualAh = (XP.decodeBfgCapacity(profile) / 1000).toFixed(1);
    var go = await confirmDialog('写入计量模块（BFG）',
      '将向计量模块（板 0x10）写入容量档：\n' +
      '· 标称电压：' + b.nomV + 'V\n' +
      '· 容量档 index ' + idx + ' → 实际标称 ' + actualAh + 'Ah（最接近你填的 ' + b.capAh + 'Ah）\n' +
      '· profile 字节 0x' + profile.toString(16).toUpperCase().padStart(2, '0') + ' 写入寄存器 0x00\n\n' +
      '写入后需断电重启生效。因设置不当造成的后果由使用者自行承担。',
      '确认写入', '取消');
    if (!go) { return; }
    stopLivePoll();
    state.busy = 'write';
    try {
      var r = await state.session.writeReg(XP.BATT.board, XP.BATT.profileReg, profile, 1, 800);
      state.busy = false;
      if (r.status === 0 || r.status === 1) {
        state.battery.capAh = Number(actualAh);
        state.battery.lastSoc = batteryEstimate().soc;
        saveBattery();
        pushLog('计量模块容量档 @0x00 ← ' + profile.toString(16) + '（' + b.nomV + 'V / ' + actualAh + 'Ah）', 'ok');
        toast('计量模块已写入 ' + b.nomV + 'V / ' + actualAh + 'Ah，断电重启后生效', 3600);
      } else {
        toast('计量模块未应答写入（寄存器可能不匹配）', 4200);
      }
    } catch (e) {
      state.busy = false;
      toast('写入失败：' + e.message, 4200);
    }
    if (state.mode === 'ble' && state.session && state.session.paired) { startLivePoll(); }
    renderSection('battery');
  }
  // SOC 校准：把用户填写/当前估算的 SOC 写进计量模块，让车机仪表同步显示
  async function calibrateSoc() {
    var b = state.battery;
    var cur = batteryEstimate().soc;
    var input = el('input', {
      type: 'text', inputmode: 'numeric', value: String(cur),
      style: 'width:100%;background:var(--card-2);border:1px solid var(--line);border-radius:10px;padding:10px 12px;font-size:16px;outline:none'
    });
    var sheet = showModal(
      '<h3>校准 SOC</h3>' +
      '<p style="margin-bottom:10px">当前估算 ' + cur + '%。若仪表显示不对，请填写你认为正确的电量（0–100）：</p>' +
      '<div id="dlgSoc"></div>' +
      '<p class="sub" style="margin:8px 0 0">校准会把该值写入计量模块，车机仪表随即更新为校后的电量。</p>' +
      '<div class="sheet-actions"><button class="btn" data-act="cancel">取消</button><button class="btn primary" data-act="ok">写入并校准</button></div>',
      'dialog'
    );
    $('#dlgSoc', sheet).appendChild(input);
    setTimeout(function () { try { input.focus(); input.select(); } catch (e) { } }, 60);
    function ok() {
      var v = Math.round(parseFloat(String(input.value).replace(',', '.')));
      if (isNaN(v) || v < 0 || v > 100) { toast('请输入 0–100 的数字'); return; }
      closeModal();
      doCalibrateSoc(v);
    }
    input.addEventListener('keydown', function (e) { if (e.key === 'Enter') { ok(); } });
    $('button[data-act="cancel"]', sheet).addEventListener('click', closeModal);
    $('button[data-act="ok"]', sheet).addEventListener('click', ok);
  }
  async function doCalibrateSoc(socVal) {
    state.battery.lastSoc = socVal;
    state.battery.calibratedSoc = String(socVal);
    saveBattery();
    if (state.mode === 'sim') {
      pushLog('模拟 SOC 校准：仪表电量校准为 ' + socVal + '%', 'ok');
      toast('模拟模式：SOC 已校准为 ' + socVal + '%（未操作真实车辆）', 3200);
      renderSection('battery');
      return;
    }
    if (state.mode !== 'ble' || !state.session || !state.session.paired) {
      toast('已在本机记录校准值 ' + socVal + '%；连接车辆后点「写入 Flash*」再写入计量模块', 3600);
      renderSection('battery');
      return;
    }
    var B = XP.BATT;
    try {
      var raw = Math.round(socVal) & 0xffff;
      var r = await state.session.writeReg(B.board, B.socReg, raw, 2, 800);
      if (r.status === 0 || r.status === 1) {
        pushLog('SOC 校准 @0x' + B.socReg.toString(16) + ' ← ' + socVal + '%', 'ok');
        toast('SOC 已校准为 ' + socVal + '%，车机仪表已更新', 3600);
      } else {
        toast('计量模块未应答 SOC 写入（寄存器可能不匹配）', 4200);
      }
    } catch (e) {
      toast('SOC 写入失败：' + e.message, 4200);
    }
    renderSection('battery');
  }
  function renderBatteryCard(card) {
    card.innerHTML = '';
    var b = state.battery;
    var est = batteryEstimate();

    // 顶部：当前 SOC
    card.appendChild(el('div', { class: 'batt-head' },
      el('div', { class: 'batt-soc', html: '<span class="batt-soc-num">' + est.soc + '</span><span class="batt-soc-unit">%</span>' }),
      el('div', { class: 'batt-meta' },
        el('div', { class: 'batt-meta-line', text: b.nomV + 'V · 目标容量 ' + b.capAh + 'Ah' }),
        el('div', { class: 'batt-meta-line sub', text: (state.bvLive === 'live' ? '当前实测电压 ' + est.packV + 'V · ' : '未连接，按标称电压 ' + est.packV + 'V · ') + '写入后断电重启生效' })
      )
    ));

    // 电压档（48/60/72V）
    card.appendChild(el('div', { class: 'batt-label', text: '标称电压档' }));
    var vSeg = el('div', { class: 'seg batt-seg' });
    XP.BATT.voltPresets.forEach(function (vv) {
      vSeg.appendChild(el('button', { class: b.nomV === vv ? 'sel' : '', type: 'button', 'data-v': vv, text: vv + 'V',
        onclick: function () { state.battery.nomV = vv; saveBattery(); renderBatteryCard(card); } }));
    });
    card.appendChild(vSeg);

    // 容量输入（Ah）
    function numField(label, unit, val, onchg) {
      var inp = el('input', { type: 'text', inputmode: 'decimal', value: String(val) });
      inp.addEventListener('change', function () { onchg(inp.value); });
      return el('div', { class: 'batt-field' },
        el('span', { class: 'batt-field-label', text: label }), inp,
        el('span', { class: 'batt-field-unit', text: unit }));
    }
    card.appendChild(el('div', { class: 'batt-grid' },
      numField('电池容量', 'Ah', b.capAh, function (v) {
        var n = Number(v); if (!isNaN(n) && n > 0) { state.battery.capAh = n; saveBattery(); renderBatteryCard(card); }
      })
    ));

    // 操作按钮：写入计量模块 + 校准 SOC
    card.appendChild(el('div', { class: 'batt-actions' },
      el('button', { class: 'btn primary', type: 'button', onclick: writeBattery, text: '写入容量档' }),
      el('button', { class: 'btn', type: 'button', onclick: calibrateSoc, text: '校准 SOC' })
    ));

    if (state.mode === 'ble') {
      card.appendChild(el('div', { class: 'model-warn', style: 'margin-top:10px',
        text: '提示：「写入容量档」把电压档+容量档编码成 profile 字节写入计量模块（板 0x10 寄存器 0x00），写入后断电重启生效；「校准 SOC」把电量写入寄存器 0x02。这是对车辆计量模块的实质性修改，因设置不当导致电量显示/续航判断失误，后果由使用者自行承担。' }));
    }
  }

  // ============================================================
  // 松把动能回收（渐增）
  // ============================================================
  function renderRegenCard(card) {
    card.innerHTML = '';
    var v = state.values;

    // —— 回收模式（3 选 1）——
    card.appendChild(el('div', { class: 'regen-label', text: '回收模式' }));
    var modeSeg = el('div', { class: 'seg regen-seg' });
    var MODES = [
      { id: 'stock', name: '原厂回收', desc: '一松把立即回收' },
      { id: 'brakeOnly', name: '刹车才回收', desc: '松把滑行，捏刹车才回收' },
      { id: 'ramp', name: '优化版·缓慢增加', desc: '松把后回收力度逐渐增大' }
    ];
    MODES.forEach(function (m) {
      var btn = el('button', { class: m.id === state.regenMode ? 'sel' : '', type: 'button', 'data-v': m.id,
        onclick: function () { state.regenMode = m.id; applyRegenMode(); renderRegenCard(card); } },
        el('span', { class: 'regen-seg-name', text: m.name }),
        el('span', { class: 'regen-seg-desc', text: m.desc }));
      modeSeg.appendChild(btn);
    });
    card.appendChild(modeSeg);

    // —— 回收强度（慢 / 中 / 快）——
    card.appendChild(el('div', { class: 'regen-label', text: '回收强度' }));
    var lvlSeg = el('div', { class: 'seg regen-lvl' });
    var LEVELS = [
      { id: 'low', name: '慢', desc: '回收柔和' },
      { id: 'mid', name: '中', desc: '回收适中' },
      { id: 'high', name: '快', desc: '回收强劲' }
    ];
    LEVELS.forEach(function (l) {
      lvlSeg.appendChild(el('button', { class: l.id === state.regenLevel ? 'sel' : '', type: 'button', 'data-v': l.id,
        onclick: function () { state.regenLevel = l.id; applyRegenLevel(); renderRegenCard(card); } },
        el('span', { class: 'regen-lvl-name', text: l.name }),
        el('span', { class: 'regen-lvl-desc', text: l.desc })));
    });
    card.appendChild(lvlSeg);

    // —— 精细滑动调节（按模式调节对应电流）——
    if (state.regenMode === 'brakeOnly') {
      // 刹车才回收：调节电刹相电流
      var curEbrake = XP.byId['ebrake_' + state.gear];
      if (curEbrake) {
        card.appendChild(el('div', { class: 'regen-label', text: '刹车回收强度（' + state.gear + ' 档电刹相电流）' }));
        card.appendChild(el('div', { class: 'regen-slider-wrap' }, createRow(curEbrake)));
      }
    } else {
      // 原厂 / 优化版：调节松把回收相电流
      var curCoast = XP.byId['coast_' + state.gear];
      if (curCoast) {
        card.appendChild(el('div', { class: 'regen-label', text: '松把回收强度（' + state.gear + ' 档回收相电流）' }));
        card.appendChild(el('div', { class: 'regen-slider-wrap' }, createRow(curCoast)));
      }
    }

    // —— 优化版专属说明 ——
    if (state.regenMode === 'ramp') {
      card.appendChild(el('div', { class: 'regen-note',
        html: '<b>缓慢增加原理</b>：松把后从「起始力度」随时间<b>逐渐增大</b>到当前档回收上限，低速自动淡出、回把快速退出，既回收动能又不顿挫。' }));
    }

    // —— 高级参数（折叠）——
    var advWrap = el('div', { class: 'regen-adv' + (state.collapsed['regen_adv'] ? ' collapsed' : '') });
    var advBtn = el('button', { class: 'regen-adv-btn', type: 'button', 'aria-expanded': state.collapsed['regen_adv'] ? 'false' : 'true',
      onclick: function () {
        state.collapsed['regen_adv'] = !state.collapsed['regen_adv'];
        advWrap.classList.toggle('collapsed', !!state.collapsed['regen_adv']);
        advBtn.setAttribute('aria-expanded', state.collapsed['regen_adv'] ? 'false' : 'true');
        advBtn.querySelector('.chev').style.transform = state.collapsed['regen_adv'] ? 'rotate(180deg)' : '';
      } },
      el('span', { text: '高级回收参数' }), el('span', { class: 'chev', html: ICON.chev }));
    card.appendChild(advBtn);
    var advList = XP.params.filter(function (p) { return p.group === 'regen'; });
    advList.forEach(function (p) { advWrap.appendChild(createRow(p)); });
    card.appendChild(advWrap);
  }

  // 应用回收模式到参数
  function applyRegenMode() {
    var g = state.gear;
    if (state.regenMode === 'brakeOnly') {
      // 刹车才有回收：松把回收电流归 0，保留电刹
      ['E', 'D', 'S'].forEach(function (id) { setParam('coast_' + id, 0); });
    } else if (state.regenMode === 'stock') {
      // 原厂：一松把立即回收（延迟 0、起始 100%、不渐增）
      setParam('coastDelay', 0);
      setParam('coastStartPct', 100);
      setParam('coastRamp', 0);
      setParam('coastCurve', 0);
      applyRegenLevel();
    } else if (state.regenMode === 'ramp') {
      // 优化版：缓慢增加
      setParam('coastDelay', 0.2);
      setParam('coastStartPct', 8);
      setParam('coastRamp', 2.0);
      setParam('coastCurve', 1);
      applyRegenLevel();
    }
    pushLog('回收模式 → ' + ({ stock: '原厂回收', brakeOnly: '刹车才回收', ramp: '优化版·缓慢增加' })[state.regenMode]);
  }
  function applyRegenLevel() {
    var base = { low: 40, mid: 80, high: 130 }[state.regenLevel] || 80;
    if (state.regenMode === 'brakeOnly') {
      // 刹车才回收：调电刹相电流
      var ebase = { low: 50, mid: 90, high: 140 }[state.regenLevel] || 90;
      ['E', 'D', 'S'].forEach(function (id, i) {
        var mul = [0.5, 0.8, 1.15][i];
        setParam('ebrake_' + id, Math.round(ebase * mul / 5) * 5);
      });
    } else {
      ['E', 'D', 'S'].forEach(function (id, i) {
        var mul = [0.5, 0.8, 1.15][i];
        setParam('coast_' + id, Math.round(base * mul / 5) * 5);
      });
    }
    pushLog('回收强度 → ' + ({ low: '慢', mid: '中', high: '快' })[state.regenLevel]);
  }

  function renderSection(id) {
    var s = state.secEls[id];
    if (!s) { return; }
    var card = s.card;
    state.rowEls = state.rowEls || {};
    // 清掉该卡内旧的行引用
    $$('.row', card).forEach(function (r) {
      var pid = r.getAttribute('data-id');
      if (pid && state.rowEls[pid] && state.rowEls[pid].row === r) { delete state.rowEls[pid]; }
    });
    if (id === 'sample') { renderSampleCard(card); return; }
    if (id === 'live') { renderLiveCard(card); return; }
    if (id === 'model') { renderModelCard(card); return; }
    if (id === 'gear') { renderGearCard(card); return; }
    if (id === 'throttle') { renderThrottleCard(card); return; }
    if (id === 'battery') { renderBatteryCard(card); return; }
    if (id === 'regen') { renderRegenCard(card); return; }
    card.innerHTML = '';
    var list = XP.params.filter(function (p) { return p.group === id; });
    list.forEach(function (p) { card.appendChild(createRow(p)); });
  }

  function setPage(pg) {
    if (pg === state.page) { return; }
    state.page = pg;
    try { localStorage.setItem(LS_PAGE, pg); } catch (e) { }
    updateNav();
    renderAll();
  }
  function updateNav() {
    var map = { monitor: '#navMonitor', param: '#navParam', mine: '#navMine' };
    ['monitor', 'param', 'mine'].forEach(function (k) {
      var n = $(map[k]);
      if (!n) { return; }
      n.classList.toggle('sel', state.page === k);
    });
    // 底部「写入 Flash」只在参数页显示
    var fb = $('#btnFlash');
    if (fb) { fb.style.display = (state.page === 'param') ? '' : 'none'; }
  }

  function renderAll() {
    var content = $('#content');
    content.innerHTML = '';
    state.rowEls = {};
    state.secEls = {};

    if (state.page === 'mine') { renderMinePage(content); updateLiveTiles(); return; }
    if (state.page === 'monitor') { renderMonitorPage(content); updateLiveTiles(); return; }
    // 参数页：动能回收 / 电机电流两个大板块 + 其余参数分组
    renderParamPage(content);
    updateLiveTiles();
  }

  // ---------- 第 1 页：监控（车型 + 采样；连接在全局顶部条，实时数据在悬浮窗） ----------
  function renderMonitorPage(content) {
    // 顶部左右切换键：车型识别与电流推荐 | 电机采样
    var seg = el('div', { class: 'monitor-seg', role: 'tablist' });
    [
      { id: 'model', label: '车型识别与电流推荐' },
      { id: 'sample', label: '电机采样' }
    ].forEach(function (t) {
      seg.appendChild(el('button', {
        class: 'mseg' + (state.monitorTab === t.id ? ' sel' : ''), type: 'button', role: 'tab',
        'aria-selected': state.monitorTab === t.id ? 'true' : 'false',
        onclick: function () { if (state.monitorTab === t.id) { return; } state.monitorTab = t.id; renderAll(); }
      }, el('span', { text: t.label })));
    });
    content.appendChild(seg);

    // 只显示当前选中的子页（不可折叠，始终展开）
    var id = state.monitorTab;
    var sec = XP.SECTIONS.filter(function (s) { return s.id === id; })[0];
    if (!sec) { return; }
    var card = el('div', { class: 'card' });
    var head = el('div', { class: 'section-head static' },
      el('span', { class: 'sec-title', text: sec.title })
    );
    var section = el('section', { class: 'section', 'data-sec': id }, head, card);
    state.secEls[id] = { section: section, card: card, head: head };
    content.appendChild(section);
    renderSection(id);
  }

  // ---------- 第 2 页：参数（顶部 3 按钮：电机 / 动能回收 / 电池计量） ----------
  var PARAM_TABS = [
    { id: 'motor', label: '电机', sub: '电流 / 档位 / 油门 / 限速' },
    { id: 'regen', label: '动能回收', sub: '回收模式 / 强度' },
    { id: 'battery', label: '电池计量模块', sub: '容量 / SOC / 算法' }
  ];
  function renderParamPage(content) {
    // 顶部 3 个板块按钮
    var tabs = el('div', { class: 'ptabs', role: 'tablist' });
    PARAM_TABS.forEach(function (t) {
      tabs.appendChild(el('button', {
        class: 'ptab' + (state.paramTab === t.id ? ' sel' : ''), type: 'button', role: 'tab',
        'aria-selected': state.paramTab === t.id ? 'true' : 'false',
        onclick: function () { if (state.paramTab === t.id) { return; } state.paramTab = t.id; renderAll(); }
      },
        el('span', { class: 'ptab-name', text: t.label }),
        el('span', { class: 'ptab-sub', text: t.sub })
      ));
    });
    content.appendChild(tabs);

    // 当前板块的内容分组（全宽显示）
    var groups = {
      motor: ['gear', 'throttle', 'limit', 'fw'],
      regen: ['regen', 'brake'],
      battery: ['battery']
    }[state.paramTab];
    groups.forEach(function (id) {
      content.appendChild(buildSectionBlock(id));
    });
    groups.forEach(function (id) { renderSection(id); });
  }
  function buildSectionBlock(id) {
    var sec = XP.SECTIONS.filter(function (s) { return s.id === id; })[0];
    var card = el('div', { class: 'card' });
    var head = el('button', {
      class: 'section-head', type: 'button', 'aria-expanded': state.collapsed[id] ? 'false' : 'true',
      onclick: function () { toggleSection(id); }
    },
      el('span', { class: 'sec-title', text: sec.title }),
      el('span', { class: 'chev', html: ICON.chev })
    );
    var section = el('section', { class: 'section' + (state.collapsed[id] ? ' collapsed' : ''), 'data-sec': id }, head, card);
    state.secEls[id] = { section: section, card: card, head: head };
    return section;
  }

  // ---------- 第 3 页：我的（升级 + 作者） ----------
  // ---------- 检查更新（GitHub Releases） ----------
  function versionNewer(a, b) {
    var pa = String(a || '').split('.').map(function (x) { return parseInt(x, 10) || 0; });
    var pb = String(b || '').split('.').map(function (x) { return parseInt(x, 10) || 0; });
    for (var i = 0; i < Math.max(pa.length, pb.length); i++) {
      var x = pa[i] || 0, y = pb[i] || 0;
      if (x !== y) { return x > y; }
    }
    return false;
  }
  function checkUpdate(btn) {
    if (btn) { btn.disabled = true; btn.textContent = '检查中…'; }
    var done = function () { if (btn) { btn.disabled = false; btn.textContent = '检查更新'; } };
    var fail = function (msg) {
      done();
      toast(msg || '检查更新失败：无法连接更新源，请稍后再试');
    };
    fetch(UPDATE_URL, { cache: 'no-store' })
      .then(function (r) { if (!r.ok) { throw new Error('HTTP ' + r.status); } return r.json(); })
      .then(function (rel) {
        done();
        var tag = rel && (rel.tag_name || '');
        var latest = String(tag).replace(/^v/i, '');
        var body = rel && (rel.body || '');
        // 优先取 .apk 资产，其次取第一个下载资产
        var assets = rel && rel.assets && rel.assets.length ? rel.assets : [];
        var apk = null;
        for (var i = 0; i < assets.length; i++) {
          if (/\.apk$/i.test(assets[i].name)) { apk = assets[i]; break; }
        }
        if (!apk && assets.length) { apk = assets[0]; }
        if (!latest) { toast('未能获取最新版本信息'); return; }
        if (versionNewer(latest, APP_VERSION) && apk && apk.browser_download_url) {
          var st = $('#mineVerState');
          if (st) { st.textContent = '发现新版本 v' + latest; st.style.color = 'var(--warn)'; }
          showUpdateDialog(latest, apk.browser_download_url, body);
        } else {
          toast('已是最新版本 v' + APP_VERSION);
        }
      })
      .catch(function () { fail(); });
  }
  function showUpdateDialog(ver, url, note) {
    // 多线路：原下载地址 + gh-proxy 镜像
    var rows = '';
    GH_PROXIES.forEach(function (p) {
      var u = url;
      if (p.host) {
        // 把 https://github.com/ 前缀替换为加速镜像前缀
        u = p.host + url.replace(/^https:\/\/github\.com\//, '');
      }
      rows += '<a class="btn dl-line" href="' + u + '" target="_blank" rel="noopener" style="text-decoration:none">' +
        '<span class="dl-line-name">' + p.name + '</span>' +
        '</a>';
    });
    var noteText = note ? String(note).slice(0, 400) : '有新版本可用';
    showModal(
      '<h2>发现新版本 v' + ver + '</h2>' +
      '<p class="sub update-note">' + noteText.replace(/\n/g, '<br>') + '</p>' +
      '<div class="dl-lines">' + rows + '</div>' +
      '<div class="sheet-actions">' +
      '<button class="btn" data-act="close" type="button">稍后再说</button>' +
      '</div>',
      'dialog');
    $('button[data-act="close"]').addEventListener('click', closeModal);
  }

  function renderMinePage(content) {
    // 升级卡片
    var up = el('div', { class: 'card mine-card' },
      el('div', { class: 'mine-card-title', html: ICON.chev ? '' : '' }),
      el('div', { class: 'mine-head', text: '软件升级与更新' })
    );
    var ver = el('div', { class: 'mine-ver' },
      el('div', { class: 'mine-ver-name', text: '九号控调参' }),
      el('div', { class: 'mine-ver-num', text: '当前版本 v' + APP_VERSION }),
      el('div', { class: 'mine-ver-state', id: 'mineVerState', text: '点击下方按钮检查新版本' })
    );
    up.appendChild(ver);
    var btn = el('button', { class: 'btn primary', type: 'button', text: '检查更新', onclick: function () { checkUpdate(btn); } });
    up.appendChild(btn);
    content.appendChild(up);

    // 作者卡片
    var au = el('div', { class: 'card mine-card' },
      el('div', { class: 'mine-head', text: '作者' })
    );
    var auRow = el('div', { class: 'mine-author' },
      el('div', { class: 'mine-avatar', text: '99' }),
      el('div', { class: 'mine-author-info' },
        el('div', { class: 'mine-author-name', text: '99 ᝰ' }),
        el('div', { class: 'mine-author-sub', text: '抖音号：52982chaox' })
      )
    );
    au.appendChild(auRow);
    au.appendChild(el('a', {
      class: 'btn primary mine-link', href: 'https://www.douyin.com/user/52982chaox', target: '_blank', rel: 'noopener',
      text: '打开抖音主页'
    }));
    content.appendChild(au);

    // 免责说明
    content.appendChild(el('div', { class: 'card mine-card mine-note',
      text: '本工具仅供个人学习研究，与九号（Ninebot）官方无关。电自本身车速法定只有 25 km/h；只准在赛道、封闭道路自行实验；自行上路后的责任与本人无关。' }));
  }
  function toggleSection(id) {
    var s = state.secEls[id];
    if (!s) { return; }
    state.collapsed[id] = !state.collapsed[id];
    s.section.classList.toggle('collapsed', !!state.collapsed[id]);
    s.head.setAttribute('aria-expanded', state.collapsed[id] ? 'false' : 'true');
    try { localStorage.setItem(LS_COLLAPSE, JSON.stringify(state.collapsed)); } catch (e) { }
  }

  // ============================================================
  // 模态框
  // ============================================================
  var modalOpen = false;
  function showModal(html, kind) {
    var scrim = $('#scrim'), sheet = $('#sheet');
    sheet.className = kind === 'dialog' ? 'dialog' : 'sheet';
    sheet.innerHTML = kind === 'dialog' ? html : '<div class="sheet-grip"></div>' + html;
    scrim.classList.toggle('center', kind === 'dialog');
    scrim.classList.add('show');
    modalOpen = true;
    return sheet;
  }
  function closeModal() {
    $('#scrim').classList.remove('show', 'center');
    modalOpen = false;
  }
  function confirmDialog(title, desc, okText, cancelText) {
    return new Promise(function (resolve) {
      var sheet = showModal(
        '<h3>' + title + '</h3><p>' + desc + '</p>' +
        '<div class="sheet-actions"><button class="btn" data-act="cancel">' + (cancelText || '取消') + '</button>' +
        '<button class="btn primary" data-act="ok">' + (okText || '确定') + '</button></div>', 'dialog');
      function done(v) { closeModal(); resolve(v); }
      $('button[data-act="cancel"]', sheet).addEventListener('click', function () { done(false); });
      $('button[data-act="ok"]', sheet).addEventListener('click', function () { done(true); });
    });
  }

  // ---------- 设置 ----------
  function settingsHtml() {
    return '' +
      '<div class="set-group">' +
      '  <div class="set-label">外观主题</div>' +
      '  <div class="seg" id="segTheme">' +
      '    <button data-v="auto">跟随系统</button><button data-v="light">浅色</button><button data-v="dark">深色</button>' +
      '  </div>' +
      '</div>' +
      '<div class="set-group">' +
      '  <div class="set-label">手动配对密钥 <small>16 字节 HEX（32 位）</small></div>' +
      '  <div class="field"><input id="inpManual" type="text" placeholder="例如 00112233445566778899aabbccddeeff" autocomplete="off" spellcheck="false">' +
      '    <button id="btnManualSave" class="btn primary" type="button">保存</button></div>' +
      '  <p class="sub" style="margin:8px 0 0">留空 = 新配对：App 会发送 5C 设置密钥，再到车辆上按电源键/仪表确认。若已知密钥可直接填入跳过按键。</p>' +
      '</div>' +
      '<div class="set-group">' +
      '  <div class="set-label">本机缓存的配对密钥 <small>首次配对成功后自动保存</small></div>' +
      '  <div class="key-list" id="keyList"></div>' +
      '</div>' +
      '<div class="set-group">' +
      '  <div class="set-label">参数寄存器映射 <small>JSON，可覆盖 board / base / regs</small></div>' +
      '  <textarea id="inpRegmap" spellcheck="false" placeholder=\'{"board":32,"base":512,"regs":{"maxPhase_D":544}}\'></textarea>' +
      '  <div class="field" style="margin-top:8px">' +
      '    <button id="btnRegSave" class="btn primary" type="button" style="flex:1">保存并重读</button>' +
      '    <button id="btnRegReset" class="btn" type="button" style="flex:1">恢复默认</button>' +
      '  </div>' +
      '  <p class="sub" style="margin:8px 0 0">默认映射：板 0x20，参数从 0x0200 起按界面顺序编号（u16 小端，×10^小数位）。实车读写异常时在此校准。</p>' +
      '</div>' +
      '<div class="set-group">' +
      '  <div class="set-label">逆向探测 <small>连车后扫寄存器 / 静止↔动作对比</small></div>' +
      '  <div class="field" style="margin-top:4px;flex-wrap:wrap">' +
      '    <select id="inpScanBoard" style="flex:1;min-width:120px">' +
      '      <option value="1">板 0x01 · DIS 仪表</option>' +
      '      <option value="16">板 0x10 · BFG 电池计量</option>' +
      '      <option value="35">板 0x23 · TFT 屏幕</option>' +
      '      <option value="32">板 0x20 · ESC(旧猜)</option>' +
      '      <option value="4">板 0x04 · BLE 芯片</option>' +
      '    </select>' +
      '    <input id="inpScanStart" type="text" value="0" placeholder="起(hex)" style="width:62px">' +
      '    <input id="inpScanEnd" type="text" value="FF" placeholder="止(hex)" style="width:62px">' +
      '  </div>' +
      '  <div class="field" style="margin-top:6px;flex-wrap:wrap">' +
      '    <button id="btnScan" class="btn primary" type="button" style="flex:1">扫描</button>' +
      '    <button id="btnSnapA" class="btn" type="button" style="flex:1">① 静止快照</button>' +
      '    <button id="btnSnapB" class="btn" type="button" style="flex:1">② 动作对比</button>' +
      '  </div>' +
      '  <div class="scan-out" id="scanOut" style="margin-top:8px;font-size:11px;color:var(--text-2);line-height:1.5;max-height:170px;overflow:auto;font-family:monospace;white-space:pre-wrap"></div>' +
      '  <div class="field" style="margin-top:6px">' +
      '    <button id="btnScanDiag" class="btn" type="button" style="flex:1">③ 诊断命令</button>' +
      '    <button id="btnScanCopy" class="btn outline" type="button" style="flex:1">复制结果</button>' +
      '  </div>' +
      '  <p class="sub" style="margin:6px 0 0">① 先点「扫描」看 DIS 板哪些地址有应答；② 点「静止快照」记录静止数值；③ 把后轮离地（注意安全），点「动作对比」并拧转把，3 秒后自动读取并列出<b>数值发生变化的地址</b>——变化的就是车速 / 功率 / 电流 / 转速 / 温度等实时量候选。把结果复制发我分析。</p>' +
      '</div>' +
      '<div class="set-group">' +
      '  <div class="set-label">调试日志</div>' +
      '  <button id="btnOpenLog" class="btn outline" type="button" style="width:100%;height:40px">查看 BLE 收发日志（' + state.logs.length + ' 条）</button>' +
      '</div>' +
      '<div class="sheet-actions"><button class="btn primary" data-act="close" type="button">完成</button></div>';
  }
  function openSettings() {
    var sheet = showModal(settingsHtml());
    // 主题
    $$('#segTheme button', sheet).forEach(function (b) {
      if (b.getAttribute('data-v') === state.theme) { b.classList.add('sel'); }
      b.addEventListener('click', function () {
        state.theme = b.getAttribute('data-v');
        try { localStorage.setItem(LS_THEME, state.theme); } catch (e) { }
        applyTheme();
        $$('#segTheme button', sheet).forEach(function (x) { x.classList.toggle('sel', x === b); });
      });
    });
    // 手动密钥
    var inp = $('#inpManual', sheet);
    try { inp.value = localStorage.getItem(LS_MANUAL) || ''; } catch (e) { }
    $('#btnManualSave', sheet).addEventListener('click', function () {
      var h = inp.value.replace(/[^0-9a-fA-F]/g, '').slice(0, 32);
      if (h.length === 0) {
        try { localStorage.removeItem(LS_MANUAL); } catch (e) { }
        inp.value = '';
        toast('已清除手动密钥：下次连接将走 5C 新配对（需车辆按键确认）');
      } else if (h.length !== 32) {
        toast('密钥需要 16 字节 = 32 位十六进制字符（当前 ' + h.length + ' 位）');
        return;
      } else {
        try { localStorage.setItem(LS_MANUAL, h); } catch (e) { }
        inp.value = h;
        toast('已保存手动密钥：连接时将直接 5D 认证，跳过按键配对');
      }
    });
    // 缓存密钥
    function renderKeys() {
      var box = $('#keyList', sheet);
      box.innerHTML = '';
      var keys = cachedKeys();
      if (!keys.length) { box.appendChild(el('div', { class: 'sub', style: 'margin:0', text: '暂无缓存（尚未成功配对过车辆）' })); return; }
      keys.forEach(function (k) {
        var del = el('button', { type: 'button', text: '删除' });
        del.addEventListener('click', function () {
          try { localStorage.removeItem('xc.pwd.' + k.sn); } catch (e) { }
          pushLog('已删除本机缓存密钥：' + k.sn);
          renderKeys();
          toast('已删除 ' + k.sn + ' 的缓存密钥');
        });
        box.appendChild(el('div', { class: 'key-item' }, el('span', { text: k.sn + '  ' + k.key.slice(0, 12) + '…' }), del));
      });
    }
    renderKeys();
    // 寄存器映射
    var ta = $('#inpRegmap', sheet);
    try { ta.value = localStorage.getItem(LS_REGMAP) || ''; } catch (e) { }
    $('#btnRegSave', sheet).addEventListener('click', function () {
      var txt = ta.value.trim();
      if (!txt) {
        try { localStorage.removeItem(LS_REGMAP); } catch (e) { }
        XP.applyRegMap(null);
        pushLog('寄存器映射已恢复默认：board=0x' + XP.BOARD.toString(16) + ' base=0x' + XP.BASE.toString(16));
        renderAll();
        toast('已恢复默认寄存器映射');
        return;
      }
      try {
        var obj = JSON.parse(txt);
        if (!obj || typeof obj !== 'object') { throw new Error('必须是 JSON 对象'); }
        localStorage.setItem(LS_REGMAP, JSON.stringify(obj));
        XP.applyRegMap(obj);
        pushLog('寄存器映射已更新：board=0x' + XP.BOARD.toString(16) + ' base=0x' + XP.BASE.toString(16) + '，覆盖 ' +
          Object.keys(obj.regs || {}).length + ' 项');
        renderAll();
        toast('寄存器映射已保存并重排界面');
      } catch (e) {
        toast('JSON 解析失败：' + e.message);
      }
    });
    $('#btnRegReset', sheet).addEventListener('click', function () {
      ta.value = '';
      try { localStorage.removeItem(LS_REGMAP); } catch (e) { }
      XP.applyRegMap(null);
      renderAll();
      toast('已恢复默认寄存器映射（board 0x20，base 0x0200）');
    });
    $('#btnOpenLog', sheet).addEventListener('click', openLog);
    // 逆向探测：扫描 / 静止快照 / 动作对比 / 复制
    function probeArgs() {
      var board = parseInt($('#inpScanBoard', sheet).value, 10);
      var start = parseInt($('#inpScanStart', sheet).value, 16);
      var end = parseInt($('#inpScanEnd', sheet).value, 16);
      if (isNaN(board) || isNaN(start) || isNaN(end) || start < 0 || end < start || (end - start) > 512) {
        toast('参数不对：起始/结束填十六进制（如 0 ~ FF），范围不超过 512 个地址');
        return null;
      }
      return { board: board, start: start, end: end };
    }
    function probeReady() {
      if (state.mode !== 'ble' || !state.session || !state.session.paired) {
        toast('请先「连接车辆」完成蓝牙认证后再探测');
        return false;
      }
      return true;
    }
    $('#btnScan', sheet).addEventListener('click', async function () {
      if (!probeReady()) { return; }
      var args = probeArgs(); if (!args) { return; }
      await scanRegs(args.board, args.start, args.end, $('#scanOut', sheet));
    });
    $('#btnSnapA', sheet).addEventListener('click', async function () {
      if (!probeReady()) { return; }
      var args = probeArgs(); if (!args) { return; }
      var out = $('#scanOut', sheet);
      var base = await scanRegs(args.board, args.start, args.end, out);
      state.probeA = { board: args.board, start: args.start, end: args.end, base: base };
      var n = Object.keys(base).length;
      out.textContent += '\n\n【静止快照已保存】板 0x' + args.board.toString(16).toUpperCase() + ' 共 ' + n + ' 个有应答地址，数值记为 A。';
      out.scrollTop = out.scrollHeight;
      toast('静止快照已保存（' + n + ' 个地址），接下来点「动作对比」');
    });
    $('#btnSnapB', sheet).addEventListener('click', async function () {
      if (!probeReady()) { return; }
      var args = probeArgs(); if (!args) { return; }
      var A = state.probeA;
      if (!A || A.board !== args.board) { toast('请先点「① 静止快照」记录静止数值'); return; }
      await scanCompare(args, A, $('#scanOut', sheet));
    });
    $('#btnScanDiag', sheet).addEventListener('click', function () {
      if (!probeReady()) { return; }
      scanDiag($('#scanOut', sheet));
    });
    $('#btnScanCopy', sheet).addEventListener('click', function () {
      var out = $('#scanOut', sheet);
      if (!out || !out.textContent.trim()) { toast('还没有探测结果'); return; }
      copyText(out.textContent);
    });
    $('button[data-act="close"]', sheet).addEventListener('click', closeModal);
  }

  // 逆向探测：遍历寄存器，返回 { reg: value }（有应答的地址）
  function hexReg(reg) { return '0x' + ('000' + reg.toString(16).toUpperCase()).slice(-4); }
  function sleepMs(ms) { return new Promise(function (r) { setTimeout(r, ms); }); }
  async function scanRegs(board, start, end, outEl) {
    var found = {};
    var s = state.session;
    var t0 = Date.now();
    var head = '扫描中：板 0x' + board.toString(16).toUpperCase() + '，' + hexReg(start) + ' – ' + hexReg(end) + '（每地址 140ms 超时）';
    if (outEl) { outEl.textContent = head; }
    for (var reg = start; reg <= end; reg++) {
      if (state.session !== s || !s.paired) { break; }
      try {
        var r = await s.readReg(board, reg, 2, 140);
        if (r && typeof r.value === 'number') {
          found[reg] = r.value;
          if (outEl) {
            outEl.textContent += '\n' + hexReg(reg) + ' = ' + r.value + '  (0x' + r.value.toString(16).toUpperCase() + ')';
            outEl.scrollTop = outEl.scrollHeight;
          }
        }
      } catch (e) { /* 无应答，跳过 */ }
    }
    var total = Object.keys(found).length;
    var dt = ((Date.now() - t0) / 1000).toFixed(1);
    var summary = '扫描完成（板 0x' + board.toString(16).toUpperCase() + '）：' + total + ' 个地址有应答，用时 ' + dt + 's';
    if (outEl) { outEl.textContent += '\n' + summary; outEl.scrollTop = outEl.scrollHeight; }
    pushLog(summary);
    if (total) {
      pushLog('探测结果：' + Object.keys(found).map(function (k) { return hexReg(Number(k)) + '=' + found[k]; }).join('  '), 'ok');
    }
    return found;
  }

  // 动作对比：读取静止快照里所有有应答的地址，找出数值发生变化的（候选：车速/功率/电流/转速/温度）
  async function scanCompare(args, A, outEl) {
    var keys = Object.keys(A.base).map(Number).filter(function (k) { return k >= args.start && k <= args.end; });
    if (!keys.length) { toast('静止快照没有可读地址，请先重扫'); return; }
    var s = state.session;
    if (outEl) { outEl.textContent = '动作对比：3 秒后开始读取，请把转把拧住（后轮离地空转，注意安全）…'; }
    for (var c = 3; c > 0; c--) {
      await sleepMs(1000);
      if (outEl) { outEl.textContent = '动作对比：' + (c - 1) + ' 秒后开始读取，请保持拧转把…'; }
      if (state.session !== s || !s.paired) { return; }
    }
    if (outEl) { outEl.textContent = '动作对比：正在读取 ' + keys.length + ' 个地址（保持动作）…'; }
    var B = {};
    for (var i = 0; i < keys.length; i++) {
      if (state.session !== s || !s.paired) { break; }
      var reg = keys[i];
      try {
        // 每个地址连读两次，取第二次，避免读到缓存/抖动
        await s.readReg(args.board, reg, 2, 150);
        var r = await s.readReg(args.board, reg, 2, 150);
        B[reg] = r.value;
      } catch (e) { }
    }
    var changed = [], same = 0;
    for (var j = 0; j < keys.length; j++) {
      var k = keys[j];
      if (B[k] === undefined) { continue; }
      if (B[k] !== A.base[k]) { changed.push(k); } else { same++; }
    }
    var lines = [];
    lines.push('【动作对比结果】板 0x' + args.board.toString(16).toUpperCase() + '  对照 ' + keys.length + ' 个地址');
    lines.push('静止 A → 动作 B：');
    if (changed.length) {
      changed.sort(function (x, y) { return x - y; });
      changed.forEach(function (k) {
        lines.push('  ' + hexReg(k) + ': ' + A.base[k] + ' → ' + B[k] + '   (Δ ' + (B[k] - A.base[k] > 0 ? '+' : '') + (B[k] - A.base[k]) + ')');
      });
    } else {
      lines.push('  （没有地址发生变化：可能车没动 / 转把没拧 / 读数为缓存）');
    }
    lines.push('未变化：' + same + ' 个地址');
    var txt = lines.join('\n');
    if (outEl) { outEl.textContent = txt; outEl.scrollTop = 0; }
    pushLog('动作对比：' + changed.length + ' 个地址变化' + (changed.length ? ' → ' + changed.map(hexReg).join(', ') : ''));
    toast(changed.length ? ('有 ' + changed.length + ' 个地址发生变化，结果已显示') : '没有地址变化，请确认后轮在转 / 转把拧到底后重试');
  }

  // 0x70 明文诊断命令探测（只读，索引 0xF0–0xFF）
  async function scanDiag(outEl) {
    var s = state.session;
    var names = {
      0xf1: '灯条', 0xf2: '油门灯设置', 0xf3: '油门输入',
      0xf4: '功率快照', 0xf5: '功率峰值', 0xf7: '显示能力'
    };
    var lines = ['【0x70 诊断命令探测】明文帧 · 只读'];
    var got = 0;
    for (var i = 0xf0; i <= 0xff; i++) {
      if (state.session !== s || !s.paired) { break; }
      try {
        var r = await s.readDiag(i, 220);
        got++;
        lines.push('  0x' + i.toString(16).toUpperCase() + (names[i] ? ' ' + names[i] : '') + ': ' + XProto.bytesToHex(r.raw));
        if (outEl) { outEl.textContent = lines.join('\n'); outEl.scrollTop = outEl.scrollHeight; }
      } catch (e) { /* 无应答 */ }
    }
    lines.push('— 完成：' + got + ' / 16 个诊断索引有应答 —');
    if (outEl) { outEl.textContent = lines.join('\n'); outEl.scrollTop = outEl.scrollHeight; }
    pushLog('诊断命令探测：' + got + ' / 16 个索引有应答');
    toast('诊断命令探测完成：' + got + ' 个索引有应答');
  }

  function openLog() {
    var sheet = showModal(
      '<h2>调试日志</h2><p class="sub">BLE 握手、帧收发与参数读写记录（最多保留 400 条）</p>' +
      '<div class="logbar">' +
      '  <button class="btn" id="btnLogCopy" type="button" html="' + ICON.copy.replace(/"/g, '&quot;') + '<span>复制全部</span>"></button>' +
      '  <button class="btn" id="btnLogClear" type="button">清空</button>' +
      '  <button class="btn primary" id="btnLogClose" type="button" style="margin-left:auto">关闭</button>' +
      '</div>' +
      '<div id="logBox" class="logbox"></div>'
    );
    var box = $('#logBox', sheet);
    state.logs.forEach(function (l) { appendLogLine(box, l); });
    $('#btnLogCopy', sheet).addEventListener('click', function () {
      var txt = state.logs.map(function (l) { return l.t + ' ' + l.msg; }).join('\n');
      copyText(txt);
    });
    $('#btnLogClear', sheet).addEventListener('click', function () { state.logs = []; box.innerHTML = ''; toast('日志已清空'); });
    $('#btnLogClose', sheet).addEventListener('click', closeModal);
  }
  function copyText(txt) {
    var ok = function () { toast('已复制到剪贴板'); };
    if (navigator.clipboard && navigator.clipboard.writeText) {
      navigator.clipboard.writeText(txt).then(ok, function () { fallbackCopy(txt, ok); });
    } else { fallbackCopy(txt, ok); }
  }
  function fallbackCopy(txt, ok) {
    try {
      var ta = el('textarea', { style: 'position:fixed;left:-999px;top:0;opacity:0' });
      ta.value = txt; doc.body.appendChild(ta); ta.select();
      doc.execCommand('copy'); doc.body.removeChild(ta); ok();
    } catch (e) { toast('复制失败，请长按选择文本'); }
  }

  function openAbout() {
    var sheet = showModal(
      '<h2>关于本工具</h2>' +
      '<p class="sub">「九号控调参」用于通过蓝牙（Nordic UART：6e400001/2/3）连接控制器，读取实时数据并调节分档动力、电刹回收、油门响应、限速表显与弱磁参数。</p>' +
      '<div class="set-group">' +
      '  <div class="set-label">工作方式</div>' +
      '  <p class="sub" style="margin:0">· 网页版：Chrome / Edge 等支持 Web Bluetooth 的浏览器直接连接<br>' +
      '· APK / IPA：内置同一套页面，由原生蓝牙桥提供 Web Bluetooth 接口<br>' +
      '· 模拟演示：无需车辆，按当前参数实时推算转速 / 电流 / 电压，采样面板的演示数据也仅在此模式生成</p>' +
      '</div>' +
      '<div class="set-group">' +
      '  <div class="set-label">电机采样说明</div>' +
      '  <p class="sub" style="margin:0">ψf / Ls / 回路电阻 / 最高转速 / 霍尔扇区需要控制器执行辨识流程并回传结果，本版本未获得这些指令，因此实车采样不可用，也不会生成任何数字。</p>' +
      '</div>' +
      '<div class="set-group">' +
      '  <div class="set-label">协议要点</div>' +
      '  <p class="sub" style="margin:0">5B 预通信取 authParam 与 SN → 5C 设置随机密钥（车端按键确认）→ 5D AUTH 认证 → 5A A5 帧读写寄存器（0x01 读 / 0x02 写应答 / 0x04 读应答 / 0x05 写应答），全链路 Encryption2 加密与 MAC 校验。</p>' +
      '</div>' +
      '<div class="set-group">' +
      '  <div class="set-label">车型识别与推荐</div>' +
      '  <p class="sub" style="margin:0">连接车辆后根据 BLE 广播名 / SN 匹配内置车型库（M3 / M1 / M5 / Mz / Nz / N3 / N1 / Q / F / Fz / M385C MAX / M3100 / M395 等 67 款）；未匹配时可在「车型识别与电流 / 弱磁推荐」手动选择。原厂 / 解除限速后 / 均衡 / 激励四档预设会同时调整 E/D/S 档母线、相电流、电刹回收、限速、弱磁（基础 / 亏电补偿上限）、氮气与极对数；套用前会列出全部改动并要求确认。车型数值来自网络公开资料与推算，仅供参考；电自「解除限速后」档统一按「原厂控制器 + 原厂电机 + 换高倍率/高压锂电（非原厂 48V 电池）」测算。</p>' +
      '</div>' +
      '<div class="set-group">' +
      '  <div class="set-label">风险提示</div>' +
      '  <p class="sub" style="margin:0">打开本工具时须先阅读并同意启动声明。参数寄存器默认按界面顺序映射（0x0200 起），若你的控制器固件地址不同，请在「设置 → 参数寄存器映射」校准。写入 Flash 后需断电重启生效，因参数设置不当造成的后果由使用者自行承担。</p>' +
      '</div>' +
      '<div class="sheet-actions"><button class="btn primary" data-act="close" type="button">知道了</button></div>',
      'sheet');
    $('button[data-act="close"]', sheet).addEventListener('click', closeModal);
  }

  // ============================================================
  // BLE 连接 / 读取 / 写入
  // ============================================================
  function setChip(kind, text) {
    var chip = $('#connChip');
    if (!chip) { return; }
    chip.className = 'status ' + (kind || '');
    var t = $('#connText');
    if (t) { t.textContent = text; }
  }
  function updateConnUI() {
    var btnC = $('#btnConnect'), btnS = $('#btnSim');
    if (!btnC || !btnS) { return; }
    btnC.disabled = false; btnS.disabled = false;
    // 车型识别结果展示在连接条
    var cm = $('#connModel');
    if (cm) {
      var am = activeModel();
      if (state.mode === 'ble' && am && am.model) {
        cm.textContent = am.auto ? '已识别：' + am.model.name : am.model.name;
        cm.classList.add('show');
      } else if (state.mode === 'sim' && am && am.model) {
        cm.textContent = '演示车型：' + am.model.name;
        cm.classList.add('show');
      } else {
        cm.textContent = '';
        cm.classList.remove('show');
      }
    }
    if (state.busy === 'connect') {
      btnC.textContent = '连接中…';
      btnC.disabled = true;
    } else if (state.mode === 'ble') {
      setChip('ble', '已连接 · ' + (state.sn || state.deviceName || '车辆'));
      btnC.textContent = '断开';
      btnC.classList.remove('primary'); btnC.classList.add('outline');
      btnS.textContent = '模拟演示';
    } else if (state.mode === 'sim') {
      setChip('sim', '模拟演示中 · SN ' + state.sn);
      btnC.textContent = '连接车辆';
      btnC.classList.add('primary'); btnC.classList.remove('outline');
      btnS.textContent = '退出模拟';
      btnS.classList.add('outline');
    } else {
      setChip('', '未连接');
      btnC.textContent = '连接车辆';
      btnC.classList.add('primary'); btnC.classList.remove('outline');
      btnS.textContent = '模拟演示';
      btnS.classList.remove('outline');
    }
    updateLiveFloat();
  }

  // ---------- 右下角悬浮实时数据小窗口 ----------
  function renderLiveFloat() {
    var grid = $('#liveFloatGrid');
    if (!grid) { return; }
    grid.innerHTML = '';
    state.liveTileEls = state.liveTileEls || {};
    var items = LIVE_TILES.filter(function (t) { return t.key !== 'gear'; }); // 8 项基础数据
    items.forEach(function (t) {
      var v = el('span', { class: 'num', id: 'lv_' + t.key, text: '--' });
      var tile = el('div', { class: 'tile live-tile' },
        el('div', { class: 'k', text: t.k }),
        el('div', { class: 'v' }, v, t.u ? el('small', { text: t.u }) : null)
      );
      state.liveTileEls[t.key] = { val: v, tile: tile };
      grid.appendChild(tile);
    });
  }
  function updateLiveFloat() {
    var f = $('#liveFloat');
    if (!f) { return; }
    var on = (state.mode === 'ble' || state.mode === 'sim');
    f.classList.toggle('hidden', !on);
    if (on && $('#liveFloatGrid') && $('#liveFloatGrid').children.length === 0) { renderLiveFloat(); }
  }

  function stopLivePoll() {
    if (state.liveTimer) { clearInterval(state.liveTimer); state.liveTimer = null; }
    state.liveBusy = false; state.liveFails = 0;
  }

  async function connectBle() {
    if (state.busy === 'connect') { return; }
    if (state.mode === 'ble') { disconnectBle(false); return; }
    if (state.mode === 'sim') { stopSim(); }
    if (typeof navigator === 'undefined' || !navigator.bluetooth) {
      toast('当前环境不支持 Web Bluetooth：请用 Chrome / Edge 打开网页版，或安装 APK / IPA；也可以点「模拟演示」体验全部功能', 4200);
      return;
    }
    state.busy = 'connect';
    updateConnUI();
    setChip('busy', '正在连接…');
    var s = new XProto.Session(function (m) {
      pushLog(m);
      if (m.indexOf('请在车辆上按键确认') >= 0) { setChip('busy', '等待车辆按键确认…'); }
      else if (m.indexOf('AUTH 试探') === 0) { setChip('busy', '配对握手（试探）…'); }
      else if (m.indexOf('已发送 5C') >= 0) { setChip('busy', '等待车端确认配对…'); }
      else if (m.indexOf('车端已确认') >= 0) { setChip('busy', '车端已确认，正在认证…'); }
      else if (m.indexOf('AUTH 成功') >= 0) { setChip('busy', '认证成功，读取参数…'); }
    });
    s.pendingPassword = manualPwdBytes();
    s.onDisconnected = function () { onBleDisconnected(s); };
    state.session = s;
    try {
      var info = await s.connect();
      state.mode = 'ble';
      state.sn = info.sn || '';
      state.deviceName = s.name || '';
      state.live = null; state.liveFrom = ''; state.liveFails = 0;
      state.writtenFlag = false;
      state.busy = false;
      var det = detectModelForVehicle();
      renderSection('model');
      updateConnUI();
      updateLiveSource();
      updateLiveTiles();
      var msg = '已连接 ' + (info.sn ? '车辆 ' + info.sn : (s.name || 'BLE 设备')) + (info.newPair ? ' · 新配对成功' : ' · 密钥认证成功') +
        (det ? ' · 识别为 ' + det.model.name : ' · 车型未自动识别，请手动选择');
      pushLog(msg, 'ok');
      toast(det ? ('已连接 · 自动识别：' + det.model.name) : msg, 3400);
      startLivePoll();
      pullParams();
    } catch (e) {
      var msg2 = (e && e.message) ? e.message : String(e);
      pushLog('连接失败：' + msg2, 'err');
      if (e && e.code === 'AUTH_REJECTED' && s.sn) {
        try { localStorage.removeItem('xc.pwd.' + s.sn); } catch (e2) { }
        toast('认证被拒绝：已清除本机旧密钥，请重试连接重新配对（需车辆按键确认）', 4200);
      } else {
        toast('连接失败：' + msg2, 3800);
      }
      try { s.disconnect(); } catch (e3) { }
      if (state.session === s) { state.session = null; }
      state.busy = false;
      state.mode = 'idle'; state.sn = ''; state.live = null; state.liveFrom = ''; state.detected = null;
      updateConnUI(); updateLiveSource(); updateLiveTiles(); renderSection('model');
    }
  }
  function onBleDisconnected(s) {
    if (state.session !== s) { return; }
    stopLivePoll();
    state.session = null;
    if (state.mode === 'ble') {
      state.mode = 'idle'; state.sn = ''; state.live = null; state.liveFrom = ''; state.detected = null;
      updateConnUI(); updateLiveSource(); updateLiveTiles(); renderSection('model');
      toast('蓝牙连接已断开');
    }
  }
  function disconnectBle(silent) {
    stopLivePoll();
    var s = state.session;
    state.session = null;
    state.mode = 'idle'; state.sn = ''; state.live = null; state.liveFrom = '';
    state.busy = false; state.detected = null;
    if (s) { try { s.disconnect(); } catch (e) { } }
    updateConnUI(); updateLiveSource(); updateLiveTiles(); renderSection('model'); refreshSync();
    if (!silent) { pushLog('已断开连接'); toast('已断开连接'); }
  }

  // ---------- 读参数 ----------
  async function pullParams() {
    var s = state.session;
    if (!s || !s.paired) { return; }
    stopLivePoll();
    pushLog('开始读取参数区：board 0x' + XP.BOARD.toString(16) + '，寄存器 0x' +
      XP.params[0].reg.toString(16) + ' ~ 0x' + XP.params[XP.params.length - 1].reg.toString(16), '');
    var ok = 0, failStreak = 0, firstFail = null;
    for (var i = 0; i < XP.params.length; i++) {
      var p = XP.params[i];
      if (state.session !== s || !s.paired) { break; }
      try {
        var r = await s.readReg(XP.BOARD, p.reg, 2, 320);
        var v = XP.rawToVal(p, r.value);
        if (v >= p.min - p.step && v <= p.max + p.step) {
          state.values[p.id] = roundTo(clamp(v, p.min, p.max), p.dec);
          ok++; failStreak = 0;
          updateRow(p.id);
          if (p.group === 'gear') { updateGearChips(); }
        } else { failStreak++; }
      } catch (e) {
        failStreak++;
        if (!firstFail) { firstFail = '0x' + p.reg.toString(16) + '：' + e.message; }
      }
      if (failStreak >= 4) { break; }
    }
    if (ok > 0) {
      saveValues();
      state.synced = snapshot();
      state.writtenFlag = false;
      refreshSync();
      updateLiveTiles();
      pushLog('读取完成：' + ok + ' 项参数已同步自车辆' + (failStreak >= 4 ? '（其余寄存器无应答，已停止）' : ''), 'ok');
      toast('已从车辆读取 ' + ok + ' 项参数', 2600);
    } else {
      pushLog('参数区读取无应答' + (firstFail ? '（' + firstFail + '）' : '') + '：车端可能使用其它寄存器映射，界面保留本机数值', 'err');
      toast('车辆未返回参数区寄存器，已保留本机参数。可在「设置 → 参数寄存器映射」校准地址，或直接写入/使用模拟演示', 4600);
    }
    if (state.mode === 'ble' && state.session === s) { startLivePoll(); }
  }

  // ---------- 实时轮询 ----------
  function startLivePoll() {
    stopLivePoll();
    state.liveTimer = setInterval(pollLiveOnce, 1400);
    pollLiveOnce();
  }
  async function pollLiveOnce() {
    var s = state.session;
    if (state.mode !== 'ble' || !s || !s.paired || state.liveBusy || state.busy) { return; }
    state.liveBusy = true;
    var L = XP.LIVE, out = {}, got = 0;
    var keys = Object.keys(L.regs);
    for (var i = 0; i < keys.length; i++) {
      if (state.session !== s || !s.paired) { break; }
      var def = L.regs[keys[i]];
      if (!def.reg) { continue; } // 无公开地址的字段（电流/温度）跳过
      try {
        var r = await s.readReg(L.board, def.reg, 2, 260);
        var rawVal = r.value;
        if (def.signed && rawVal >= 0x8000) { rawVal = rawVal - 0x10000; } // 有符号（功率负值=回收）
        out[keys[i]] = rawVal * def.scale; got++;
      } catch (e) { }
    }
    state.liveBusy = false;
    if (state.session !== s) { return; }
    if (got > 0) {
      state.liveFails = 0;
      if (state.liveFrom !== 'ble') { state.liveFrom = 'ble'; updateLiveSource(); pushLog('实时寄存器读取成功（DIS 0x01）'); }
      var cur = state.live || {};
      for (var k in out) { cur[k] = out[k]; }
      if (out.speed !== undefined) { cur.rpm = Math.round(out.speed * 1000 / (60 * 1.35)); }
      state.live = cur;
    } else {
      state.liveFails++;
      if (state.liveFails >= 3) {
        if (state.liveFrom !== 'sim') { state.liveFrom = 'sim'; updateLiveSource(); pushLog('车端未返回实时寄存器，实时数据改为模拟推算', 'err'); }
        if (!state.sim) {
          state.sim = { t: 0, speed: 0, target: 0, throttle: 0, throttleTarget: 0, nextChange: 0, temp: 31.5, volt: 72.6, acc: 0 };
        }
        tickSimModel();
      }
    }
    updateLiveTiles();
  }

  // ---------- 写入 Flash ----------
  async function writeFlash() {
    if (state.busy) { return; }
    var ids = dirtyIds();
    if (state.mode === 'sim') {
      state.busy = 'write'; refreshSync();
      var ft = $('#flashText'); ft.textContent = '模拟写入中…';
      await new Promise(function (r) { setTimeout(r, 650); });
      state.synced = snapshot(); state.writtenFlag = true;
      state.busy = false; ft.textContent = '写入 Flash*'; refreshSync();
      pushLog('模拟写入：' + (ids.length || XP.params.length) + ' 项参数已写入（寄存器 0x' + XP.FLASH_REG.toString(16) + ' ← 0x' + XP.FLASH_MAGIC.toString(16) + '），未连接真实车辆', 'ok');
      toast('模拟模式：已模拟写入 ' + (ids.length || XP.params.length) + ' 项并提交 Flash（未操作真实车辆）', 3000);
      return;
    }
    if (state.mode !== 'ble' || !state.session || !state.session.paired) {
      toast('请先点「连接车辆」完成蓝牙认证；没有车辆可点「模拟演示」体验写入流程', 3200);
      return;
    }
    var list = ids.length ? XP.params.filter(function (p) { return ids.indexOf(p.id) >= 0; }) : XP.params.slice();
    var go = await confirmDialog('写入 Flash',
      '即将向控制器写入 ' + list.length + ' 项参数' + (ids.length ? '（变更项）' : '（全部参数）') +
      '，随后写 0x' + XP.FLASH_REG.toString(16).toUpperCase() + ' ← 0x' + XP.FLASH_MAGIC.toString(16).toUpperCase() + ' 保存到 Flash。\n\n' +
      '· 写入期间请保持车辆静止并靠近车辆\n· 写入完成后需断电重启控制器生效\n· 参数异常可能导致控制器工作异常，请逐项确认后再写入',
      '确认写入', '取消');
    if (!go) { return; }
    stopLivePoll();
    state.busy = 'write';
    var ft2 = $('#flashText'), fb = $('#btnFlash');
    fb.disabled = true;
    refreshSync();
    var ok = 0, fail = 0, streak = 0, failedIds = [];
    for (var i = 0; i < list.length; i++) {
      var p = list[i];
      if (!state.session || !state.session.paired) { break; }
      ft2.textContent = '写入中 ' + (i + 1) + '/' + list.length;
      var raw = XP.enc(p, state.values[p.id]) & 0xffff;
      try {
        var r = await state.session.writeReg(XP.BOARD, p.reg, raw, 2, 650);
        if (r.status === 0 || r.status === 1) { ok++; streak = 0; pushLog('写入 ' + p.id + ' @0x' + p.reg.toString(16) + ' ← ' + state.values[p.id] + '（raw 0x' + raw.toString(16) + '）'); }
        else { fail++; failedIds.push(p.id); streak++; }
      } catch (e) {
        fail++; failedIds.push(p.id); streak++;
        pushLog('写入 ' + p.id + ' @0x' + p.reg.toString(16) + ' 失败：' + e.message, 'err');
      }
      if (streak >= 4) { break; }
    }
    var saved = false;
    if (streak < 4 && ok > 0 && state.session && state.session.paired) {
      ft2.textContent = '提交 Flash…';
      try {
        var fr = await state.session.writeReg(XP.BOARD, XP.FLASH_REG, XP.FLASH_MAGIC, 2, 1200);
        saved = (fr.status === 0 || fr.status === 1);
      } catch (e3) {
        pushLog('Flash 提交失败：' + e3.message, 'err');
      }
    }
    ft2.textContent = '写入 Flash*';
    fb.disabled = false;
    state.busy = false;
    if (ok === 0) {
      toast('车端没有应答任何写入请求（寄存器可能不匹配），未修改参数', 4200);
      refreshSync();
    } else if (streak >= 4) {
      toast('写入中断：连续无应答（成功 ' + ok + ' 项，失败 ' + fail + ' 项）。请检查车辆连接与寄存器映射', 4200);
      var oldS = state.synced || {};
      state.synced = snapshot();
      failedIds.forEach(function (id) { state.synced[id] = oldS[id] !== undefined ? oldS[id] : null; });
      refreshSync();
    } else if (saved) {
      state.synced = snapshot();
      state.writtenFlag = true;
      refreshSync();
      pushLog('写入完成：' + ok + ' 项成功' + (fail ? '，' + fail + ' 项失败' : '') + '，Flash 已提交', 'ok');
      toast('写入完成：' + ok + ' 项成功' + (fail ? '，' + fail + ' 项失败' : '') + '，已提交 Flash；断电重启后生效', 3600);
    } else {
      pushLog('参数已写入 ' + ok + ' 项，但 Flash 提交未获应答', 'err');
      toast('参数已写入（' + ok + ' 项），但 Flash 提交未获应答：重启前请再点一次「写入 Flash*」', 4200);
    }
    if (state.mode === 'ble' && state.session && state.session.paired) { startLivePoll(); }
  }

  // ============================================================
  // 事件绑定 & 启动
  // ============================================================
  function onSyncClick() {
    var ids = dirtyIds();
    if (!ids.length) {
      if (state.writtenFlag) { toast('参数已写入 Flash，请断电重启控制器后生效'); }
      else { toast('当前参数与车辆/本机已同步，没有待写入的改动'); }
      return;
    }
    var names = ids.slice(0, 5).map(function (id) {
      var p = XP.byId[id];
      return p.title.replace(/（.*?）/g, '') + ' ' + valueText(p, state.values[id]);
    });
    toast('待写入 ' + ids.length + ' 项：' + names.join('；') + (ids.length > 5 ? ' 等' : '') + '。点右侧「写入 Flash*」提交', 3800);
  }

  function bind() {
    $('#btnTheme').addEventListener('click', cycleTheme);
    $('#btnBack').addEventListener('click', openAbout);
    $('#btnSettings').addEventListener('click', openSettings);
    $('#btnConnect').addEventListener('click', connectBle);
    $('#btnSim').addEventListener('click', function () {
      if (state.mode === 'sim') { stopSim(); toast('已退出模拟演示'); }
      else { startSim(); }
    });
    var lfh = $('#liveFloatHead');
    if (lfh) {
      lfh.addEventListener('click', function () {
        var f = $('#liveFloat');
        f.classList.toggle('collapsed');
        lfh.querySelector('.chev').style.transform = f.classList.contains('collapsed') ? 'rotate(180deg)' : '';
      });
    }
    $('#btnRefresh').addEventListener('click', function () {
      var b = $('#btnRefresh');
      b.style.transition = 'transform .5s'; b.style.transform = 'rotate(360deg)';
      setTimeout(function () { b.style.transition = ''; b.style.transform = ''; }, 520);
      if (state.mode === 'ble' && state.session && state.session.paired) {
        refreshSync();
        pullParams();
        toast('正在从车辆重新读取参数…');
      } else if (state.mode === 'sim') {
        toast('模拟演示中：参数改动实时生效，无需读取');
      } else {
        toast('尚未连接车辆：点「连接车辆」读取，或点「模拟演示」体验');
      }
    });
    $('#btnFlash').addEventListener('click', writeFlash);
    $('#navMonitor').addEventListener('click', function () { setPage('monitor'); });
    $('#navParam').addEventListener('click', function () { setPage('param'); });
    $('#navMine').addEventListener('click', function () { setPage('mine'); });
    $('#scrim').addEventListener('click', function (e) { if (e.target === $('#scrim')) { closeModal(); } });
    doc.addEventListener('keydown', function (e) { if (e.key === 'Escape' && modalOpen) { closeModal(); } });
  }

  function init() {
    try { state.theme = localStorage.getItem(LS_THEME) || 'auto'; } catch (e) { }
    if (['auto', 'light', 'dark'].indexOf(state.theme) < 0) { state.theme = 'auto'; }
    applyTheme();
    loadRegMap();
    loadValues();
    state.synced = snapshot();
    state.sample = null;
    state.sampleFrom = '';
    // 监控页与参数页板块一律默认展开（不要折叠）；仅「高级回收参数」可折叠
    XP.SECTIONS.forEach(function (s) {
      if (s.page === 'monitor' || s.page === 'param') { delete state.collapsed[s.id]; }
    });
    state.collapsed['regen_adv'] = true;
    bind();
    bindLegal();
    updateNav();
    renderAll();
    updateConnUI();
    updateLiveSource();
    refreshSync();
    pushLog('九号控调参已就绪：' + XP.params.length + ' 项可调参数，' + XP.SECTIONS.length + ' 个分组；' +
      (window.NB ? '原生蓝牙桥可用' : (navigator.bluetooth ? '浏览器 Web Bluetooth 可用' : '当前浏览器无 Web Bluetooth，可用「模拟演示」')));
    // 供原生壳（扫描提示等）写入页面日志
    window.__xcLog = function (m) { pushLog(m); };
    // 自检（开发期验证加密实现）
    try {
      var st = XProto.selfTest();
      var pass = st[0][1] === st[0][2] && st[1][1] === st[1][2];
      if (!pass) { pushLog('加密自检未通过！', 'err'); }
    } catch (e) { }
    // 打开时静默检查一次更新（仅在配置了 JSON 更新源时；未配置则等用户手动点「检查更新」）
    if (UPDATE_URL) { checkUpdate(); }
  }

  if (doc.readyState === 'loading') { doc.addEventListener('DOMContentLoaded', init); } else { init(); }
})();
