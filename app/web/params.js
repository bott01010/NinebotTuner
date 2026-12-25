/*
 * 原厂控蓝牙调参 · 参数表
 * ---------------------------------------------------------------
 * 所有可调项都在这里声明；UI、协议读写、寄存器映射共用同一份定义。
 *
 * reg: 寄存器字地址（16 位字，对应协议 cmd 0x01/0x02 的 arg）。
 *      默认映射从 0x0200 起顺序编号，可在「连接与设置 → 高级」里用
 *      JSON 覆盖（会被持久化到 localStorage）。
 * 数值编码：raw = round(value * 10^dec)，u16 小端写入。
 */
(function (global) {
  'use strict';

  var BASE = 0x0200;           // 可调参数区起始寄存器（顺序映射，可覆盖）
  var BOARD = 0x20;            // 参数所在控制器板地址（ESC）
  var FLASH_REG = 0x02f0;      // 写入 Flash 提交寄存器（写入 0x5A5A 触发保存）
  var FLASH_MAGIC = 0x5a5a;

  // 每档次的名称与展示摘要基准
  var GEARS = [
    { id: 'E', name: 'E 档', tier: '经济', eq0: 122, phase0: 230 },
    { id: 'D', name: 'D 档', tier: '日常', eq0: 180, phase0: 240 },
    { id: 'S', name: 'S 档', tier: '运动', eq0: 182, phase0: 300 }
  ];

  function P(id, group, gear, title, desc, unit, min, max, step, def, dec, extra) {
    var o = {
      id: id, group: group, gear: gear || null, title: title, desc: desc || '',
      unit: unit, min: min, max: max, step: step, def: def, dec: dec || 0
    };
    if (extra) { for (var k in extra) { if (extra.hasOwnProperty(k)) { o[k] = extra[k]; } } }
    return o;
  }

  // ---------------------------------------------------------------
  // 电机采样组（slider 只有两项，其余为显示值）
  // ---------------------------------------------------------------
  var params = [
    P('poles', 'sample', null, '电机极对数（启动前填写）',
      '九号/金三代轮毂=30，常见轮毂=24/28，中置电机=4~10', '对极', 4, 40, 1, 30, 0),
    P('rpmCap', 'sample', null, '最高转速测试安全封顶',
      '阶段 4 无弱磁空转最高速度上限（默认 75 km/h）', 'km/h', 50, 120, 1, 85, 0)
  ];

  // ---------------------------------------------------------------
  // 实车可写：母线限流（板 0x01 DIS / 0xA6）
  // 小陈（XiaoChen_2.0）电流滑块 40–120A 写的就是这里：帧 5AA5 02 3E 01 02 A6 值 00（u16 小端）。
  // p.real = { board, reg, len } 标定真实板号/寄存器/字节数，读写走 readRealParam/writeFlash，不参与旧的顺序映射。
  // ---------------------------------------------------------------
  params.push(
    P('disLimit', 'dis', null, '母线限流（DIS 0x01 / 0xA6）',
      '实车写入板 0x01（DIS）寄存器 0xA6（2 字节小端，单位 A）。点底部「写入 Flash*」写车并读回校验，写前自动备份原值；常用范围 40–120A，超 120A 车端可能无回包',
      'A', 20, 120, 1, 50, 0, { real: { board: 0x01, reg: 0xa6, len: 2 } })
  );

  // ---------------------------------------------------------------
  // 分档动力、电刹与回收（E/D/S）
  // ---------------------------------------------------------------
  var gearDefs = {
    E: { maxPhase: 230, busCont: 50, ebrake: 22, coast: 80, regenLimit: 20 },
    D: { maxPhase: 240, busCont: 60, ebrake: 100, coast: 0, regenLimit: 20 },
    S: { maxPhase: 300, busCont: 80, ebrake: 80, coast: 100, regenLimit: 60 }
  };
  GEARS.forEach(function (g) {
    var d = gearDefs[g.id];
    params.push(P('maxPhase_' + g.id, 'gear', g.id, '最大相电流', '', 'A', 40, 600, 5, d.maxPhase, 0));
    params.push(P('busCont_' + g.id, 'gear', g.id, '持续母线放流', '', 'A', 20, 200, 5, d.busCont, 0));
    params.push(P('ebrake_' + g.id, 'gear', g.id, '电子刹车相电流',
      '0 A = 该档纯机械刹车，不触发电刹', 'A', 0, 400, 5, d.ebrake, 0));
    params.push(P('coast_' + g.id, 'gear', g.id, '滑行/单转把回收相电流',
      '0 A = 松把纯自由滑行零拖拽', 'A', 0, 150, 5, d.coast, 0, { zeroText: '纯滑行' }));
    params.push(P('regenLimit_' + g.id, 'gear', g.id, '母线最大回充限流', '', 'A', 0, 150, 5, d.regenLimit, 0));
  });
  params.push(P('nitro', 'gear', null, '氮气峰值母线放流（全档共享）', '', 'A', 40, 250, 5, 85, 0));

  // ---------------------------------------------------------------
  // 制动与单转把精细调校
  // ---------------------------------------------------------------
  params.push(
    P('ebrakeRamp', 'brake', null, '电刹建压斜率', '控制瞬间制动力建立快慢（默认 420 A/s）', 'A/s', 80, 900, 10, 420, 0),
    P('releaseRamp', 'brake', null, '松刹防顿挫退流斜率', '越小松刹越丝滑无“咬”感（默认 95 A/s）', 'A/s', 20, 300, 5, 95, 0),
    P('singleFade', 'brake', null, '单转把低速淡出车速', '低于此车速柔和归零，防停车点头（默认 1.2 km/h）', 'km/h', 0.5, 5.0, 0.1, 1.2, 1),
    P('singleLinear', 'brake', null, '单转把前段线性度', '0% 极柔渐进 · 50% 线性柔和 · 100% 偏线性直给（默认 50%）', '%', 0, 100, 1, 50, 0),
    P('dumpVolt', 'brake', null, '满电电刹泄放触发电压', '高于此电压则启动定子铜耗制动（默认 83.4 V）', 'V', 75.0, 90.0, 0.1, 83.4, 1),
    P('ovp', 'brake', null, '回充母线过压封顶 OVP', '保护 BMS 不被反灌过压损坏（默认 86.2 V）', 'V', 80.0, 92.0, 0.1, 86.2, 1)
  );

  // ---------------------------------------------------------------
  // 起步、油门与防共振
  // ---------------------------------------------------------------
  params.push(
    P('launchSlope', 'throttle', null, '弹射起步防翘头斜率', '开启弹射模式后：防止扭矩过大瞬间翘头，按比例放开此斜率', 'A/s', 100, 800, 10, 420, 0),
    P('fullDischarge', 'throttle', null, '满电不丢电刹最大泄放 Id', 'Vbus>83.4V 时注入负 D 轴铜耗泄放电电流（85°C 开始热退出）', 'A', 0, 100, 5, 40, 0),
    P('throttleWeight', 'throttle', null, '油门线性度权重', '', '%', 0, 100, 1, 55, 0),
    P('standRes', 'throttle', null, '静止起步防共振斜率', '', 'A/s', 50, 500, 10, 220, 0),
    P('reverseSoft', 'throttle', null, '倒车软封顶车速', '', 'km/h', 1.0, 10.0, 0.1, 4.5, 1),
    P('hillHold', 'throttle', null, '陡坡驻车最大锁止电流', '', 'A', 20, 150, 5, 70, 0),
    P('throttleDeadzone', 'throttle', null, '油门初始死区', '仅识别初段，跳过起步抖动（默认 2.5%）', '%', 0, 10, 0.1, 2.5, 1),
    P('midResp', 'throttle', null, '中速油门响应斜率 (10–22 km/h)', '', 'A/s', 100, 900, 10, 480, 0),
    P('highResp', 'throttle', null, '高速油门响应斜率 (>22 km/h)', '', 'A/s', 100, 900, 10, 640, 0),
    P('satBand', 'throttle', null, '大电流端饱和带宽 (>75 A)', '电流越大越饱和的带宽，超过此值限制饱和恒流', '%', 30, 100, 1, 72, 0),
    P('dpwm', 'throttle', null, '5 段 DPWM 切入车速', '高速段切入 DPWM 省电的 5 段切换点', 'km/h', 10, 60, 1, 24, 0),
    P('reversePhase', 'throttle', null, '倒车最大扭矩相电流', '倒车时允许的最大相电流限制（默认 65 A）', 'A', 20, 150, 5, 65, 0)
  );

  // 油门风格预设（不是寄存器参数，仅保存选择并随参数一起下发）
  var throttlePresets = {
    title: '油门风格预设与 5 点自定义曲线（v2.7）',
    primary: ['运动丝滑', '线性均衡', '弹射暴躁'],
    secondary: ['自定义5点', '经典'],
    def: '线性均衡'
  };

  // ---------------------------------------------------------------
  // 限速与表显
  // ---------------------------------------------------------------
  params.push(
    P('limitE', 'limit', null, 'E 档限速', '', 'km/h', 25, 170, 1, 130, 0),
    P('limitD', 'limit', null, 'D 档限速', '', 'km/h', 25, 170, 1, 130, 0),
    P('limitS', 'limit', null, 'S 档限速', '', 'km/h', 25, 170, 1, 150, 0),
    P('speedRatio', 'limit', null, '仪表外发速度倍率', '', 'x', 0.800, 1.500, 0.001, 1.000, 3)
  );

  // ---------------------------------------------------------------
  // 弱磁
  // ---------------------------------------------------------------
  params.push(
    P('fwBase', 'fw', null, '高电量基础弱磁上限 Id', '', 'A', 0, 150, 5, 50, 0),
    P('fwLow', 'fw', null, '亏电补偿弱磁上限 Id', '', 'A', 0, 180, 5, 70, 0),
    P('fwVolt', 'fw', null, '低电补偿介入电压', '', 'V', 60.0, 80.0, 0.1, 74.0, 1),
    P('fwHyst', 'fw', null, '弱磁补偿退出斜率', '低电补偿撤出时的回落斜率', 'A/V', 1.0, 30.0, 0.5, 8.0, 1)
  );

  // ---------------------------------------------------------------
  // 松把动能回收（渐增，不顿挫）
  // ---------------------------------------------------------------
  params.push(
    P('coastDelay', 'regen', null, '松把回收延迟', '松开转把后先自由滑行多久再开始回收（0 = 立刻）', 's', 0, 2.0, 0.1, 0.2, 1),
    P('coastStartPct', 'regen', null, '起始回收力度', '刚开始回收时的力度，占该档「松把回收最大相电流」的百分比', '%', 0, 50, 1, 8, 0),
    P('coastRamp', 'regen', null, '回收渐增时长', '从起始力度平滑升到最大力度所需的时间；越长越丝滑', 's', 0, 5.0, 0.1, 2.0, 1),
    P('coastCurve', 'regen', null, '渐增曲线', '0 = 线性均匀；1 = 先慢后快（越松越强）；2 = 先快后慢', '型', 0, 2, 1, 1, 0),
    P('coastSoftEnd', 'regen', null, '低速淡出结束车速', '低于此车速回收力度线性淡出到 0，避免停车点头', 'km/h', 0, 20, 1, 6, 0),
    P('coastExitRate', 'regen', null, '回把退出回收斜率', '重新拧把时回收退出的快慢（越大越快恢复动力）', 'A/s', 40, 400, 10, 140, 0)
  );

  // ---------------------------------------------------------------
  // 顺序分配寄存器
  // ---------------------------------------------------------------
  params.forEach(function (p, i) { p.reg = BASE + i; p.index = i; });
  var byId = {};
  params.forEach(function (p) { byId[p.id] = p; });

  // 实时数据寄存器（来自 NinebotDash / ESP32-NBDASH 实车验证的 DIS 板映射）
  var LIVE = {
    board: 0x01,   // DIS 仪表板（不是 ESC 0x20）
    regs: {
      speed: { reg: 0x26, scale: 0.1 },      // 车速 km/h（DIS 0x26，le16 ×0.1）
      power: { reg: 0xbd, scale: 1, signed: true }, // 功率 W（DIS 0xBD，有符号，负=回收）
      volt: { reg: 0x33, scale: 0.01 },      // 电压 V（DIS 0x33，le16 ×0.01）
      soc:  { reg: 0xb5, scale: 1 },         // 电量 %（DIS 0xB5，字节0）
      gear: { reg: 0x09, scale: 1 },         // 档位（DIS 0x09，字节0）
      range: { reg: 0x25, scale: 0.1 },      // 剩余续航 km（DIS 0x25，le16 ×0.1）
      trip: { reg: 0xb9, scale: 0.1 },       // 单次里程 km（DIS 0xB9，le16 ×0.1）
      phaseI: { reg: null, scale: 1 },       // 相电流：暂无公开地址（读不到显示 --）
      busI: { reg: null, scale: 1 },         // 母线电流：暂无公开地址
      temp: { reg: null, scale: 1 }          // 温度：暂无公开地址
    }
  };

  // 已知可读的车辆寄存器（来自 NinebotDash 实车验证）
  var KNOWN = {
    board: 0x01,
    currentReg: 0xa6,
    // 仪表/电池信息（只读）
    soc: { board: 0x01, reg: 0xb5, scale: 1 },       // DIS 0xB5
    voltage: { board: 0x01, reg: 0x33, scale: 0.01 }, // DIS 0x33 ×0.01
    capacity: { board: 0x10, reg: 0x1c, scale: 1 }    // BFG 0x10/0x1C
  };

  // ---------------------------------------------------------------
  // 电池类型、计量模块（DIS 板 0x10）与 SOC 算法
  // ---------------------------------------------------------------
  var CHEM = [
    { id: 'lead', name: '铅酸电池', unit: 'block', nomCell: 12.0, fullCell: 13.6, emptyCell: 10.5, peukert: 1.25, tempK: 0.6,
      ocv: [[10.5, 0], [11.0, 10], [11.5, 25], [11.9, 40], [12.1, 55], [12.4, 70], [12.7, 85], [13.0, 95], [13.6, 100]] },
    { id: 'ncm', name: '三元锂', unit: 'cell', nomCell: 3.7, fullCell: 4.20, emptyCell: 3.00, peukert: 1.05, tempK: 0.4,
      ocv: [[3.00, 0], [3.30, 5], [3.55, 15], [3.70, 35], [3.80, 50], [3.90, 65], [4.00, 80], [4.10, 92], [4.20, 100]] },
    { id: 'lfp', name: '磷酸铁锂', unit: 'cell', nomCell: 3.2, fullCell: 3.65, emptyCell: 2.50, peukert: 1.02, tempK: 0.35,
      ocv: [[2.50, 0], [2.80, 5], [3.00, 12], [3.15, 25], [3.22, 40], [3.26, 55], [3.30, 75], [3.35, 90], [3.45, 98], [3.65, 100]] },
    { id: 'lto', name: '钛酸锂', unit: 'cell', nomCell: 2.3, fullCell: 2.65, emptyCell: 1.60, peukert: 1.03, tempK: 0.3,
      ocv: [[1.60, 0], [1.90, 10], [2.10, 25], [2.20, 40], [2.28, 55], [2.35, 75], [2.45, 90], [2.65, 100]] },
    { id: 'na', name: '钠离子', unit: 'cell', nomCell: 3.0, fullCell: 4.00, emptyCell: 2.00, peukert: 1.04, tempK: 0.35,
      ocv: [[2.00, 0], [2.50, 8], [2.80, 20], [3.00, 40], [3.20, 65], [3.40, 85], [3.70, 95], [4.00, 100]] }
  ];

  // 计量模块（BFG）寄存器与容量档编码（来自 NinebotDebug 实车验证）
  // profile 字节 = (容量档 index << 4) | 电压码；电压码 0=72V 1=60V 2=48V
  var BFG_CAPACITY_TABLE = [20000, 10500, 18000, 36000, 10500, 26000, 14000, 38000, 13000, 22000, 39000, 45000, 46000, 55000, 52000, 18000]; // mAh
  var BATT = {
    board: 0x10,            // BFG 计量模块板
    profileReg: 0x00,       // 容量档+电压档（单字节）
    socReg: 0x02,           // SOC %
    capacityReg: 0x1c,      // 容量（只读回读）
    voltageCode: { 72: 0, 60: 1, 48: 2 },
    voltPresets: [48, 60, 72]
  };

  function chemById(id) {
    for (var i = 0; i < CHEM.length; i++) { if (CHEM[i].id === id) { return CHEM[i]; } }
    return CHEM[0];
  }
  function packInfo(chemId, nomV) {
    var c = chemById(chemId);
    var series = Math.max(1, Math.round(Number(nomV) / c.nomCell));
    return {
      chem: c, series: series,
      fullV: Math.round(series * c.fullCell * 10) / 10,
      emptyV: Math.round(series * c.emptyCell * 10) / 10
    };
  }
  // 静置开路电压 → SOC（按电池类型的分段曲线线性插值）
  function ocvSoc(chemId, packV, nomV) {
    var c = chemById(chemId);
    var series = Math.max(1, Math.round(Number(nomV) / c.nomCell));
    var v = Number(packV) / series;
    var t = c.ocv;
    if (v <= t[0][0]) { return 0; }
    if (v >= t[t.length - 1][0]) { return 100; }
    for (var i = 1; i < t.length; i++) {
      if (v <= t[i][0]) {
        var a = t[i - 1], b = t[i];
        return Math.round((a[1] + (v - a[0]) / (b[0] - a[0]) * (b[1] - a[1])) * 10) / 10;
      }
    }
    return 100;
  }
  // 优化算法：开路电压 + 温度修正 + 回差平滑（比原厂纯电压 / 安时积分更稳）
  function estimateSoc(o) {
    o = o || {};
    var chem = o.chem || 'lead', nomV = Number(o.nomV || 72);
    var raw = ocvSoc(chem, o.packV || nomV, nomV);
    if (!o.optimized) { return Math.round(raw); }
    var c = chemById(chem);
    var tk = Number(o.tempK === undefined ? c.tempK * 100 : o.tempK);
    var temp = (o.tempC === undefined || o.tempC === null) ? 25 : Number(o.tempC);
    // 低温活性下降：估算可用容量折减（只影响显示，不改变静置满电值）
    var tAdj = Math.max(-6, Math.min(0, (temp - 25) * (tk / 100) * 0.35));
    var soc = raw + tAdj;
    if (o.lastSoc !== undefined && o.lastSoc !== null && o.lastSoc !== '') {
      var last = Number(o.lastSoc);
      // 静置回差：小幅变化视为采样噪声，避免仪表跳数
      if (Math.abs(soc - last) < 1.5) { soc = last * 0.6 + soc * 0.4; }
    }
    return Math.round(Math.max(0, Math.min(100, soc)));
  }

  // page: 该分组归属的顶层页（monitor=监控 / param=参数 / mine=我的）
  var SECTIONS = [
    { id: 'model', title: '车型识别与电流 / 弱磁推荐', page: 'monitor' },
    { id: 'dis', title: '限流 · DIS 0x01 / 0xA6（实车可写）', page: 'param' },
    { id: 'speed', title: '控制器限速 · 板 0x02（三层限速 / 车辆参数）', page: 'param' },
    { id: 'gear', title: '分档动力、电刹与回收（E/D/S）', page: 'param' },
    { id: 'regen', title: '松把动能回收（渐增）', page: 'param' },
    { id: 'brake', title: '制动与单转把精细调校', page: 'param' },
    { id: 'throttle', title: '起步、油门与防共振', page: 'param' },
    { id: 'limit', title: '限速与表显', page: 'param' },
    { id: 'fw', title: '弱磁', page: 'param' },
    { id: 'battery', title: '电池与计量模块（容量 / SOC 校准）', page: 'param' }
  ];

  var api = {
    BASE: BASE,
    BOARD: BOARD,
    FLASH_REG: FLASH_REG,
    FLASH_MAGIC: FLASH_MAGIC,
    // 应用用户覆盖的寄存器映射：map = { board?, base?, regs?: {id: reg} }
    applyRegMap: function (map) {
      map = map || {};
      api.BOARD = (typeof map.board === 'number') ? map.board : BOARD;
      var base = (typeof map.base === 'number') ? map.base : BASE;
      params.forEach(function (p, i) { if (!p.real) { p.reg = base + i; } });
      if (map.regs) {
        for (var id in map.regs) {
          if (byId[id] && !byId[id].real && typeof map.regs[id] === 'number') { byId[id].reg = map.regs[id] & 0xffff; }
        }
      }
    },
    GEARS: GEARS,
    params: params,
    byId: byId,
    LIVE: LIVE,
    KNOWN: KNOWN,
    CHEM: CHEM,
    BATT: BATT,
    chemById: chemById,
    packInfo: packInfo,
    ocvSoc: ocvSoc,
    estimateSoc: estimateSoc,
    // BFG 容量档编码（来自 NinebotDebug）
    bfgCapacityTable: BFG_CAPACITY_TABLE,
    encodeBfgProfile: function (index, voltageCode) { return ((index & 0x0f) << 4) | (voltageCode & 0x0f); },
    decodeBfgCapacity: function (profile) {
      var v = profile & 0xff, code = v & 0x0f, index = (v >> 4) & 0x0f;
      if (code > 2) { return -1; }
      if (index === 5 && code === 2) { return 24500; }
      return BFG_CAPACITY_TABLE[index] != null ? BFG_CAPACITY_TABLE[index] : -1;
    },
    SECTIONS: SECTIONS,
    throttlePresets: throttlePresets,
    defaults: function () {
      var v = {};
      params.forEach(function (p) { v[p.id] = p.def; });
      v.throttlePreset = throttlePresets.def;
      return v;
    },
    enc: function (p, value) { return Math.round(value * Math.pow(10, p.dec)); },
    rawToVal: function (p, raw) { return raw / Math.pow(10, p.dec); },
    decimals: function (n) { return n <= 0 ? 0 : n; },
    fmt: function (p, value) {
      var s = Number(value).toFixed(p.dec);
      if (p.unit === 'x') { return s + 'x'; }
      return s + ' ' + p.unit;
    }
  };

  global.XCParams = api;
})(typeof window !== 'undefined' ? window : this);
