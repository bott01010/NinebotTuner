// 本文件由 app/ios/gen_assets.js 从 app/web 自动生成，请勿手改。
// 运行：node app/ios/gen_assets.js

enum WebAssets {
    static let indexHtml: String = #"""
<!DOCTYPE html>
<html lang="zh-CN" data-theme="dark">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover, maximum-scale=1, user-scalable=no">
<meta name="theme-color" content="#0d0d0a">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
<meta name="format-detection" content="telephone=no">
<link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Crect width='64' height='64' rx='14' fill='%232f5d2b'/%3E%3Cpath d='M36 8 16 36h13l-3 20 22-30H34z' fill='%23b6e388'/%3E%3C/svg%3E">
<title>九号控调参</title>
<link rel="stylesheet" href="styles.css">
<style>
  /* 只保留能写车的项：车型页的参考推荐/套用预设不显示；旧动能回收等参考区块不显示 */
  .model-presets, .model-preset-label, .model-cur, #modelCur { display: none !important; }
</style>
</head>
<body>
<div id="app">
  <header class="topbar">
    <button id="btnBack" class="icon-btn" aria-label="返回/说明" title="说明">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M14.5 5.5 8 12l6.5 6.5"/></svg>
    </button>
    <h1>九号控调参</h1>
    <div class="top-actions">
      <button id="btnTheme" class="icon-btn" aria-label="切换主题" title="切换深浅主题">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="8.5"/><path d="M12 3.5a8.5 8.5 0 0 0 0 17z" fill="currentColor" stroke="none"/></svg>
      </button>
      <button id="btnSettings" class="icon-btn" aria-label="设置" title="设置（参数寄存器映射等）">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 8.5A3.5 3.5 0 1 0 12 15.5 3.5 3.5 0 0 0 12 8.5z"/><path d="M12 2.5v3M12 18.5v3M4.5 12h3M16.5 12h3M5.2 5.2l2.1 2.1M16.7 16.7l2.1 2.1M18.8 5.2l-2.1 2.1M7.3 16.7l-2.1 2.1"/></svg>
      </button>
      <button id="btnRefresh" class="icon-btn" aria-label="刷新/重新读取" title="从车辆重新读取">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 12a8 8 0 1 1-2.6-5.9"/><path d="M20 4.5V9h-4.5"/></svg>
      </button>
    </div>
  </header>

  <div id="globalConn" class="global-conn">
    <span id="connChip" class="status"><i class="dot"></i><span id="connText">未连接</span></span>
    <span id="connModel" class="conn-model"></span>
    <button id="btnConnect" class="btn primary">连接车辆</button>
  </div>

  <main id="content"></main>

  <div class="footnote">* 写入 Flash 后需断电重启控制器生效 · 参数写入有风险，请逐项确认后操作<br>车型电流 / 弱磁参考值来自网络公开资料，仅供参考，以实车为准<br>本工具为第三方调试工具，与九号（Ninebot）官方无关</div>
</div>

<footer class="bottombar">
  <div class="inner">
    <button id="navMonitor" class="nav-item sel" type="button" aria-label="监控">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 12h4l2.5-7 5 14L17 12h4"/></svg>
      <span>监控</span>
    </button>
    <button id="navParam" class="nav-item" type="button" aria-label="参数">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3v3"/><path d="M12 18v3"/><path d="M3 12h3"/><path d="M18 12h3"/><circle cx="12" cy="12" r="3"/></svg>
      <span>参数</span>
    </button>
    <button id="navMine" class="nav-item" type="button" aria-label="我的">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="8" r="4"/><path d="M4 21c0-4 3.6-6 8-6s8 2 8 6"/></svg>
      <span>我的</span>
    </button>
    <button id="btnFlash" class="btn-flash" title="写入 Flash">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="5" y="4" width="14" height="16" rx="2.5"/><path d="M9 4.5v3h6v-3"/><path d="M9 15.5l2 2 4-4.5"/></svg>
      <span id="flashText">写入 Flash*</span>
    </button>
  </div>
</footer>

<!-- 通用底部弹层 -->
<div id="scrim" class="scrim">
  <div id="sheet" class="sheet" role="dialog" aria-modal="true"></div>
</div>

<div id="toast" class="toast"></div>

<!-- 启动声明：未同意前不启用工具 -->
<div id="legal" class="legal" role="alertdialog" aria-modal="true" aria-labelledby="legalTitle">
  <div class="legal-card" id="legalCard">
    <div class="legal-icon">!</div>
    <h2 id="legalTitle">使用前请阅读 · 免责声明与责任划分</h2>
    <p class="legal-lead">本工具（网页版 / 安卓 APK / iOS IPA，以下统称「本工具」）在继续使用前，请你务必完整阅读以下条款：</p>
    <p class="legal-lead legal-final"><b>电自本身车速法定只有 25 km/h；本网页 / App 只供个人研究测试，只准在赛道、封闭道路自行实验；自行上路后的责任与本人无关。再次强调！</b></p>
    <ol class="legal-list">
      <li><b>仅限个人学习研究：</b>本工具仅供个人对自有车辆进行技术学习、研究与调试使用；严禁用于非法改装、营运、竞赛、解除限速上路行驶或其他违法用途。</li>
      <li><b>非官方、无授权：</b>本工具为第三方独立开发，与九号公司（Ninebot / Segway）及其关联公司无任何关系，未获其授权或认可；「九号」等商标归其权利人所有。</li>
      <li><b>数据仅供参考：</b>车型库中的母线 / 相电流、限速、弱磁等数值来自网络公开资料整理与合理推算，可能不准确、不完整，或与你的车辆年款、批次、固件不符；本工具不作任何准确性保证。</li>
      <li><b>改装风险自担：</b>调整电流、弱磁、限速、电刹回收等参数，可能造成控制器 / 电机 / 电池过流、过热、烧毁、起火、续航骤降、车辆失控或事故，并可能导致车辆失去原厂质保。由此产生的人身伤害、财产损失及其他一切直接或间接后果，均由使用者自行承担。</li>
      <li><b>操作要求：</b>请勿超过车型库标注的原厂上限盲目调高；每次只改一项、小步调整并实测；写入时车辆必须静止，写入后断电重启验证；新国标电动自行车不得解除 25 km/h 限速上路。</li>
      <li><b>合规与资格：</b>请遵守当地法律法规；驾驶电动摩托车需持有相应驾驶证；未成年人及无驾驶资格者请勿使用。</li>
      <li><b>不提供担保：</b>本工具按「现状」提供，不保证可用性、连续性或无错误；因使用或无法使用本工具造成的任何损失，开发者不承担责任。</li>
    </ol>
    <p class="legal-lead legal-final"><b>电自本身车速法定只有 25 km/h；本网页 / App 只供个人研究测试，只准在赛道、封闭道路自行实验；自行上路后的责任与本人无关。再次强调！</b></p>
    <p class="legal-lead">点击「我已知晓并自行承担风险」即表示你已阅读、理解并同意上述全部内容；若不同意，请点击「不同意并退出」。</p>
    <div class="legal-actions">
      <button id="legalAgree" class="btn primary legal-agree" type="button">我已知晓并自行承担风险，继续使用</button>
      <button id="legalDeny" class="btn outline" type="button">不同意并退出</button>
    </div>
  </div>
</div>

<script src="params.js"></script>
<script src="models.js"></script>
<script src="protocol.js"></script>
<script src="ble_shim.js"></script>
<script src="app.js"></script>
</body>
</html>
"""#

    static let stylesCss: String = #"""
/* ================================================================
 * 原厂控蓝牙调参 · 样式（深/浅双主题）
 * ================================================================ */
html[data-theme="light"] {
  --bg: #f3f0e5;
  --bg-grad: radial-gradient(120% 60% at 50% 0%, #faf8ef 0%, #f1eee2 60%, #ece8db 100%);
  --card: #fffdf7;
  --card-2: #f7f4ea;
  --tile: #f1ede0;
  --tile-in: #faf8f1;
  --line: #e7e1d0;
  --line-soft: #efeadd;
  --text: #1d2a1a;
  --text-2: #6d7365;
  --text-3: #9a9e91;
  --title: #223b1f;
  --accent: #3c7a3a;
  --accent-soft: #e4f0d8;
  --accent-text: #2f6b2f;
  --track: #dedacd;
  --thumb: #ffffff;
  --thumb-ring: #cfd6c8;
  --pill-bg: #ece6d5;
  --pill-text: #1d2a1a;
  --chip-bg: #ebe5d4;
  --chip-text: #2a3324;
  --chip-sel-bg: #dfeccd;
  --chip-sel-border: #4c8540;
  --chip-sel-text: #1f3d1c;
  --btn-1: #b4e095;
  --btn-2: #8ac96a;
  --btn-text: #12300f;
  --btn-outline-border: #3d6f39;
  --btn-outline-text: #2f6b2f;
  --sync-bg: #e7e2d3;
  --sync-text: #5b6357;
  --bar-bg: rgba(244, 241, 230, 0.92);
  --topbar-bg: rgba(246, 243, 233, 0.94);
  --shadow: 0 1px 2px rgba(40, 40, 20, .05), 0 8px 24px rgba(40, 40, 20, .06);
  --danger: #c2452d;
  --ok: #3c7a3a;
  --warn: #b97a12;
  --modal-bg: #fffdf8;
  --scrim: rgba(20, 20, 10, .38);
  --scrollbar: #d6d0be;
}
html[data-theme="dark"] {
  --bg: #0d0d0a;
  --bg-grad: radial-gradient(120% 55% at 50% 0%, #1a1a12 0%, #11110c 45%, #0b0b08 100%);
  --card: #17170f;
  --card-2: #1e1e16;
  --tile: #22221a;
  --tile-in: #1a1a13;
  --line: #26261d;
  --line-soft: #1f1f18;
  --text: #f1f1e6;
  --text-2: #9fa393;
  --text-3: #6f7366;
  --title: #f4f4ea;
  --accent: #9ad27a;
  --accent-soft: #263320;
  --accent-text: #a8d98a;
  --track: #35352c;
  --thumb: #ffffff;
  --thumb-ring: #6f6f62;
  --pill-bg: #3b3b31;
  --pill-text: #ffffff;
  --chip-bg: #2b2b22;
  --chip-text: #d9d9cb;
  --chip-sel-bg: #2e4124;
  --chip-sel-border: #6fa658;
  --chip-sel-text: #c9eab4;
  --btn-1: #bfe8a2;
  --btn-2: #8fcc70;
  --btn-text: #10260d;
  --btn-outline-border: #5f8f4f;
  --btn-outline-text: #a8d98a;
  --sync-bg: #2a2a22;
  --sync-text: #b9bcae;
  --bar-bg: rgba(14, 14, 10, 0.9);
  --topbar-bg: rgba(15, 15, 11, 0.92);
  --shadow: 0 1px 2px rgba(0, 0, 0, .4), 0 10px 28px rgba(0, 0, 0, .35);
  --danger: #f08a72;
  --ok: #9ad27a;
  --warn: #e8b45a;
  --modal-bg: #1b1b13;
  --scrim: rgba(0, 0, 0, .6);
  --scrollbar: #33332a;
}

* { box-sizing: border-box; -webkit-tap-highlight-color: transparent; }
html, body { margin: 0; padding: 0; }
html { overflow-x: hidden; }
body {
  background: var(--bg);
  background-image: var(--bg-grad);
  background-attachment: fixed;
  color: var(--text);
  font-family: -apple-system, BlinkMacSystemFont, "PingFang SC", "Noto Sans SC", "HarmonyOS Sans SC", "Microsoft YaHei", "Segoe UI", sans-serif;
  font-size: 13.5px;
  line-height: 1.4;
  -webkit-font-smoothing: antialiased;
  min-height: 100vh;
  overscroll-behavior-y: none;
  overflow-x: hidden;
}
button { font: inherit; color: inherit; background: none; border: 0; padding: 0; cursor: pointer; }
input, textarea, select { font: inherit; color: inherit; }
.hidden { display: none !important; }
.num { font-variant-numeric: tabular-nums; font-feature-settings: "tnum"; }

#app {
  max-width: 480px;
  margin: 0 auto;
  padding: 0 14px 92px;
  min-height: 100vh;
  position: relative;
  overflow-x: hidden;
}
/* iOS 刘海屏（viewport-fit=cover）下页面背景铺满，内容由各固定条自行避让安全区 */
body { padding-left: env(safe-area-inset-left, 0px); padding-right: env(safe-area-inset-right, 0px); }

/* ---------------- 全局连接条（顶部） ---------------- */
.global-conn {
  position: sticky; top: calc(48px + env(safe-area-inset-top, 0px)); z-index: 28;
  display: flex; align-items: center; gap: 6px; flex-wrap: wrap;
  padding: 6px 2px 8px;
  margin: 0 -14px;
  padding-left: 14px; padding-right: 14px;
  background: var(--bg);
  border-bottom: 1px solid var(--line-soft);
}
.global-conn .status { flex: 0 0 auto; }
.conn-model {
  font-size: 11px; color: var(--ok); font-weight: 600; min-width: 0;
  white-space: nowrap; overflow: hidden; text-overflow: ellipsis; max-width: 120px;
  display: none;
}
.conn-model.show { display: inline; }
.global-conn .btn { flex: none; height: 30px; padding: 0 12px; border-radius: 9px; font-size: 12px; font-weight: 700; }
.global-conn .btn.primary { flex: 0 0 auto; }

@media (min-width: 520px) {
  .global-conn { margin: 0; padding-left: 2px; padding-right: 2px; }
}

/* ---------------- 顶栏 ---------------- */
.topbar {
  position: sticky; top: 0; z-index: 30;
  display: flex; align-items: center; gap: 5px;
  height: calc(48px + env(safe-area-inset-top, 0px));
  padding: env(safe-area-inset-top, 0px) 10px 0;
  margin: 0 -14px;
  background: var(--topbar-bg);
  -webkit-backdrop-filter: blur(14px); backdrop-filter: blur(14px);
}
.topbar h1 {
  flex: 1; margin: 0; font-size: 17px; font-weight: 700; letter-spacing: .4px; color: var(--title);
  white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
}
.icon-btn {
  width: 34px; height: 34px; border-radius: 10px; display: grid; place-items: center;
  color: var(--title); flex: none;
}
.icon-btn:active { background: var(--card-2); }
.icon-btn svg { width: 22px; height: 22px; display: block; }
.top-actions { display: flex; align-items: center; gap: 2px; }

/* ---------------- 连接条 ---------------- */
.conn-strip {
  display: flex; align-items: center; gap: 8px; flex-wrap: wrap;
  padding: 8px 2px 6px;
}
.status {
  display: inline-flex; align-items: center; gap: 6px;
  font-size: 12.5px; font-weight: 600; padding: 5px 10px; border-radius: 999px;
  background: var(--chip-bg); color: var(--chip-text); min-height: 28px;
}
.status .dot { width: 8px; height: 8px; border-radius: 50%; background: var(--text-3); flex: none; }
.status.ble { background: var(--chip-sel-bg); color: var(--chip-sel-text); border: 1px solid var(--chip-sel-border); padding: 4px 10px; }
.status.ble .dot { background: var(--accent); box-shadow: 0 0 0 3px rgba(120, 200, 100, .18); }
.status.sim { background: var(--accent-soft); color: var(--accent-text); }
.status.sim .dot { background: var(--warn); }
.status.busy .dot { background: var(--warn); animation: pulse 1s infinite; }
@keyframes pulse { 50% { opacity: .25; } }
.conn-btns { display: flex; gap: 6px; margin-left: auto; flex-wrap: wrap; }
.btn {
  display: inline-flex; align-items: center; justify-content: center; gap: 5px;
  height: 30px; padding: 0 11px; border-radius: 9px; font-size: 12.5px; font-weight: 600;
  background: var(--chip-bg); color: var(--chip-text); border: 1px solid transparent;
  transition: transform .08s, opacity .15s;
  white-space: nowrap;
}
.btn:active { transform: scale(.97); }
.btn[disabled] { opacity: .5; }
.btn.primary { background: linear-gradient(180deg, var(--btn-1), var(--btn-2)); color: var(--btn-text); }
.btn.outline { border-color: var(--btn-outline-border); color: var(--btn-outline-text); background: transparent; }
.btn.ghost { background: transparent; color: var(--text-2); }
.btn svg { width: 15px; height: 15px; flex: none; }

/* ---------------- 分组 ---------------- */
.section { margin-top: 8px; }
.section-head {
  display: flex; align-items: center; gap: 5px; width: 100%;
  padding: 2px 2px 5px; color: var(--title);
}
.section-head .sec-title { flex: 1; text-align: left; font-size: 13px; font-weight: 700; letter-spacing: .1px; }
.section-head .sec-sub { font-size: 10.5px; color: var(--text-2); font-weight: 500; }
.section-head .chev { width: 14px; height: 14px; color: var(--text-2); transition: transform .18s; flex: none; }
.section.collapsed .chev { transform: rotate(180deg); }
.section.collapsed .card { display: none; }

.card {
  background: var(--card);
  border: 1px solid var(--line);
  border-radius: 12px;
  padding: 8px 10px;
  box-shadow: var(--shadow);
  min-width: 0;
  overflow: hidden;
}

/* ---------------- 参数行 ---------------- */
.row { padding: 6px 0 7px; border-top: 1px solid var(--line-soft); }
.row:first-child { border-top: 0; padding-top: 1px; }
.row-head { display: flex; align-items: flex-start; gap: 7px; }
.row-head-main { flex: 1; min-width: 0; }
.row-title { flex: 1; font-size: 12.5px; font-weight: 700; color: var(--text); line-height: 1.25; padding-top: 0; }
.row-desc { font-size: 10.5px; color: var(--text-2); margin: 1px 0 0; line-height: 1.3; }
.pill {
  flex: none; min-width: 46px; text-align: center;
  padding: 2px 7px; border-radius: 7px;
  background: var(--pill-bg); color: var(--pill-text);
  font-size: 11.5px; font-weight: 700; white-space: nowrap;
  font-variant-numeric: tabular-nums;
}
.pill.changed { box-shadow: 0 0 0 2px var(--accent) inset; }
.row-ctrl { display: flex; align-items: center; gap: 4px; margin-top: 5px; padding: 0 1px; }
.step-btn {
  width: 23px; height: 23px; border-radius: 50%; display: grid; place-items: center;
  color: var(--text); flex: none;
  border: 1.5px solid var(--line);
  background: var(--card-2);
}
.step-btn:active { background: var(--chip-bg); transform: scale(.94); }
.step-btn svg { width: 12px; height: 12px; }
input[type="range"].slider {
  -webkit-appearance: none; appearance: none;
  flex: 1; min-width: 0; height: 20px; margin: 0 3px; background: transparent; cursor: pointer;
  --pct: 50%;
}
input[type="range"].slider::-webkit-slider-runnable-track {
  height: 4px; border-radius: 3px;
  background: linear-gradient(90deg, var(--accent) 0%, var(--accent) var(--pct), var(--track) var(--pct), var(--track) 100%);
}
input[type="range"].slider::-webkit-slider-thumb {
  -webkit-appearance: none; appearance: none;
  width: 14px; height: 14px; margin-top: -5px; border-radius: 50%;
  background: var(--thumb); border: 1.5px solid var(--thumb-ring);
  box-shadow: 0 2px 6px rgba(0, 0, 0, .28);
}
input[type="range"].slider::-moz-range-track {
  height: 5px; border-radius: 4px;
  background: linear-gradient(90deg, var(--accent) 0%, var(--accent) var(--pct), var(--track) var(--pct), var(--track) 100%);
}
input[type="range"].slider::-moz-range-thumb {
  width: 18px; height: 18px; border-radius: 50%; background: var(--thumb); border: 1.5px solid var(--thumb-ring);
}
.sub-head { font-size: 12px; font-weight: 700; color: var(--text-2); padding: 7px 0 2px; }

/* ---------------- 档位 chips ---------------- */
.gear-chips { display: grid; grid-template-columns: repeat(3, 1fr); gap: 5px; padding: 1px 0 4px; }
.gear-chip {
  text-align: left; padding: 4px 5px 4px; border-radius: 8px;
  background: var(--chip-bg); border: 1.5px solid transparent; color: var(--chip-text);
  line-height: 1.2; min-height: 38px;
}
.gear-chip b { display: block; font-size: 11px; margin-bottom: 1px; }
.gear-chip span { display: block; font-size: 8.5px; opacity: .82; white-space: nowrap; font-variant-numeric: tabular-nums; overflow: hidden; text-overflow: ellipsis; }
.gear-chip.sel { background: var(--chip-sel-bg); border-color: var(--chip-sel-border); color: var(--chip-sel-text); }
.gear-chip.sel b { color: var(--chip-sel-text); }

/* ---------------- 预设 chips ---------------- */
.preset-chips { display: flex; flex-direction: column; gap: 6px; padding: 3px 0 8px; }
.preset-row { display: flex; flex-wrap: wrap; gap: 6px; }
.preset-chip {
  display: inline-flex; align-items: center; gap: 4px;
  padding: 5px 10px; border-radius: 8px; font-size: 12px; font-weight: 600;
  background: var(--chip-bg); color: var(--chip-text); border: 1.5px solid transparent;
}
.preset-chip .tick { width: 11px; height: 11px; display: none; }
.preset-chip .tick svg { width: 11px; height: 11px; display: block; }
.preset-chip.sel { background: var(--chip-sel-bg); border-color: var(--chip-sel-border); color: var(--chip-sel-text); }
.preset-chip.sel .tick { display: block; }
.preset-label { font-size: 13.5px; font-weight: 700; padding: 3px 0 5px; }

/* ---------------- 电机采样卡 ---------------- */
.sample-banner { display: flex; align-items: center; gap: 8px; padding: 2px 0 8px; }
.sample-banner .badge-ok {
  width: 22px; height: 22px; border-radius: 50%; flex: none;
  display: grid; place-items: center;
  background: var(--accent); color: var(--btn-text);
}
.sample-banner .badge-ok svg { width: 13px; height: 13px; }
.sample-banner .badge-ok.badge-idle { background: var(--track); color: var(--text-2); }
.sample-banner .badge-ok.badge-demo { background: var(--warn); color: #fff; }
.sample-banner .pct.idle { color: var(--text-2); }
.sample-note.dim { color: var(--text-2); }
.hall-head .r.idle { color: var(--text-2); }
.num.mut { color: var(--text-2); font-weight: 600; }
.sample-banner .st { flex: 1; font-size: 13px; font-weight: 700; color: var(--text); letter-spacing: -.1px; }
.sample-banner .pct { font-size: 13px; font-weight: 700; color: var(--accent-text); font-variant-numeric: tabular-nums; }
.progress { height: 4px; border-radius: 4px; background: var(--track); overflow: hidden; margin: 2px 0 9px; }
.progress > i { display: block; height: 100%; width: 0%; background: var(--accent); border-radius: 4px; transition: width .25s; }
.tiles { display: grid; gap: 6px; }
.tiles.c3 { grid-template-columns: repeat(3, 1fr); }
.tiles.c2 { grid-template-columns: repeat(2, 1fr); }
.tile {
  background: var(--tile); border-radius: 8px; padding: 5px 7px 5px; min-width: 0;
  border: 1px solid transparent;
}
.tile .k { font-size: 9.5px; color: var(--text-2); line-height: 1.15; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.tile .v { font-size: 12.5px; font-weight: 700; color: var(--text); margin-top: 1px; white-space: nowrap; font-variant-numeric: tabular-nums; }
.tile .v small { font-size: 9px; font-weight: 600; color: var(--text-2); margin-left: 2px; }
.tile.good { border-color: var(--chip-sel-border); background: var(--chip-sel-bg); }
.tile.good .v { color: var(--chip-sel-text); }
.tile.live-tile .v { font-size: 14px; letter-spacing: .1px; }
.tile.warn .v { color: var(--warn); }
.tile.regen .v { color: var(--accent-text); }
.sample-note { font-size: 12px; color: var(--text); margin: 8px 0 8px; line-height: 1.5; }
.hall-head { display: flex; align-items: center; margin: 10px 0 5px; }
.hall-head .l { font-size: 13.5px; font-weight: 700; }
.hall-head .r { margin-left: auto; font-size: 11.5px; color: var(--accent-text); font-weight: 600; font-variant-numeric: tabular-nums; }
.hall-head .r.bad { color: var(--danger); }
.hall-grid { display: grid; grid-template-columns: repeat(6, 1fr); gap: 5px; margin-bottom: 9px; }
.hall-cell {
  background: var(--tile); border-radius: 8px; padding: 5px 2px 5px; text-align: center; line-height: 1.2;
}
.hall-cell .k { font-size: 11px; color: var(--text-2); font-weight: 600; }
.hall-cell .v { font-size: 10px; font-weight: 700; color: var(--text); margin-top: 2px; font-variant-numeric: tabular-nums; white-space: nowrap; }
.sample-actions { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; margin-top: 3px; }
.sample-actions .btn { height: 38px; border-radius: 11px; font-size: 13.5px; gap: 6px; }
.sample-actions .btn svg { width: 16px; height: 16px; }
.btn-auto { background: linear-gradient(180deg, var(--btn-1), var(--btn-2)); color: var(--btn-text); }
.btn-apply { border: 1.5px solid var(--btn-outline-border); color: var(--btn-outline-text); background: transparent; }
.btn-manual {
  display: inline-flex; align-items: center; gap: 6px; margin: 9px 4px 2px;
  color: var(--chip-sel-border); font-size: 13px; font-weight: 700; padding: 4px 0;
}
html[data-theme="dark"] .btn-manual { color: var(--accent-text); }
.btn-manual svg { width: 15px; height: 15px; }

.live-head { display: flex; align-items: center; gap: 8px; padding: 2px 0 10px; }
.live-src { font-size: 12px; color: var(--text-2); }
.live-src b { color: var(--accent-text); }
.live-bar { height: 6px; border-radius: 4px; background: var(--track); overflow: hidden; margin-top: 10px; }
.live-bar > i { display: block; height: 100%; width: 0%; background: linear-gradient(90deg, var(--accent), var(--btn-1)); border-radius: 4px; transition: width .3s; }

/* ---------------- 底部固定条 ---------------- */
.bottombar {
  position: fixed; left: 0; right: 0; bottom: 0; z-index: 40;
  display: flex; align-items: center; gap: 10px;
  padding: 7px 12px calc(8px + env(safe-area-inset-bottom, 0px));
  background: var(--bar-bg);
  border-top: 1px solid var(--line);
}
.bottombar .inner { width: 100%; max-width: 452px; margin: 0 auto; display: flex; align-items: center; gap: 5px; }
.nav-item {
  flex: 1; height: 44px; border-radius: 11px;
  display: inline-flex; flex-direction: column; align-items: center; justify-content: center; gap: 1px;
  color: var(--text-2); font-size: 10.5px; font-weight: 600;
  transition: color .15s, background .15s;
}
.nav-item svg { width: 18px; height: 18px; }
.nav-item.sel { color: var(--btn-2); background: var(--chip-bg); font-weight: 700; }
.nav-item:active { opacity: .7; }
.btn-flash {
  flex: 1.3; height: 44px; border-radius: 11px;
  background: linear-gradient(180deg, var(--btn-1), var(--btn-2));
  color: var(--btn-text); font-size: 13px; font-weight: 800; letter-spacing: .1px;
  display: inline-flex; align-items: center; justify-content: center; gap: 5px;
  box-shadow: 0 4px 14px rgba(110, 190, 90, .28);
  white-space: nowrap; overflow: hidden;
}
.btn-flash svg { width: 17px; height: 17px; }
.btn-flash:disabled { filter: grayscale(.6); opacity: .7; }
.btn-flash.busy { animation: pulse 1s infinite; }

/* ---------------- 弹层 / 设置 ---------------- */
.scrim {
  position: fixed; inset: 0; z-index: 60; background: var(--scrim);
  display: flex; align-items: flex-end; justify-content: center;
  opacity: 0; pointer-events: none; transition: opacity .2s;
}
.scrim.show { opacity: 1; pointer-events: auto; }
.sheet {
  width: 100%; max-width: 480px; max-height: 86vh; overflow: auto;
  background: var(--modal-bg); border-radius: 22px 22px 0 0;
  padding: 14px 16px calc(20px + env(safe-area-inset-bottom, 0px));
  transform: translateY(24px); transition: transform .22s;
  border: 1px solid var(--line); border-bottom: 0;
}
.scrim.show .sheet { transform: none; }
.sheet-grip { width: 38px; height: 4px; border-radius: 4px; background: var(--track); margin: 0 auto 10px; }
.sheet h2 { margin: 0 0 4px; font-size: 18px; color: var(--title); }
.sheet .sub { font-size: 13px; color: var(--text-2); margin: 0 0 12px; line-height: 1.5; }
.set-group { padding: 12px 0; border-top: 1px solid var(--line); }
.set-group:first-of-type { border-top: 0; }
.set-label { font-size: 14px; font-weight: 700; margin-bottom: 8px; display: flex; align-items: center; gap: 8px; }
.set-label small { font-weight: 500; color: var(--text-2); font-size: 12px; }
.seg { display: flex; background: var(--chip-bg); border-radius: 10px; padding: 2px; gap: 2px; }
.seg button { flex: 1; height: 30px; border-radius: 8px; font-size: 12.5px; font-weight: 600; color: var(--text-2); }
.seg button.sel { background: var(--card); color: var(--title); box-shadow: var(--shadow); }
html[data-theme="dark"] .seg button.sel { background: var(--chip-sel-bg); color: var(--chip-sel-text); }
.field { display: flex; gap: 8px; }
.field input[type="text"], .field textarea, .sheet textarea, .field select {
  flex: 1; min-width: 0; width: 100%;
  background: var(--card-2); border: 1px solid var(--line); border-radius: 10px;
  padding: 9px 10px; font-size: 13px; color: var(--text);
  font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
  outline: none;
}
.field select { font-family: inherit; -webkit-appearance: none; appearance: none; }
.field input:focus, .sheet textarea:focus, .field select:focus { border-color: var(--chip-sel-border); }
.sheet textarea { resize: vertical; min-height: 86px; margin-top: 8px; }
.key-list { display: flex; flex-direction: column; gap: 6px; }
.key-item {
  display: flex; align-items: center; gap: 8px; padding: 8px 10px;
  background: var(--card-2); border-radius: 10px; font-size: 12.5px; font-family: ui-monospace, Menlo, Consolas, monospace;
}
.key-item span { flex: 1; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.key-item button { color: var(--danger); font-size: 12.5px; font-weight: 700; font-family: inherit; }
.sheet-actions { display: flex; gap: 10px; margin-top: 14px; }
.sheet-actions .btn { flex: 1; height: 46px; border-radius: 13px; font-size: 15px; }
.sheet-close { position: absolute; right: 14px; top: 14px; }

/* 通用对话框 */
.dialog { width: min(360px, calc(100vw - 36px)); background: var(--modal-bg); border-radius: 18px; padding: 18px 16px 14px; border: 1px solid var(--line); margin: auto; max-height: 86vh; overflow-y: auto; }
.scrim.center { z-index: 95; align-items: center; overflow-y: auto; padding: 18px 0; }
.dialog h3 { margin: 0 0 8px; font-size: 17px; color: var(--title); }
.dialog p { margin: 0 0 14px; font-size: 13.5px; color: var(--text-2); line-height: 1.6; white-space: pre-line; }
.dialog .sheet-actions .btn { height: 42px; }

/* 日志抽屉 */
.logbar { display: flex; align-items: center; gap: 8px; margin-top: 10px; }
.logbox {
  max-height: 46vh; overflow: auto; margin-top: 10px; padding: 10px;
  background: var(--card-2); border-radius: 12px; border: 1px solid var(--line);
  font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
  font-size: 11.5px; line-height: 1.55; color: var(--text-2); white-space: pre-wrap; word-break: break-all;
}
.logbox .l-err { color: var(--danger); }
.logbox .l-ok { color: var(--ok); }
.logbox .l-tx { color: var(--warn); }

/* toast */
.toast {
  position: fixed; left: 50%; bottom: 96px; z-index: 90;
  transform: translate(-50%, 12px); opacity: 0; pointer-events: none;
  max-width: min(440px, calc(100vw - 32px));
  padding: 10px 16px; border-radius: 14px;
  background: rgba(28, 28, 22, .94); color: #f3f3e8;
  font-size: 13.5px; font-weight: 600; line-height: 1.5; text-align: center;
  transition: opacity .2s, transform .2s;
  box-shadow: 0 10px 30px rgba(0, 0, 0, .35);
}
.toast.show { opacity: 1; transform: translate(-50%, 0); }

/* 空态/小字 */
.footnote { font-size: 12px; color: var(--text-3); text-align: center; padding: 18px 8px 4px; line-height: 1.6; }

/* ---------------- 启动声明（责任划分弹窗） ---------------- */
.legal {
  position: fixed; inset: 0; z-index: 120;
  display: flex; align-items: flex-start; justify-content: center;
  padding: calc(16px + env(safe-area-inset-top, 0px)) 14px calc(20px + env(safe-area-inset-bottom, 0px));
  overflow-y: auto;
  background: var(--bg); background-image: var(--bg-grad);
}
.legal.hide { display: none; }
.legal-card {
  width: 100%; max-width: 440px; margin: auto 0;
  background: var(--card); border: 1px solid var(--line); border-radius: 20px;
  padding: 18px 16px 16px; box-shadow: var(--shadow);
}
.legal-icon {
  width: 42px; height: 42px; border-radius: 50%;
  background: rgba(232, 180, 90, .16); color: var(--warn);
  display: grid; place-items: center; font-size: 24px; font-weight: 800;
  margin-bottom: 8px; border: 1.5px solid var(--warn);
}
.legal-card h2 { margin: 0 0 8px; font-size: 18px; color: var(--title); line-height: 1.35; }
.legal-lead { margin: 0 0 8px; font-size: 13px; color: var(--text-2); line-height: 1.55; }
.legal-list { margin: 0 0 10px; padding-left: 18px; font-size: 13.5px; color: var(--text); line-height: 1.62; }
.legal-list li { margin-bottom: 6px; }
.legal-list b { color: var(--title); }
.legal-final { margin: 10px 0 8px; padding: 9px 11px; border-radius: 10px; font-size: 13.5px; line-height: 1.6; color: var(--title); background: rgba(255, 170, 0, .12); border: 1px solid rgba(255, 170, 0, .45); }
.legal-actions {
  display: flex; flex-direction: column; gap: 8px; margin-top: 12px;
  position: sticky; bottom: -18px; z-index: 2;
  background: var(--card); padding: 10px 0 4px;
  box-shadow: 0 -10px 14px -8px rgba(0, 0, 0, .28);
}
.legal-actions .btn { height: 46px; border-radius: 13px; font-size: 15px; }
.legal-agree { font-weight: 700; }
.legal-card.denied { text-align: center; }
.legal-card.denied .legal-icon { margin: 0 auto 10px; background: rgba(240, 138, 114, .14); color: var(--danger); border-color: var(--danger); }

/* ---------------- 车型识别与推荐 ---------------- */
.model-head { display: flex; align-items: flex-start; gap: 8px; padding: 1px 0 6px; }
.model-badge {
  width: 28px; height: 28px; border-radius: 9px; flex: none;
  display: grid; place-items: center; font-size: 13px; font-weight: 800;
  background: var(--chip-bg); color: var(--text-2);
}
.model-badge.ok { background: var(--chip-sel-bg); color: var(--chip-sel-text); border: 1px solid var(--chip-sel-border); }
.model-badge.warn { background: rgba(232, 180, 90, .14); color: var(--warn); border: 1px solid var(--warn); }
.model-title { font-size: 15px; font-weight: 800; color: var(--title); line-height: 1.25; }
.model-sub { font-size: 11px; color: var(--text-2); margin-top: 1px; line-height: 1.4; }
.model-kv { display: flex; gap: 7px; font-size: 11.5px; line-height: 1.45; padding: 5px 0; border-top: 1px solid var(--line-soft); }
.model-kv .k { flex: none; width: 56px; color: var(--text-2); }
.model-kv .v { flex: 1; min-width: 0; color: var(--text); word-break: break-word; }
.model-source {
  font-size: 10.5px; color: var(--text-2); line-height: 1.5;
  margin: 6px 0 0; padding: 6px 8px; border-radius: 8px; background: var(--card-2);
}
.model-warn {
  margin: 8px 0 0; padding: 7px 9px; border-radius: 10px;
  background: rgba(232, 180, 90, .10); border: 1px solid var(--warn);
  color: var(--warn); font-size: 11.5px; line-height: 1.5; font-weight: 600;
}
.model-preset-label { display: flex; align-items: baseline; flex-wrap: wrap; gap: 4px 7px; margin: 11px 0 1px; }
.model-preset-label b { font-size: 13.5px; color: var(--title); }
.model-preset-label small { font-size: 10.5px; color: var(--text-2); }
.model-presets { display: flex; flex-direction: column; gap: 6px; margin-top: 6px; }
.mp {
  display: block; width: 100%; text-align: left; padding: 8px 10px;
  border-radius: 11px; background: var(--tile); border: 1.5px solid transparent; color: var(--text);
  transition: transform .08s;
}
.mp:active { transform: scale(.99); }
.mp.sel { background: var(--chip-sel-bg); border-color: var(--chip-sel-border); color: var(--chip-sel-text); }
.mp-top { display: flex; align-items: center; gap: 7px; }
.mp-name { font-size: 13.5px; font-weight: 800; flex: 1; }
.mp .mp-tick { width: 14px; height: 14px; display: none; }
.mp .mp-tick svg { width: 14px; height: 14px; display: block; }
.mp.sel .mp-tick { display: block; }
.mp-desc { font-size: 11px; color: var(--text-2); margin-top: 2px; line-height: 1.4; }
.mp.sel .mp-desc { color: var(--chip-sel-text); opacity: .88; }
.mp-nums { font-size: 11.5px; font-weight: 700; margin-top: 4px; font-variant-numeric: tabular-nums; }
.mp-nums.warn { color: var(--warn); }
.model-cur { font-size: 11px; color: var(--text-2); margin-top: 6px; line-height: 1.45; }
.model-picker { display: flex; align-items: center; gap: 7px; margin-top: 9px; }
.model-picker label { font-size: 11.5px; color: var(--text-2); flex: none; }
.model-select {
  flex: 1; min-width: 0; height: 38px; padding: 0 10px; border-radius: 10px;
  background: var(--card-2); color: var(--text); border: 1px solid var(--line);
  font-size: 13.5px; font-weight: 600;
}

@media (min-width: 520px) {
  .card { padding: 16px; }
}

/* ============================================================
   车型选择：电自 / 电摩 双按钮 Tab + 系列分组列表
   ============================================================ */
.model-picker { margin-top: 12px; display: flex; flex-direction: column; gap: 8px; }
.model-picker-label { font-size: 12.5px; color: var(--text-2); }
.model-tabs { display: flex; gap: 8px; }
.mtab {
  flex: 1; height: 46px; border-radius: 12px; padding: 0 10px;
  display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 1px;
  background: var(--chip-bg); color: var(--text-2); border: 1px solid transparent;
}
.mtab.sel { background: linear-gradient(180deg, var(--btn-1), var(--btn-2)); color: var(--btn-text); border-color: transparent; }
.mtab-name { font-size: 14.5px; font-weight: 700; }
.mtab-cnt { font-size: 11px; opacity: .78; }
.model-list { max-height: 340px; overflow-y: auto; border: 1px solid var(--line); border-radius: 12px; padding: 6px; background: var(--card-2); }
.model-group { font-size: 11.5px; font-weight: 700; color: var(--text-2); padding: 8px 8px 4px; letter-spacing: .02em; }
.mitem {
  width: 100%; text-align: left; display: flex; align-items: center; gap: 6px;
  padding: 5px 8px; border-radius: 8px; background: transparent; color: var(--text);
}
.mitem:hover { background: var(--chip-bg); }
.mitem.sel { background: var(--chip-sel-bg); color: var(--chip-sel-text); }
.mitem-main { flex: 1; min-width: 0; display: flex; flex-direction: column; gap: 0; }
.mitem-name { font-size: 12.5px; font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.mitem-sub { font-size: 10.5px; color: var(--text-2); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.mitem.sel .mitem-sub { color: var(--chip-sel-text); opacity: .8; }
.mitem-tick { flex: none; width: 14px; height: 14px; }
.mitem-tick svg { width: 14px; height: 14px; display: block; }

/* ============================================================
   电池与计量模块
   ============================================================ */
.batt-head { display: flex; align-items: center; gap: 12px; padding: 2px 0 9px; }
.batt-soc { display: flex; align-items: baseline; gap: 2px; }
.batt-soc-num { font-size: 32px; font-weight: 800; line-height: 1; font-variant-numeric: tabular-nums; }
.batt-soc-unit { font-size: 14px; font-weight: 700; color: var(--text-2); }
.batt-meta { flex: 1; min-width: 0; display: flex; flex-direction: column; gap: 1px; }
.batt-meta-line { font-size: 11.5px; font-weight: 600; }
.batt-meta-line.sub { font-size: 10.5px; font-weight: 500; color: var(--text-2); }
.batt-label { font-size: 11.5px; font-weight: 700; color: var(--text-2); margin: 9px 0 5px; }
.batt-seg { flex-wrap: wrap; }
.batt-seg button { flex: 1 1 30%; min-width: 0; white-space: normal; overflow: hidden; }
.batt-grid { display: flex; gap: 8px; min-width: 0; width: 100%; }
.batt-field {
  flex: 1; min-width: 0; max-width: 100%; display: flex; align-items: center; gap: 5px;
  background: var(--card-2); border: 1px solid var(--line); border-radius: 9px; padding: 7px 9px;
  overflow: hidden;
}
.batt-field-label { font-size: 11px; color: var(--text-2); flex: none; white-space: nowrap; }
.batt-field input {
  flex: 1; min-width: 0; width: 30px; max-width: 100%; background: transparent; border: none; outline: none;
  color: var(--text); font-size: 15px; font-weight: 700; text-align: right; font-variant-numeric: tabular-nums;
}
.batt-field-unit { font-size: 11px; color: var(--text-2); flex: none; white-space: nowrap; }
.batt-presets { display: flex; flex-wrap: wrap; gap: 6px; margin-top: 2px; }
.batt-presets .preset-chip { flex: none; }
.batt-algo { display: flex; align-items: center; gap: 12px; margin-top: 6px; }
.batt-algo > div:first-child { flex: 1; }
.batt-algo .batt-label { margin: 0 0 3px; }
.batt-algo-desc { font-size: 11.5px; color: var(--text-2); line-height: 1.45; }
.batt-actions { display: flex; gap: 8px; margin-top: 10px; }
.batt-actions .btn { flex: 1; height: 38px; border-radius: 10px; font-size: 13.5px; }
.switch {
  flex: none; width: 50px; height: 30px; border-radius: 15px; position: relative;
  background: var(--chip-bg); border: 1px solid var(--line); transition: background .2s;
}
.switch .knob {
  position: absolute; top: 2px; left: 2px; width: 24px; height: 24px; border-radius: 50%;
  background: var(--card); box-shadow: var(--shadow); transition: left .2s;
}
.switch.on { background: var(--btn-2); border-color: transparent; }
.switch.on .knob { left: 22px; }

/* ============================================================
   松把动能回收（渐增）
   ============================================================ */
.regen-note {
  font-size: 12.5px; line-height: 1.6; color: var(--text-2);
  background: var(--chip-bg); border: 1px solid var(--line); border-radius: 10px; padding: 10px 12px; margin-bottom: 8px;
}
.regen-note b { color: var(--title); }

/* ============================================================
   顶层功能页 Tab（控制器调节 / 电池与计量模块）
   ============================================================ */
.page-tabs {
  display: flex; gap: 10px; padding: 10px 12px 2px; max-width: 100%;
  position: sticky; top: 0; z-index: 30; background: var(--bg);
}
.page-tab {
  flex: 1; min-width: 0; display: flex; flex-direction: column; align-items: flex-start; gap: 2px;
  padding: 12px 14px; border-radius: 14px; cursor: pointer; text-align: left;
  background: var(--chip-bg); border: 1px solid var(--line); color: var(--text-2);
  transition: background .18s, border-color .18s, transform .06s;
}
.page-tab:active { transform: scale(.98); }
.page-tab.sel {
  background: linear-gradient(180deg, var(--btn-1), var(--btn-2));
  border-color: transparent; color: var(--btn-text); box-shadow: var(--shadow);
}
.page-tab-name { font-size: 15.5px; font-weight: 800; line-height: 1.2; }
.page-tab-sub { font-size: 11px; opacity: .78; line-height: 1.2; }
.page-tab.sel .page-tab-sub { opacity: .85; }

/* ============================================================
   底部 3 Tab 导航页（监控 / 参数 / 我的）
   ============================================================ */
.conn-card { margin-bottom: 12px; }
.conn-row { display: flex; align-items: center; gap: 8px; }
.conn-row .status { flex: 1; min-width: 0; }
.conn-row .btn { flex: none; }

/* 参数页双板块 */
.param-row { display: flex; gap: 10px; align-items: flex-start; }
.param-row .panel { flex: 1; min-width: 0; }
.panel { display: flex; flex-direction: column; gap: 10px; }
.panel-title { font-size: 15px; font-weight: 800; color: var(--title); padding: 2px 2px 0; }
.panel-desc { font-size: 11.5px; color: var(--text-2); padding: 0 2px 2px; margin-top: -8px; }
.panel .section { margin-bottom: 0; margin-top: 0; }
.panel .section-head { padding: 10px 12px; }
.panel .section-head .sec-title { font-size: 14.5px; letter-spacing: 0; line-height: 1.3; }
.panel .section-head .chev { width: 16px; height: 16px; }
.panel .card { padding: 11px; }

/* 我的页卡片 */
.mine-card { margin-bottom: 12px; }
.mine-head { font-size: 13px; font-weight: 700; color: var(--text-2); margin-bottom: 12px; }
.mine-ver { display: flex; flex-direction: column; gap: 4px; margin-bottom: 14px; }
.mine-ver-name { font-size: 19px; font-weight: 800; color: var(--title); }
.mine-ver-num { font-size: 13px; color: var(--text-2); }
.mine-ver-state { font-size: 12px; color: var(--ok); }
.mine-card .btn { width: 100%; height: 44px; border-radius: 12px; }
.mine-author { display: flex; align-items: center; gap: 12px; margin-bottom: 14px; }
.mine-avatar {
  width: 52px; height: 52px; border-radius: 50%; flex: none;
  background: linear-gradient(180deg, var(--btn-1), var(--btn-2));
  color: var(--btn-text); font-size: 18px; font-weight: 800;
  display: flex; align-items: center; justify-content: center;
}
.mine-author-info { display: flex; flex-direction: column; gap: 3px; min-width: 0; }
.mine-author-name { font-size: 17px; font-weight: 800; color: var(--title); }
.mine-author-sub { font-size: 12.5px; color: var(--text-2); }
.mine-link { text-decoration: none; display: flex; }
.mine-note { font-size: 12px; color: var(--text-2); line-height: 1.6; }

/* 更新下载线路 */
.dl-lines { display: flex; flex-direction: column; gap: 8px; margin: 6px 0 2px; }
.dl-line {
  display: flex; align-items: center; justify-content: center;
  height: 44px; border-radius: 11px; font-size: 14px; font-weight: 700;
  background: var(--card-2); color: var(--text); border: 1px solid var(--line);
  text-decoration: none;
}
.dl-line:first-child { background: linear-gradient(180deg, var(--btn-1), var(--btn-2)); color: var(--btn-text); border-color: transparent; }
.dl-line-name { display: block; }
.update-note { font-size: 12px; color: var(--text-2); line-height: 1.5; white-space: normal; }
.dl-group { margin-top: 8px; }
.dl-title { font-size: 12.5px; font-weight: 700; color: var(--title); margin: 2px 0 2px; }
.dl-title small { font-weight: 500; font-size: 10.5px; color: var(--text-4); margin-left: 4px; }
.dl-sub { font-size: 10.5px; color: var(--text-3); margin: 0 0 4px; font-family: monospace; word-break: break-all; }
.dl-progress { margin-top: 10px; padding: 9px 10px; border: 1px solid var(--line); border-radius: 10px; background: var(--card-2); }
.dl-progress-top { display: flex; align-items: center; justify-content: space-between; gap: 8px; font-size: 12px; color: var(--text); }
.dl-progress-top span { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.dl-progress-bar { height: 8px; border-radius: 5px; background: var(--track); overflow: hidden; margin-top: 6px; }
.dl-progress-bar > i { display: block; height: 100%; width: 0%; border-radius: 5px; background: linear-gradient(90deg, var(--accent), var(--btn-1)); transition: width .2s; }
.dl-line:disabled { opacity: .45; }
#btnFlash[style*="none"] { display: none !important; }

@media (max-width: 340px) {
  .param-row { flex-direction: column; }
}

/* ============================================================
   参数页顶部 3 Tab + 动能回收傻瓜化
   ============================================================ */
.ptabs { display: flex; gap: 8px; margin-bottom: 12px; }
.ptab {
  flex: 1; min-width: 0; display: flex; flex-direction: column; align-items: center; gap: 1px;
  padding: 7px 6px; border-radius: 11px; cursor: pointer;
  background: var(--chip-bg); border: 1px solid var(--line); color: var(--text-2);
  transition: background .16s, border-color .16s;
}
.ptab.sel {
  background: linear-gradient(180deg, var(--btn-1), var(--btn-2));
  border-color: transparent; color: var(--btn-text); box-shadow: var(--shadow);
}
.ptab-name { font-size: 13px; font-weight: 800; line-height: 1.2; }
.ptab-sub { font-size: 9.5px; opacity: .8; line-height: 1.2; text-align: center; }

.regen-label { font-size: 11px; font-weight: 700; color: var(--text-2); margin: 7px 0 5px; }
.regen-label:first-child { margin-top: 1px; }
.regen-seg { flex-direction: column; gap: 5px; background: transparent; padding: 0; }
.regen-seg button {
  flex: none; height: auto; display: flex; flex-direction: column; align-items: flex-start; gap: 0;
  padding: 7px 10px; border-radius: 9px; background: var(--card-2); border: 1px solid var(--line);
}
.regen-seg button.sel { background: var(--chip-sel-bg); border-color: var(--chip-sel-border); color: var(--chip-sel-text); }
.regen-seg-name { font-size: 13px; font-weight: 700; }
.regen-seg-desc { font-size: 10.5px; opacity: .72; }

.regen-lvl { gap: 5px; }
.regen-lvl button { flex: 1; height: auto; display: flex; flex-direction: column; align-items: center; gap: 0; padding: 6px 5px; }
.regen-lvl-name { font-size: 13px; font-weight: 700; }
.regen-lvl-desc { font-size: 9.5px; opacity: .72; }
.regen-slider-wrap { margin-top: 3px; }

.regen-adv-btn {
  width: 100%; display: flex; align-items: center; justify-content: space-between;
  padding: 8px 2px; margin-top: 9px; color: var(--text-2); font-size: 12.5px; font-weight: 700;
  border-top: 1px solid var(--line-soft);
}
.regen-adv-btn .chev { width: 18px; height: 18px; transition: transform .18s; }
.regen-adv { overflow: hidden; }
.regen-adv.collapsed { display: none; }

/* 监控页顶部左右切换键（车型识别 / 电机采样） */
.monitor-seg {
  display: flex; gap: 6px; margin-bottom: 10px;
  background: var(--chip-bg); border: 1px solid var(--line); border-radius: 11px; padding: 3px;
}
.mseg {
  flex: 1; height: 34px; border-radius: 8px; cursor: pointer;
  font-size: 13px; font-weight: 700; color: var(--text-2);
  transition: background .16s, color .16s;
}
.mseg.sel {
  background: linear-gradient(180deg, var(--btn-1), var(--btn-2));
  color: var(--btn-text); box-shadow: var(--shadow);
}

.live-window { padding: 10px; border: 1px solid var(--line); border-radius: 12px; background: var(--card-2); }
.live-window .tile { padding: 8px; }
.live-window .tile .k { font-size: 10.5px; }
.live-window .tile .v { font-size: 15px; font-weight: 700; }

"""#

    static let paramsJs: String = #"""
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
"""#

    static let modelsJs: String = #"""
/*
 * 原厂控蓝牙调参 · 车型库与档位电流 / 弱磁推荐
 * ---------------------------------------------------------------
 * 数据说明（请务必如实展示给使用者）：
 * - bus / phase / top 等标注为「公开」的数值整理自九号官网/说明书/公开百科与评测；
 * - 没有公开数据的项目（多数相电流、部分母线限流）按同平台合理推算并标记 phaseEst；
 * - 每个车型的 E/D/S 档位分配、电刹/回收/弱磁分配是按原厂总限流推出的「参考配置」，
 * 不代表任何固件的真实出厂标定值，不同年款/批次可能不同，以实车为准。
 * - 任何预设都只是「建议值」，必须由使用者确认后才写入参数，写入风险由使用者承担。
 */
(function (global) {
 'use strict';

 function r5(x) { return Math.round(x / 5) * 5; }
 function r1(x) { return Math.round(x); }
 function clamp(v, a, b) { return v < a ? a : (v > b ? b : v); }
 function norm(s) { return String(s || '').toUpperCase().replace(/[\s_\-\/]+/g, ''); }

 // ---------------------------------------------------------------
 // 车型库（九号 / Ninebot 常见车型；未收录的车型可在设置里用 JSON 扩展）
 // ---------------------------------------------------------------
 var RAW = [
 {
 id: 'e300p_mk2', name: '九号 E300P MK2', series: 'E', cls: '电摩', ebike: false, voltage: 74,
 platform: '74V 28Ah×3 锂电 · 额定 10kW / 峰值 29kW', ctrl: '鼹鼠控 X1000 / E320',
 bus: 100, phase: 480, phaseEst: true, top: 135, poles: 30,
 aliases: ['E300P MK2', 'E300PMK2'],
 src: '九号官网 / 百度百科：极速 135 km/h（三电）、峰值 29 kW；E320 母线最大 100 A；相电流为估算值'
 },
 {
 id: 'e300p', name: '九号 E300P', series: 'E', cls: '电摩', ebike: false, voltage: 74,
 platform: '74V 54Ah 锂电 · 峰值 20kW', ctrl: '鼹鼠控 X700（23 kW 级）',
 bus: 100, phase: 450, phaseEst: true, top: 105, poles: 30, busEst: true,
 aliases: ['E300P'],
 src: '九号 E300P 说明书：最高设计车速约 105 km/h、74V 54Ah、峰值 20 kW；母线 100 A / 相 450 A 为参考推算'
 },
 {
 id: 'e200p_mk2', name: '九号 E200P MK2', series: 'E', cls: '电摩', ebike: false, voltage: 74,
 platform: '74V 27Ah×2 锂电 · 额定 5kW / 峰值 15kW', ctrl: '鼹鼠控 X600 / X450',
 bus: 90, phase: 450, phaseEst: false, top: 100, poles: 30, busEst: true,
 aliases: ['E200P MK2', 'E200PMK2'],
 src: '九号官网 E200P MK2：极速 100 km/h、峰值 15 kW；百度百科：X450 持续相电流 450 A；母线 90 A 为估算'
 },
 {
 id: 'e200p_one', name: '九号 E200P One', series: 'E', cls: '电摩', ebike: false, voltage: 74,
 platform: '74V 27Ah×2 锂电 · 高性能电摩', ctrl: '鼹鼠控 X700 / X450',
 bus: 85, phase: 450, phaseEst: false, top: 100, poles: 30, busEst: true,
 aliases: ['E200P ONE', 'E200PONE', 'E200P'],
 src: '九号 E200P One：极速 100 km/h；X450 持续相电流 450 A；母线 85 A 为估算'
 },
 {
 id: 'm3_100', name: '九号 M3100（M3 100）', series: 'M3', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 35Ah 大动力电池 · 额定 3000W / 峰值 4100W · 12 寸', ctrl: '鼹鼠控（母线 85A / 相 288A）',
 bus: 85, phase: 288, phaseEst: false, top: 70, poles: 30, limits: { E: 32, D: 50, S: 70 },
 aliases: ['M3 100', 'M3100', 'M3100 电摩'],
 src: '百科·鼹鼠控：M3 100 母线 85 A、相电流 288 A；九号 2026 发布：额定 3000W / 峰值 4100W、极速 70 km/h、72V35Ah'
 },
 {
 id: 'm95c', name: '九号 M95C', series: 'M', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah 铅酸 · 1500W / 峰值 2600W', ctrl: '高标 zwk072035a（约 35 A 限流）',
 bus: 35, phase: 105, phaseEst: true, top: 55, poles: 30, limits: { E: 26, D: 40, S: 55 },
 aliases: ['M95C', 'M95 C'],
 src: '九号官网 M 系列：三档 55 / 二档 40 / 一档 26 km/h、72V32Ah、1500W；实拆控制器为高标 zwk072035a（约 35 A）；相电流为估算'
 },
 {
 id: 'm85c', name: '九号 M85C', series: 'M', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 23Ah 铅酸 · 约 1200W', ctrl: '原厂控（约 30 A 限流，推算）',
 bus: 30, phase: 90, phaseEst: true, top: 52, poles: 30, limits: { E: 26, D: 38, S: 52 }, busEst: true,
 aliases: ['M85C', 'M85 C'],
 src: '九号官网：三档 52 / 二档 38 / 一档 26 km/h、72V23Ah；母线 30 A、相 90 A 为按同系推算'
 },
 {
 id: 'm80c', name: '九号 M80C', series: 'M', cls: '电摩', ebike: false, voltage: 60,
 platform: '60V 23Ah 铅酸 · 约 1000W', ctrl: '原厂控（约 28 A 限流，推算）',
 bus: 28, phase: 80, phaseEst: true, top: 47, poles: 30, limits: { E: 26, D: 33, S: 47 }, busEst: true,
 aliases: ['M80C', 'M80 C'],
 src: '九号官网：三档 47 / 二档 33 / 一档 26 km/h、60V23Ah；母线 28 A、相 80 A 为按同系推算'
 },
 {
 id: 'mmax_110p', name: '九号 MMAX 110P', series: 'F', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 锂电 · 400W · 新国标电自', ctrl: '鼹鼠控 E180LV（持续相电流 180 A）',
 bus: 45, phase: 180, phaseEst: false, top: 25, poles: 30, busEst: true,
 aliases: ['MMAX110P', 'MMAX 110P', 'MMAX110', 'E180LV'],
 src: '百度百科·鼹鼠控：E180LV 持续相电流 180 A、峰值 5 kW、峰压 60 V，随 MMAX110P 出厂；母线 45 A 为估算；电自设计车速 25 km/h'
 },
 {
 id: 'f90m', name: '九号 F90M', series: 'F', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 锂电 · 400W · 新国标电自', ctrl: 'L50 电控（放流约 20 A）',
 bus: 20, phase: 75, phaseEst: true, top: 25, poles: 30,
 aliases: ['F90M'],
 src: '公开报道：F90M 采用 L50 电控、放流参数 20 A；相电流为估算；电自设计车速 25 km/h'
 },
 {
 id: 'f90', name: '九号 F90', series: 'F', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 锂电 · 400W · 新国标电自', ctrl: '原厂控（峰值放流约 25 A）',
 bus: 25, phase: 75, phaseEst: true, top: 25, poles: 30,
 aliases: ['F90'],
 src: '公开报道：老款 F90 控制器峰值放流 25 A；相电流为估算；电自设计车速 25 km/h'
 },
 {
 id: 'f2z_110', name: '九号 F2z 110', series: 'F', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 30Ah 锂电 · 400W · 新国标电自', ctrl: '原厂控（过流保护 30±1 A）',
 bus: 30, phase: 90, phaseEst: true, top: 25, poles: 30,
 aliases: ['F2Z110', 'F2Z 110', 'F2Z110PRO', 'F2Z 90'],
 src: '九号 F2z 系列说明书：48V 30Ah、400W、控制器过流保护 30±1 A、设计车速 25 km/h；相电流为估算'
 }
,
 {
 id: "m3_95c_max",
 name: "九号 M395C MAX（M3 95c MAX）",
 series: "M3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 32Ah 铅酸 · 额定 2200W / 峰值 3300W · 12 寸电机",
 ctrl: "FOC 矢量控制器 / 鼹鼠控",
 bus: 55,
 phase: 288,
 busEst: true,
 phaseEst: true,
 top: 65,
 poles: 30,
 limits: { E: 30, D: 50, S: 65 },
 aliases: ["M3 95C MAX", "M395CMAX", "M395"],
 src: "九号官网/百度百科：72V32Ah、额定 2200W/峰值 3300W、极速 65 km/h；相 288A 参考同系，母线 55A 估算"
 },
 {
 id: "m3_95c_max_sq",
 name: "九号 M395C MAX 闪骑（M3 95c MAX）",
 series: "M3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 32Ah 铅酸 · 额定 3000W / 峰值 4100W · 12 寸电机",
 ctrl: "鼹鼠控（288A 电流控制）",
 bus: 60,
 phase: 288,
 busEst: true,
 phaseEst: false,
 top: 75,
 poles: 30,
 limits: { E: 35, D: 58, S: 75 },
 aliases: ["M3 95C MAX 闪骑", "M395C MAX 闪骑", "M395CMAX闪骑", "M395CMAXSQ"],
 src: "九号闪骑发布/百度百科：72V32Ah、3000W/4100W、极速 75 km/h、288A 电流控制；母线 60A 估算"
 },
 {
 id: "m3_85c_max_sq",
 name: "九号 M385C MAX 闪骑（M3 85c MAX）",
 series: "M3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 23Ah 铅酸 · 额定 3000W / 峰值 4100W · 12 寸电机",
 ctrl: "鼹鼠控（288A 电流控制）",
 bus: 55,
 phase: 288,
 busEst: true,
 phaseEst: false,
 top: 70,
 poles: 30,
 limits: { E: 28, D: 50, S: 70 },
 aliases: ["M3 85C MAX 闪骑", "M385C MAX 闪骑", "M385CMAX闪骑", "M385CMAXSQ"],
 src: "九号闪骑发布/电摩范：72V23Ah、3000W/4100W、极速 70 km/h（氮气 75）、288A 电流控制；母线 55A 估算"
 },
 {
 id: "m3_100_sq",
 name: "九号 M3100 闪骑（M3 100 闪骑）",
 series: "M3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 平台 · 额定 4000W / 峰值 6500W · 12 寸 45 叠高电机",
 ctrl: "鼹鼠控（350A 相电流）",
 bus: 65,
 phase: 350,
 busEst: true,
 phaseEst: false,
 top: 90,
 poles: 30,
 limits: { E: 40, D: 65, S: 90 },
 aliases: ["M3 100 闪骑", "M3100 闪骑", "M3100闪骑", "M3100SQ"],
 src: "九号 2026 年 7 月 M3 闪骑发布：4000W/6500W、350A 相电流、极速 90 km/h；母线 65A 估算"
 },
 {
 id: "m3_85_sq",
 name: "九号 M3 85 闪骑",
 series: "M3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 平台 · 额定 3000W / 峰值 4100W · 12 寸电机",
 ctrl: "鼹鼠控（288A 电流控制，推算）",
 bus: 60,
 phase: 350,
 busEst: true,
 phaseEst: true,
 top: 85,
 poles: 30,
 limits: { E: 38, D: 62, S: 85 },
 aliases: ["M3 85 闪骑", "M385闪骑", "M385SQ"],
 src: "九号 2026 年 7 月 M3 闪骑发布：额定 3000W / 峰值 4100W、极速 85 km/h；母线 60A、相 288A 按同系推算"
 },
 {
 id: "n3_85c",
 name: "九号 N3 85c",
 series: "N3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 22/24Ah 铅酸 · 额定 1200W / 峰值 2300W · 10 寸电机",
 ctrl: "九号定制控制器 / 全套鼹鼠控",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 52,
 poles: 30,
 limits: { E: 26, D: 38, S: 52 },
 aliases: ["N3 85C", "N385C"],
 src: "九号官网对比/百度百科：72V22-24Ah、1200W/2300W、极速 52 km/h；母线 30A、相 90A 按同系推算"
 },
 {
 id: "n85c",
 name: "九号 N85c",
 series: "N",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 23Ah 铅酸 · 额定 1200W / 峰值 2200W · 10 寸电机",
 ctrl: "九号定制控制器",
 bus: 30,
 phase: 85,
 busEst: true,
 phaseEst: true,
 top: 51,
 poles: 30,
 limits: { E: 26, D: 38, S: 51 },
 aliases: ["N85C"],
 src: "九号官网对比：72V23Ah、1200W/2200W、极速 51 km/h；母线 30A、相 85A 按同系推算"
 },
 {
 id: "nz_mix",
 name: "九号 Nz MIX",
 series: "Nz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 平台（电池仓最大可装 72V32Ah 铅酸）· 标称 400W / 实际 1200W / 峰值 2300W",
 ctrl: "35A 放流控制器",
 bus: 35,
 phase: 90,
 busEst: false,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["NZ MIX", "NZMIX"],
 src: "什么值得买拆解评测：Nz MIX 控制器 35A 放流、电机标称 400W（实际 1200W、峰值 2300W）、平路实测 50-55 km/h；相电流 90A 估算；新国标电自 25 km/h"
 },
 {
 id: "nz_mix_2025",
 name: "九号 Nz MIX 2025",
 series: "Nz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 平台 · 标称 400W / 实际 1200W · 25 款升级前后双碟刹",
 ctrl: "35A 放流控制器（同 Nz MIX）",
 bus: 35,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Nz MIX 2025", "NZMIX2025"],
 src: "电摩之家/评测：25 款 Nz MIX 升级前碟后碟，动力同 1200W 平台；控制器按 35A 参考；相电流 90A 估算"
 },
 {
 id: "mz_mix_2024",
 name: "九号 Mz MIX（2024）",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 13Ah 铅酸 · 400W · L55 电控 · 新国标电自",
 ctrl: "L55 电控",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz MIX 2024", "MZMIX2024", "Mz MIX", "MZMIX"],
 src: "IT之家/九号发布：2024 款 Mz MIX 48V13Ah 铅酸、400W、L55 电控、电自 25 km/h；母线 30A、相 90A 估算"
 },
 {
 id: "mz_mix_2025",
 name: "九号 Mz MIX 2025",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 12Ah 铅酸（可选锂电）· 标称 400W / 平台额定 1500W · 5 寸 TFT",
 ctrl: "RideyFUN 鼹鼠控 / CBS+TCS",
 bus: 30,
 phase: 105,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz MIX 2025", "MZMIX2025"],
 src: "百度百科/什么值得买横测：400W（平台 1500W）、48V12Ah 铅酸、25 km/h；母线 30A、相 105A 估算"
 },
 {
 id: "mz_110",
 name: "九号 Mz 110",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 30Ah 锂电 · 400W · 新国标电自",
 ctrl: "L55 电控（同 Mz MIX）",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz 110", "MZ110"],
 src: "九号/电摩之家：Mz 110 为 Mz MIX 搭配原生 48V30Ah 锂电版本，400W、25 km/h；参数按同平台估算"
 },
 {
 id: "mz_max",
 name: "九号 Mz MAX",
 series: "Mz",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "48/72V 平台（支持 72V32/38Ah 铅酸）· V6 电机 额定 1500-1900W / 峰值 2600-3300W",
 ctrl: "鼹鼠控 / 双通道 ABS + TCS",
 bus: 50,
 phase: 150,
 busEst: true,
 phaseEst: true,
 top: 65,
 poles: 30,
 limits: { E: 30, D: 48, S: 65 },
 aliases: ["Mz MAX", "MZMAX"],
 src: "摩托范/什么值得买 2025 评测：额定 1500W（部分批次 1900W）/峰值 2600W（3300W）、极速 55-65 km/h；母线 50A、相 150A 估算"
 },
 {
 id: "mz_120",
 name: "九号 Mz 120",
 series: "Mz",
 cls: "电轻摩",
 ebike: false,
 voltage: 48,
 platform: "48V 30Ah 锂电（可升 60Ah）· 额定 1500W · 原厂氮气加速",
 ctrl: "鼹鼠控（支持氮气模式）",
 bus: 35,
 phase: 105,
 busEst: true,
 phaseEst: true,
 top: 50,
 poles: 30,
 limits: { E: 25, D: 38, S: 50 },
 aliases: ["Mz 120", "MZ120"],
 src: "什么值得买四车横测：Mz 120 额定 1500W、48V30Ah 锂电（可升 4860）、极速 50 km/h、氮气模式；母线/相电流按 1500W 平台估算"
 },
 {
 id: "mz1_30",
 name: "九号 Mz1 30（2026）",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 12Ah 铅酸 · 400W · L50 控制器 · 新国标电自",
 ctrl: "L50 控制器",
 bus: 25,
 phase: 75,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz1 30", "MZ130"],
 src: "摩托车参数库（58moto）：2026 款 Mz1 30，48V12Ah 铅酸、400W、L50 控制器、25 km/h；母线/相电流估算"
 },
 {
 id: "mz3_30",
 name: "九号 Mz3 30（2026）",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 12Ah 铅酸 · 400W · 新国标电自",
 ctrl: "原厂控（L50 级）",
 bus: 25,
 phase: 75,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz3 30 普通版", "Mz330 普通版", "Mz3 30 标准版"],
 src: "摩托车参数库（58moto）：2026 款 Mz3 30，48V12Ah 铅酸、400W、25 km/h；控制器与电流按同平台估算"
 },
 {
 id: "mz3_30_sq",
 name: "九号 Mz330 闪骑（Mz3 30 闪骑）",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 12Ah 铅酸 · 400W · 闪骑系列电自 · 90/90-12 + 110/70-12 轮胎",
 ctrl: "原厂控（L50 级）",
 bus: 25,
 phase: 75,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz330", "MZ330", "Mz3 30", "Mz330 闪骑", "Mz3 30 闪骑", "Mz 330 闪骑", "MZ330闪骑", "MZ330SQ"],
 src: "摩托车参数库（58moto）：2026 款 Mz3 30 闪骑，48V12Ah 铅酸、400W、25 km/h；控制器与电流估算"
 },
 {
 id: "fz_mix_2025",
 name: "九号 Fz MIX 2025",
 series: "Fz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 12Ah 铅酸（最大可装 72V23Ah）· 标称 400W / 平台额定 1200W",
 ctrl: "原厂控（RideyFUN Air）",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Fz MIX 2025", "FZMIX2025", "Fz MIX", "FZMIX"],
 src: "太平洋/百度百科：400W、48V12Ah 铅酸、25 km/h；什么值得买横测平台额定 1200W、解锁极速约 50 km/h；母线/相电流估算"
 },
 {
 id: "f2z_110_max",
 name: "九号 F2z 110 MAX",
 series: "F",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 30Ah 锂电 · 400W · 鼹鼠控 · 氮气模式 · 单通道 ABS",
 ctrl: "鼹鼠控制器（氮气模式）",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["F2z 110 MAX", "F2Z110MAX", "F2Z110 MAX"],
 src: "摩托范：2025 款 F2z 110 MAX，400W 电机、48V30Ah 锂电、鼹鼠控制器、氮气模式、新国标 25 km/h；电流按同系估算"
 },
 {
 id: "jxs1_mk2",
 name: "九号 机械师 1 MK2",
 series: "机械师",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 锂电平台 · 400W 标称 / 1800W 电机 · 新国标电自",
 ctrl: "鼹鼠控（机械师平台）",
 bus: 40,
 phase: 120,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["机械师1 MK2", "机械师1MK2", "机械师 1 MK2", "JXS1MK2"],
 src: "电摩之家：机械师 1 MK2 搭载 1800W 电机，实测极速约 60 km/h（电自平台，新国标限速 25）；母线 40A、相 120A 估算"
 },
 {
 id: "q3_85c",
 name: "九号 Q3 85c",
 series: "Q3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 23Ah 铅酸 · 额定 1200W / 峰值 2300W · 10 寸电机",
 ctrl: "九号定制控制器",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 52,
 poles: 30,
 limits: { E: 26, D: 38, S: 52 },
 aliases: ["Q3 85C", "Q385C"],
 src: "九号官网对比：Q3 85c 72V23Ah、1200W/2300W、极速 52 km/h；母线 30A、相 90A 按同系推算"
 },
 {
 id: "m5_200",
 name: "九号 M5 200",
 series: "M5",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 90Ah 锂电 · 额定 9000W · 极速 110 km/h · 大踏板电摩",
 ctrl: "鼹鼠控（大功率平台）",
 bus: 100,
 phase: 450,
 busEst: true,
 phaseEst: true,
 top: 110,
 poles: 30,
 limits: { E: 50, D: 80, S: 110 },
 aliases: ["M5 200", "M5200"],
 src: "九号官网产品对比：M5 200 72V90Ah 锂电、额定 9000W、最高 110 km/h；母线 100A、相 450A 估算"
 }
 ];

 var UNLOCK = {
 mmax_110p: { top: 60, topText: '约 60 km/h（72V 电池 65–70）', bus: 45, phase: 180, busEst: false, phaseEst: false, src: 'Mmax 说明书：过流保护 45±2A；E180LV 相电流 180A；解限速实测约 60 km/h' },
 f90m: { top: 50, bus: 25, phase: 75, busEst: true, phaseEst: true, src: 'L50 电控放流 20A，解限速平路约 50 km/h；相电流估算' },
 f90: { top: 48, bus: 25, phase: 75, busEst: true, phaseEst: true, src: '老款 F90 峰值放流 25A，解限速约 45–50 km/h；相电流估算' },
 f2z_110: { top: 55, topText: '55–60 km/h（车主实测 50–60）', bus: 30, phase: 90, busEst: false, phaseEst: true, src: '说明书：48V30Ah、过流保护 30±1A；车主问答解速后 50–60 km/h' },
 f2z_110_max: { top: 55, bus: 30, phase: 90, busEst: true, phaseEst: true, src: '同 F2z 平台 30A 级控制器，解限速约 55 km/h；电流估算' },
 nz_mix: { top: 55, topText: '50–55 km/h（下坡 55–60）', bus: 35, phase: 90, busEst: false, phaseEst: true, src: '什么值得买：35A 放流、实际 1200W/峰值 2300W，平路 50–55、下坡 55–60 km/h；相电流估算' },
 nz_mix_2025: { top: 55, bus: 35, phase: 90, busEst: true, phaseEst: true, src: '同 Nz MIX 平台 35A 放流，解限速约 50–55 km/h（推算）' },
 mz_mix_2024: { top: 73, topText: '48V 约 55；72V20A 锂电 GPS 实测 73 km/h', bus: 40, phase: 120, busEst: true, phaseEst: true, src: '网络实测：2024 款 Mz MIX 解限速 + 72V20A 锂电 GPS 73 km/h；电流估算' },
 mz_mix_2025: { top: 58, topText: '约 54–58 km/h（7232 铅酸实测 54）', bus: 35, phase: 105, busEst: true, phaseEst: true, src: '网络实测：2025 款 7232 铅酸解限速 54 km/h；平台 1500W、35A 级电控' },
 mz_110: { top: 55, bus: 35, phase: 105, busEst: true, phaseEst: true, src: '同 Mz 2025 平台（V6 1500W、L55），解限速约 55 km/h；电流估算' },
 mz1_30: { top: 45, bus: 25, phase: 75, busEst: true, phaseEst: true, src: 'L50 级 400W 平台，解限速普遍约 45 km/h；电流估算' },
 mz3_30: { top: 55, topText: '约 50–55 km/h', bus: 30, phase: 90, busEst: true, phaseEst: true, src: 'Mz3 30 普通版解限速约 50–55 km/h；电流估算' },
 mz3_30_sq: { top: 80, topText: '48V 约 54；72V 大锂电/解速固件 68–80+ km/h', bus: 70, phase: 210, busEst: false, phaseEst: true, src: '车主实测：48V 约 54；72V120Ah 满把 68；社区解速固件 70+（表显 80）；默认 70A 放流、最大 85A，相电流估算' },
 fz_mix_2025: { top: 52, topText: '50–55 km/h', bus: 35, phase: 90, busEst: false, phaseEst: true, src: '什么值得买：L50 电控 35A 放流，3 档解限速后约 50–55 km/h；相电流估算' },
 jxs1_mk2: { top: 60, bus: 40, phase: 120, busEst: true, phaseEst: true, src: '电摩之家：1800W 电机，实测极速约 60 km/h；母线 40A、相 120A 估算' }
 };
 // 电自解除限速后按：原厂控制器 + 原厂电机 + 换高倍率高压锂电（72V，非原厂 48V 电池）测算
 var UNLOCK2 = {
    mmax_110p: { top: 72, topText: '换 72V 高倍率电池约 69–75 km/h（实测/估算）', bus: 50, phase: 180, busEst: false, phaseEst: false, src: 'Mmax 说明书 45±2A、E180LV 相 180A；换 72V 高倍率电池放流 50A，极速约 72 km/h' },
    f90m: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 32, phase: 85, busEst: true, phaseEst: true, src: '400W 平台原厂控；换 72V 高倍率电池约 58 km/h（估算）' },
    f90: { top: 56, topText: '换 72V 高倍率电池约 53–59 km/h（实测/估算）', bus: 32, phase: 85, busEst: true, phaseEst: true, src: '老款 F90 原厂控；换 72V 高倍率电池约 56 km/h（估算）' },
    f2z_110: { top: 62, topText: '换 72V 高倍率电池约 59–65 km/h（实测/估算）', bus: 35, phase: 100, busEst: true, phaseEst: true, src: '过流保护 30±1A；换 72V 高倍率电池放流约 35A，极速约 62 km/h（估算）' },
 f2z_110_max: { top: 62, topText: '换 72V 高倍率电池约 59–65 km/h（估算）', bus: 35, phase: 100, busEst: true, phaseEst: true, src: '同 F2z 平台 30A 级控制器 + 换 72V 高倍率电池（估算）' },
    nz_mix: { top: 55, topText: '落地实测约 55 km/h（72V23Ah 石墨烯）；升级 72V 锂电约 50–55', bus: 35, phase: 100, busEst: false, phaseEst: true, src: '什么值得买实测：Nz MIX 400W 电机（峰值 2300W）、L50 控 35A 放流，72V23Ah 落地极速约 55；升级 72V 锂电约 50–55；母线不超 40A（原车空开 40A）' },
    nz_mix_2025: { top: 55, topText: 'B 站车主实测解速后三档极速约 50；落地约 55', bus: 35, phase: 100, busEst: false, phaseEst: true, src: 'B 站车主：25 款 Nz MIX（4832 铅酸）解速后三档极速约 50；控支持 48/60/72V，母线不超 40A（原车空开 40A）；换 72V 高倍率锂电约 55（估算）' },
    mz_mix_2024: { top: 73, topText: '72V20A 锂电 GPS 实测 73；换 72V 高倍率锂电约 74–78', bus: 40, phase: 110, busEst: true, phaseEst: true, src: '实测：2024 款 Mz MIX（48V13Ah 铅酸 + 400W + L55 电控）72V20A 锂电解限 GPS 73；换 72V 高倍率锂电约 74–78（估算）' },
    mz_mix_2025: { top: 68, topText: '7232 铅酸实测 54；换 72V 高倍率约 65–70 km/h', bus: 40, phase: 110, busEst: true, phaseEst: true, src: '实测：2025 款 7232 铅酸解限速 54；换 72V 高倍率 锂电约 68（估算）' },
    mz_110: { top: 68, topText: '换 72V 高倍率电池约 65–71 km/h（实测/估算）', bus: 40, phase: 110, busEst: true, phaseEst: true, src: '同 Mz 2025 平台（1500W 级），换 72V 高倍率锂电约 68（估算）' },
    mz1_30: { top: 56, topText: '换 72V 高倍率电池约 53–59 km/h（实测/估算）', bus: 30, phase: 80, busEst: true, phaseEst: true, src: 'L50 级 400W 平台，换 72V 高倍率电池（估算）' },
    mz3_30: { top: 68, topText: '换 72V 高倍率电池约 65–71 km/h（实测/估算）', bus: 40, phase: 105, busEst: true, phaseEst: true, src: '车主实测：72V120Ah 大单体满把极速 68（续航 100km）；换 72V 高倍率锂电约 65–70' },
    mz3_30_sq: { top: 65, topText: '视频实测：换 7232 电池解速后 E 档 45、D/S 档极速 65；72V120Ah 大单体满把约 68', bus: 45, phase: 160, busEst: true, phaseEst: true, src: '视频号实测：Mz330 闪骑换 7232 电池魔法后 E 档 45、D 档 65、S 档 65（D/S 极速相同）；72V120Ah 大单体满把约 68；母线 45A、相 160A 估算' },
    fz_mix_2025: { top: 60, topText: '72V52A 铁锂实测 54.5；换高倍率 72V 约 58–62 km/h', bus: 38, phase: 100, busEst: true, phaseEst: true, src: '实测：Fz MIX 换 72V52A 磷酸铁锂平路 54.5、下坡 58.5、夏季约 60；换高倍率 72V 约 60（估算）' },
    jxs1_mk2: { top: 72, topText: '换 72V 高倍率电池约 69–75 km/h（实测/估算）', bus: 45, phase: 140, busEst: true, phaseEst: true, src: '机械师 1 MK2 1800W 电机；48V 约 60，换 72V 高倍率 锂电约 72（估算）' },
    fz_mix: { top: 60, topText: '72V52A 铁锂实测 54.5；换高倍率 72V 约 58–62 km/h', bus: 38, phase: 100, busEst: true, phaseEst: true, src: '实测：Fz MIX 换 72V52A 铁锂平路 54.5、下坡 58.5；换高倍率 72V 约 60（估算）' },
    fz1_60: { top: 55, topText: '换 72V 高倍率电池约 52–58 km/h（实测/估算）', bus: 30, phase: 80, busEst: true, phaseEst: true, src: 'Fz1 60 原厂控 + 换 72V 高倍率电池（估算）' },
    fz2_90: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 32, phase: 85, busEst: true, phaseEst: true, src: 'Fz2 90 原厂控 + 换 72V 高倍率电池（估算）' },
    fz3_110: { top: 62, topText: '换 72V 高倍率电池约 59–65 km/h（实测/估算）', bus: 34, phase: 95, busEst: true, phaseEst: true, src: 'L50 控制器 + 换 72V 高倍率电池（估算）' },
    fz5_110: { top: 65, topText: '换 72V 高倍率电池约 62–68 km/h（实测/估算）', bus: 38, phase: 100, busEst: true, phaseEst: true, src: 'Fz5 110 原厂控 + 换 72V 高倍率锂电（估算）' },
    fz5_130: { top: 68, topText: '换 72V 高倍率电池约 65–71 km/h（实测/估算）', bus: 40, phase: 110, busEst: true, phaseEst: true, src: 'Fz5 130 原厂控 + 换 72V 高倍率锂电约 68（估算）' },
    mmax2_110p: { top: 78, topText: '标准模式实测 70–75；52V60Ah 约 78–80；解电机固件 + 72V 才可到 105', bus: 70, phase: 250, busEst: true, phaseEst: true, src: '实测：MMAX2 110P（10 寸 2700W、72V32Ah 锂电）标准模式 70–75；52V60Ah 约 78–80；解电机固件至 3500W + 72V 可破 100（105）；母线 70A、相 250A 估算' },
    bmax90: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 32, phase: 85, busEst: true, phaseEst: true, src: 'Bmax90 原厂控 + 换 72V 高倍率电池（估算）' },
    c90: { top: 65, topText: '换 72V 高倍率电池约 62–68 km/h（实测/估算）', bus: 35, phase: 100, busEst: true, phaseEst: true, src: 'C90 原厂控 + 换 72V 高倍率电池（估算）' },
    a2z_90: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 30, phase: 80, busEst: true, phaseEst: true, src: 'A2z 90 原厂控 + 换 72V 高倍率电池（估算）' },
    vz_mix: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 30, phase: 80, busEst: true, phaseEst: true, src: 'Vz MIX 原厂控 + 换 72V 高倍率电池（估算）' },
    qz1_60: { top: 55, topText: '换 72V 高倍率电池约 52–58 km/h（实测/估算）', bus: 28, phase: 75, busEst: true, phaseEst: true, src: 'Qz1 60 原厂控 + 换 72V 高倍率 电池（估算）' },
    qz3_30: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 30, phase: 80, busEst: true, phaseEst: true, src: 'Qz3 30 原厂控 + 换 72V 高倍率电池（估算）' }
 };

 var EXTRA = [
 { id: 'm3_85c_max', name: '九号 M385C MAX（M3 85c MAX）', series: 'M3', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 23Ah 铅酸 · 额定 2200W / 峰值 3300W · 12 寸', ctrl: 'FOC / 鼹鼠控',
 bus: 50, phase: 250, busEst: true, phaseEst: true, top: 65, poles: 30, limits: { E: 28, D: 48, S: 65 },
 aliases: ['M3 85C MAX', 'M385C MAX', 'M385CMAX'], src: '九号官网/摩托范：M3 85c MAX 系列 72V23Ah 铅酸、12 寸电机、极速 65–70；母线 50A、相 250A 估算' },
 { id: 'm3_85c', name: '九号 M385C（M3 85c）', series: 'M3', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 24Ah · 1500W / 2300W · 12 寸', ctrl: 'FOC / 鼹鼠控（相线 160–180A）',
 bus: 40, phase: 180, busEst: false, phaseEst: false, top: 52, poles: 30, limits: { E: 26, D: 38, S: 52 }, capBus: 40,
 aliases: ['M3 85C', 'M385C', 'M385', 'M3 85 C', 'M385 C'], src: '官网 / 摩托范：72V24Ah 1500W/2300W、极速 52；原厂控制器硬件最高支持 40A 放电（实测 0xA6 写完 100 放电仍只有 40A；0x01/0xA6=40、0x02/0x2C=40、F 档起步峰值≈41.5A），0xA6 只能在 40A 内往下调；相线 160–180A（网络资料，预设按上限 180A 封顶）' },
 { id: 'm3_95c', name: '九号 M395C（M3 95c）', series: 'M3', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah · 1500W / 2600W · 12 寸', ctrl: 'FOC / 鼹鼠控',
 bus: 40, phase: 120, busEst: true, phaseEst: true, top: 55, poles: 30, limits: { E: 28, D: 42, S: 55 },
 aliases: ['M3 95C', 'M395C', 'M395', 'M3 95 C', 'M395 C'], src: '官网对比 / 摩托范；电流按同系估算' },
 { id: 'm1_85', name: '九号 M1 85', series: 'M1', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 24Ah · 1500W 级 · 全速续航 67 km', ctrl: '九号定制',
 bus: 35, phase: 105, busEst: true, phaseEst: true, top: 55, topEst: true, poles: 30, limits: { E: 28, D: 42, S: 55 },
 aliases: ['M1 85', 'M185'], src: '搜狐 / 九号上市：72V24Ah；极速与电流为估算' },
 { id: 'm1_100', name: '九号 M1 100', series: 'M1', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 35Ah · 2000W / 3900W · 续航 100 km', ctrl: '九号定制',
 bus: 45, phase: 150, busEst: true, phaseEst: true, top: 60, poles: 30, limits: { E: 32, D: 46, S: 60 },
 aliases: ['M1 100', 'M1100'], src: '搜狐 / 九号上市：2000W/3900W、60 km/h；电流估算' },
 { id: 'm1_sq', name: '九号 M1 闪骑', series: 'M1', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 35Ah · 峰值 4300W · 续航 55 km', ctrl: '鼹鼠控',
 bus: 55, phase: 180, busEst: true, phaseEst: true, top: 75, poles: 30, limits: { E: 35, D: 55, S: 75 },
 aliases: ['M1 闪骑', 'M1 100 闪骑', 'M1SQ'], src: '百科·九号M系列：4300W、75 km/h；电流估算' },
 { id: 'm5_100', name: '九号 M5 100', series: 'M5', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah 铅酸 · 额定 2700W · 极速 68 km/h', ctrl: '鼹鼠控',
 bus: 50, phase: 200, busEst: false, phaseEst: true, top: 68, poles: 30, limits: { E: 35, D: 52, S: 68 },
 unlock: { top: 90, topText: '90–101 km/h（官方 OTA 80A 后）', bus: 80, phase: 300, busEst: false, phaseEst: true, src: '官方 M5 动力 OTA：放流 50A 升 80A，极速 68 升 90，GPS 实测 99–101；相电流估算' },
 aliases: ['M5 100', 'M5100'], src: '什么值得买：原厂 50A 放流、极速 68 km/h；OTA 后 80A、极速 90 km/h' },
 { id: 'm5_125', name: '九号 M5 125', series: 'M5', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 30Ah×2 锂电 · 双电版', ctrl: '鼹鼠控',
 bus: 65, phase: 250, busEst: true, phaseEst: true, top: 90, topEst: true, poles: 30, limits: { E: 40, D: 65, S: 90 },
 aliases: ['M5 125', 'M5125'], src: '百科·九号M5：双电版 72V30Ah×2、续航约 120 km；极速与电流按同系估算' },
 { id: 'm5_150', name: '九号 M5 150 / MK2', series: 'M5', cls: '电摩', ebike: false, voltage: 72,
 platform: '额定 4000W · 2026-12 官宣新品', ctrl: '鼹鼠控',
 bus: 60, phase: 250, busEst: true, phaseEst: true, top: 75, topEst: true, poles: 30, limits: { E: 35, D: 55, S: 75 },
 aliases: ['M5 150', 'M5 MK2', 'M5150', 'M5MK2'], src: '网易/官宣：12 月 27 日发布，4kW、75 km/h；参数以官方为准' },
 { id: 'm95c_plus_mk2', name: '九号 M95C+ MK2', series: 'M', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah · 1500W / 2600W · 10 寸', ctrl: '九号定制',
 bus: 35, phase: 105, busEst: true, phaseEst: true, top: 55, poles: 30, limits: { E: 26, D: 40, S: 55 },
 aliases: ['M95C+ MK2', 'M95C+MK2', 'M95CPLUS'], src: '百科·九号M系列：极速 55 km/h；电流估算' },
 { id: 'n70c', name: '九号 N70C', series: 'N', cls: '电轻摩', ebike: false, voltage: 60,
 platform: '60V 20Ah · 800W · 10 寸', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 45, topEst: true, poles: 30, limits: { E: 22, D: 32, S: 45 },
 aliases: ['N70C', 'N70 C'], src: '官网 / 门店：60V20Ah、800W 轻摩；极速与电流估算' },
 { id: 'n90c', name: '九号 N90C', series: 'N', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah · 1200W / 2200W · 10 寸', ctrl: '九号定制',
 bus: 30, phase: 90, busEst: true, phaseEst: true, top: 52, topEst: true, poles: 30, limits: { E: 26, D: 38, S: 52 },
 aliases: ['N90C', 'N90 C'], src: '官网 / 门店：72V32Ah；极速与电流按 N 系估算' },
 { id: 'n3_70', name: '九号 N3 70（2026）', series: 'N3', cls: '电轻摩', ebike: false, voltage: 60,
 platform: '60V 20Ah · 800W / 1900W · 轻摩', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 45, topEst: true, poles: 30, limits: { E: 22, D: 32, S: 45 },
 aliases: ['N3 70', 'N370', 'N3 70 2026'], src: '官网 / ZOL：N3 70 为 2026 轻摩，最高 45 km/h；电流估算' },
 { id: 'n3_110', name: '九号 N3 110 远征版', series: 'N3', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 50Ah 锂电 · 额定 2300W · 2027 款', ctrl: '鼹鼠控',
 bus: 40, phase: 120, busEst: true, phaseEst: true, top: 65, poles: 30, limits: { E: 30, D: 48, S: 65 },
 aliases: ['N3 110', 'N3110', 'N3 110 远征版', 'N390闪骑'], src: '网易 / 官宣：12 月 27 日发布，2.3kW、65 km/h、72V50Ah；电流估算' },
 { id: 'n1_70', name: '九号 N1 70', series: 'N', cls: '电轻摩', ebike: false, voltage: 60,
 platform: '60V 20Ah · 800W · 轻摩', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 45, topEst: true, poles: 30, limits: { E: 22, D: 32, S: 45 },
 aliases: ['N1 70', 'N170'], src: '官网：3799 元轻摩；极速与电流估算' },
 { id: 'n1_85', name: '九号 N1 85', series: 'N', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 平台 · 1200W 级 · 鼹鼠控体验', ctrl: '鼹鼠控',
 bus: 35, phase: 105, busEst: true, phaseEst: true, top: 55, topEst: true, poles: 30, limits: { E: 28, D: 42, S: 55 },
 aliases: ['N1 85', 'N185'], src: '百科·鼹鼠控：2026 年 N1 85 带电控体验；其余估算' },
 { id: 'q70c', name: '九号 Q70c', series: 'Q', cls: '电轻摩', ebike: false, voltage: 60,
 platform: '60V 20Ah · 800W · 轻摩', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 45, topEst: true, poles: 30, limits: { E: 22, D: 32, S: 45 },
 aliases: ['Q70C', 'Q70 C'], src: '官网：2999 元轻摩；极速与电流估算' },
 { id: 'q3_70', name: '九号 Q3 70', series: 'Q3', cls: '电轻摩', ebike: false, voltage: 60,
 platform: '60V 20Ah · 800W / 1900W · 轻摩', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 45, poles: 30, limits: { E: 22, D: 32, S: 45 },
 aliases: ['Q3 70', 'Q370'], src: 'IT之家 / 百科：Q3 70 60V20Ah、800W/1900W、45 km/h；电流估算' },
 { id: 'q5_85c', name: '九号 Q5 85c', series: 'Q5', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah · 1500W / 2600W · 10 寸', ctrl: '九号定制',
 bus: 35, phase: 105, busEst: true, phaseEst: true, top: 55, poles: 30, limits: { E: 26, D: 40, S: 55 },
 aliases: ['Q5 85C', 'Q585C'], src: '官网对比：Q5 85c 72V32Ah、1500W/2600W、55 km/h；电流估算' },
 { id: 'q5_95c', name: '九号 Q5 95c', series: 'Q5', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah · 1500W / 2600W · 10 寸', ctrl: '九号定制',
 bus: 40, phase: 120, busEst: true, phaseEst: true, top: 55, poles: 30, limits: { E: 28, D: 42, S: 55 },
 aliases: ['Q5 95C', 'Q595C'], src: '官网对比：Q5 95c 72V32Ah、1500W/2600W、55 km/h；电流估算' },
 { id: 'fz_mix', name: '九号 Fz MIX（老款）', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 13Ah · 400W / 1200W · L50 35A', ctrl: 'L50 电控',
 bus: 35, phase: 90, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 55, topText: '50–55 km/h', bus: 35, phase: 90, phaseEst: true },
 aliases: ['Fz MIX 2024', 'FZMIX2024'], src: '什么值得买：35A 控制器，解限速 50–55 km/h；相电流估算' },
 { id: 'fz1_60', name: '九号 Fz1 60', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 20Ah · 400W · 10 寸', ctrl: 'RideyFUN AIR',
 bus: 20, phase: 60, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 45, bus: 25, phase: 70, busEst: true, phaseEst: true },
 aliases: ['Fz1 60', 'FZ160'], src: '官网：Fz1 60 48V20Ah、400W；解限速与电流为同平台估算' },
 { id: 'fz2_90', name: '九号 Fz2 90', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 24Ah · 400W · 10 寸', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 48, bus: 28, phase: 80, busEst: true, phaseEst: true },
 aliases: ['Fz2 90', 'FZ290'], src: '官网：Fz2 90 新国标电自；解限速与电流为同平台估算' },
 { id: 'fz3_110', name: '九号 Fz3 110', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 30Ah · 400W · 10 寸', ctrl: 'RideyFUN',
 bus: 30, phase: 90, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 50, topText: '约 50 km/h（L50 控制器解码实测）', bus: 32, phase: 90, busEst: true, phaseEst: true },
 aliases: ['Fz3 110', 'FZ3110'], src: '官网：Fz3 110 48V30Ah、400W；解限速与电流估算' },
 { id: 'fz5_110', name: '九号 Fz5 110', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 30Ah · 400W · 12 寸 · L55', ctrl: 'L55 电控',
 bus: 30, phase: 90, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 58, topText: '约 55–58 km/h', bus: 35, phase: 105, busEst: true, phaseEst: true },
 aliases: ['Fz5 110', 'FZ5110'], src: '百科·九号Fz5：48V30Ah、400W、L55、25 km/h；解限速与电流估算' },
 { id: 'fz5_130', name: '九号 Fz5 130', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 30Ah · 400W · 围栏式车架', ctrl: 'L55 级电控',
 bus: 30, phase: 90, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 60, topText: '约 58–62 km/h（48V44Ah，双电并联更高）', bus: 35, phase: 105, busEst: true, phaseEst: true },
 aliases: ['Fz5 130', 'FZ5130'], src: '百科·九号Fz5：Fz5 130 围栏式车架、25 km/h；解限速与电流估算' },
 { id: 'mmax2_110p', name: '九号 机械师 MMAX2 110P', series: '机械师', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 30Ah · 400W / 峰值 2800W · 12 寸', ctrl: '鼹鼠控（放流 40A）',
 bus: 40, phase: 180, top: 25, poles: 30,
 unlock: { top: 80, topText: '48V54Ah 约 74；52V60Ah 实测 78–80；5280 锂电约 84', bus: 80, phase: 240, busEst: true, phaseEst: true, src: '实测：48V54Ah 平路 74；52V60Ah 原厂电机原厂控软解 78–80 km/h（峰值约 6.4kW）；相电流估算' },
 aliases: ['MMAX2 110P', 'MMAX2110P', '机械师二代', '机械师2'], src: '什么值得买/摩托范：额定放流 40A、实测解限速约 70 km/h；相电流按 E180 级估算' },
 { id: 'bmax90', name: '九号 Bmax90', series: 'B', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 24Ah · 400W', ctrl: '九号定制',
 bus: 30, phase: 75, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 47, bus: 30, phase: 75, busEst: true, phaseEst: true },
 aliases: ['Bmax90', 'BMAX 90', 'BMAX90'], src: '什么值得买车主：素车解限速极速 47 km/h；电流按 30A 级估算' },
 { id: 'c90', name: '九号 C90', series: 'C', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 25Ah · 400W', ctrl: '九号定制',
 bus: 30, phase: 90, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 55, bus: 30, phase: 90, busEst: true, phaseEst: true },
 aliases: ['C90'], src: '公开资料：48V25Ah；解限速约 55 km/h；估算' },
 { id: 'a2z_90', name: '九号 A2z 90', series: 'A', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 24Ah · 400W', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 45, bus: 28, phase: 75, busEst: true, phaseEst: true },
 aliases: ['A2z 90', 'A2Z90'], src: '九号电自 A2z 系列；解限速与电流估算' },
 { id: 'vz_mix', name: '九号 Vz MIX', series: 'V', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 平台 · 400W', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 45, bus: 25, phase: 70, busEst: true, phaseEst: true },
 aliases: ['Vz MIX', 'VZMIX'], src: '九号电自 V 系；解限速与电流估算' },
 { id: 'qz1_60', name: '九号 Qz1 60', series: 'Qz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 20Ah · 400W · 10 寸', ctrl: '九号定制',
 bus: 20, phase: 60, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 45, bus: 25, phase: 70, busEst: true, phaseEst: true },
 aliases: ['Qz1 60', 'QZ160'], src: 'IT之家：Qz1 60 48V20Ah、400W、25 km/h；解限速与电流估算' },
 { id: 'qz3_30', name: '九号 Qz3 30', series: 'Qz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 12Ah · 400W', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 45, bus: 25, phase: 75, busEst: true, phaseEst: true },
 aliases: ['Qz3 30', 'QZ330'], src: '九号 Qz3 电自；解限速与电流估算' }
 ];
 RAW = RAW.concat(EXTRA);

 var MODELS = RAW.map(function (m) {
 var o = {};
 for (var k in m) { if (Object.prototype.hasOwnProperty.call(m, k)) { o[k] = m[k]; } }
 if (o.ebike && UNLOCK2[o.id]) { o.unlock = UNLOCK2[o.id]; }
 if (!o.unlock && UNLOCK[o.id]) { o.unlock = UNLOCK[o.id]; }
 o.topEst = !!o.topEst;
 o.busEst = !!o.busEst;
 o.phaseEst = !!o.phaseEst;
 o.poles = o.poles || 30;
 o._normAliases = (o.aliases || []).map(norm).filter(function (a) { return a.length >= 3; });
 // 电自必须有「解除限速后」参考值；缺失时按同平台 48V 电自常见水平给保守估算（标估算）
 if (o.ebike && !o.unlock) {
 o.unlock = {
 top: 62, topText: '换 72V 高倍率电池约 60–65 km/h（同平台估算）', bus: r5(o.bus * 1.5), phase: r5(o.phase * 1.4),
 busEst: true, phaseEst: true,
 src: '同平台 400W 电自 + 换 72V 高倍率锂电估算（约 60–65 km/h，放流按原厂控上限 +50%），非实测'
 };
 }
 // 控制器最高放电（母线/相线封顶）：实车确认的控制器铭牌/硬上限写 capBus/capPhase；
 // 未单独标注的车型按「原厂与解限参考中较大值」作为控制器最高放电（不再凭空 +30% 给超规格预设）
 var bBus = Math.max(o.bus, (o.unlock && o.unlock.bus) || 0);
 var bPh = Math.max(o.phase, (o.unlock && o.unlock.phase) || 0);
 o.capBus = (typeof o.capBus === 'number' && o.capBus > 0) ? o.capBus : bBus;
 o.capPhase = (typeof o.capPhase === 'number' && o.capPhase > 0) ? o.capPhase : bPh;
 o.hard = { bus: Math.min(r5(bBus * 1.3), o.capBus), phase: Math.min(r5(bPh * 1.3), o.capPhase) };
 return o;
 });

 // 别名按长度倒序匹配，保证「E300P MK2」优先于「E300P」、「F90M」优先于「F90」
 var ALIAS_CANDS = [];
 MODELS.forEach(function (m) {
 m._normAliases.forEach(function (a) { ALIAS_CANDS.push({ model: m, alias: a, raw: m.aliases[0] || a }); });
 });
 ALIAS_CANDS.sort(function (a, b) { return b.alias.length - a.alias.length; });

 // 从 BLE 广播名 / SN 里尝试识别车型
 function identify(sn, name) {
 var hay = norm(String(name || '') + ' ' + String(sn || ''));
 if (!hay) { return null; }
 for (var j = 0; j < ALIAS_CANDS.length; j++) {
 if (hay === ALIAS_CANDS[j].alias) {
 return { model: ALIAS_CANDS[j].model, basis: '完全匹配「' + ALIAS_CANDS[j].raw + '」' };
 }
 }
 for (var i = 0; i < ALIAS_CANDS.length; i++) {
 var c = ALIAS_CANDS[i];
 if (hay.indexOf(c.alias) >= 0) {
 var where = norm(name || '').indexOf(c.alias) >= 0 ? '广播名/设备名' : 'SN';
 return { model: c.model, basis: where + '含「' + c.raw + '」' };
 }
 }
 return null;
 }

 // ---------------------------------------------------------------
 // 档位分配（参考）：按原厂总限流/极速推算 E/D/S
 // ---------------------------------------------------------------
 function stockOf(m) {
 var bus = m.bus, ph = m.phase, top = m.top;
 var lE, lD, lS;
 if (m.ebike) { lE = lD = lS = 25; }
 else if (m.limits) { lE = m.limits.E; lD = m.limits.D; lS = m.limits.S; }
 else { lE = r1(top * 0.48); lD = r1(top * 0.74); lS = top; }

 var out = {};
 var gearTable = [['E', 0.55, 0.65], ['D', 0.75, 0.82], ['S', 1.0, 1.0]];
 gearTable.forEach(function (t) {
 var g = t[0];
 out['maxPhase_' + g] = r5(ph * t[2]);
 out['busCont_' + g] = r5(bus * t[1]);
 out['ebrake_' + g] = r5(ph * (g === 'E' ? 0.08 : (g === 'D' ? 0.20 : 0.15)));
 out['coast_' + g] = g === 'D' ? 0 : r5(ph * (g === 'E' ? 0.15 : 0.12));
 out['regenLimit_' + g] = r5(bus * (g === 'E' ? 0.30 : (g === 'D' ? 0.35 : 0.50)));
 });
 out.nitro = r5(bus * 1.1);
 // 实车限流寄存器 DIS 0x01/0xA6：原厂 = 该车型原厂总限流；解限后按对应总流走
 out.disLimit = r5(bus);
 out.fwBase = r5(ph * 0.22);
 out.fwLow = r5(ph * 0.32);
 out.poles = m.poles || 30;
 out.limitE = lE; out.limitD = lD; out.limitS = lS;
 return out;
 }

 var LEVELS = [
 { id: 'stock', label: '原厂电流', desc: '按该车型原厂限流换算的档位分配（电自 25 km/h）' },
 { id: 'unlocked', label: '解除限速后', desc: '前提：原厂控制器 + 原厂电机 + 换高倍率/高压锂电（非原厂 48V 电池）。电自：按换电池后网络实测极速与放流；电摩：放开档位限速' },
 { id: 'balanced', label: '均衡电流', desc: '解除限速后基准上：母线/相电流 +12%，弱磁 +20%，限速 +6%' },
 { id: 'aggressive', label: '激励电流', desc: '解除限速后基准上：母线/相电流 +25%，弱磁 +40%，限速 +12%，封顶 +30%' }
 ];
 var LEVEL_MAP = { stock: LEVELS[0], unlocked: LEVELS[1], balanced: LEVELS[2], aggressive: LEVELS[3] };

 function clampToParam(id, v) {
 var XP = global.XCParams;
 var p = XP && XP.byId ? XP.byId[id] : null;
 if (!p) { return v; }
 v = clamp(v, p.min, p.max);
 var m = Math.pow(10, p.dec);
 return Math.round(v * m) / m;
 }

 // 生成某车型某档预设的「建议值表」（只包含档位电流、限速、弱磁、氮气、极对数）
 function baseStock(m, level) {
 var u = m.unlock || {};
 var unlocked = level !== 'stock';
 return stockOf({
 bus: unlocked ? (u.bus || m.bus) : m.bus,
 phase: unlocked ? (u.phase || m.phase) : m.phase,
 top: unlocked ? (u.top || m.top) : m.top,
 poles: m.poles,
 ebike: !unlocked && m.ebike,
 limits: unlocked ? null : m.limits
 });
 }

 function buildPreset(m, level) {
 var lv = LEVEL_MAP[level] || LEVEL_MAP.stock;
 var unlocked = level !== 'stock';
 var u = m.unlock || {};
 var baseBus = unlocked ? (u.bus || m.bus) : m.bus;
 var basePhase = unlocked ? (u.phase || m.phase) : m.phase;
 var baseTop = unlocked ? (u.top || m.top) : m.top;
 var s = baseStock(m, level);
 var out = {};
 var id;
 for (id in s) { if (Object.prototype.hasOwnProperty.call(s, id)) { out[id] = s[id]; } }
 if (unlocked) { out.limitE = out.limitD = out.limitS = baseTop; }
 if (level === 'balanced' || level === 'aggressive') {
 var sb = level === 'balanced' ? 1.12 : 1.25;
 var sl = level === 'balanced' ? 1.06 : 1.12;
 var fwB = level === 'balanced' ? 1.20 : 1.40;
 var fwL = level === 'balanced' ? 1.15 : 1.30;
 var nt = level === 'balanced' ? 1.22 : 1.35;
 ['E', 'D', 'S'].forEach(function (g) {
 out['busCont_' + g] = Math.min(m.hard.bus, r5(s['busCont_' + g] * sb));
 out['maxPhase_' + g] = Math.min(m.hard.phase, r5(s['maxPhase_' + g] * sb));
 out['limit' + g] = Math.min(170, r1(baseTop * sl));
 });
 out.fwBase = r5(s.fwBase * fwB);
 out.fwLow = r5(s.fwLow * fwL);
 out.nitro = Math.min(r5(baseBus * 1.4), r5(baseBus * nt));
 out.disLimit = Math.min(m.hard.bus, r5(s.disLimit * sb));
 }
 for (id in out) { if (Object.prototype.hasOwnProperty.call(out, id)) { out[id] = clampToParam(id, out[id]); } }
 // 控制器最高放电封顶：母线/回收类 ≤ hard.bus，相线/电刹类 ≤ hard.phase（原厂控规格不可超）
 for (id in out) {
 if (!Object.prototype.hasOwnProperty.call(out, id)) { continue; }
 if (/^busCont_|^regenLimit_|^disLimit$|^nitro$/.test(id)) { out[id] = Math.min(out[id], m.hard.bus); }
 else if (/^maxPhase_|^ebrake_|^coast_/.test(id)) { out[id] = Math.min(out[id], m.hard.phase); }
 }
 return {
 model: m, level: lv.id, label: lv.label, desc: lv.desc,
 values: out, hard: m.hard
 };
 }

 var byId = {};
 MODELS.forEach(function (m) { byId[m.id] = m; });

 global.XCModels = {
 list: MODELS,
 byId: byId,
 identify: identify,
 stockOf: stockOf,
 buildPreset: buildPreset,
 LEVELS: LEVELS,
 LEVEL_MAP: LEVEL_MAP,
 LEVEL_KEYS: ['stock', 'unlocked', 'balanced', 'aggressive']
 };
})(typeof window !== 'undefined' ? window : this);
"""#

    static let protocolJs: String = #"""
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
      var total = payloadLen + 13;
      if (this.buffer.length < total) { return; }
      var raw = this.buffer.slice(0, total);
      this.buffer = this.buffer.subarray(total);
      this._handleRawFrame(raw);
    }
  };

  NinebotSession.prototype._handleRawFrame = function (raw) {
    var obj;
    try {
      if (!this.crypto) { return; }
      if (this.crypto.authKey) {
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
  // 0x70 诊断命令（NinebotDebug 实车验证）：帧经 Encryption2 加密发送，应答也是加密帧
  NinebotSession.prototype.readDiag = async function (index, timeoutMs) {
    var wait = this.waitFor(function (o) {
      return o.kind === 'enc' && o.plain && o.plain.length >= 8 &&
        o.plain[3] === 0x01 && o.plain[4] === 0x3e && o.plain[5] === 0x71 &&
        o.plain[6] === (index & 255);
    }, timeoutMs || 240, '诊断 0x' + index.toString(16));
    await this._sendEncrypted(mkFrame(0x01, 0x70, index, []));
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
"""#

    static let appJs: String = #"""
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
  function hexUp(n, w) { return ('0000' + (Number(n) || 0).toString(16).toUpperCase()).slice(-(w || 2)); }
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
  var APP_VERSION = '1.7.4';
  // GitHub 仓库：改成你真实的「用户名/仓库名」
  var GH_REPO = 'bott01010/NinebotTuner';
  // GitHub Releases 更新检查 API（返回 JSON，可精确比对版本）
  var UPDATE_URL = 'https://api.github.com/repos/' + GH_REPO + '/releases/latest';
  // 下载线路：GitHub 直连 + 加速镜像（国内下载慢时可切换）
  var GH_PROXIES = [
    { name: 'GitHub 直连', host: '' },
    { name: 'gh-proxy 加速', host: 'https://gh-proxy.com/' },
    { name: 'tbap 加速', host: 'https://github.tbap.top/' }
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
    monitorTab: 'model',     // 监控页子标签：model=车型识别与电流推荐 | sample=电机采样 | carctl=车控（小陈同款）
    carctl: { volt: null, soc: null, cur: null }, // 车控面板读数：0x01/0xB1 电压、0xB5 电量、0xA6 放流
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
  // 实车寄存器项（p.real = { board, reg, len }，如 板 0x01 DIS / 0xA6 母线限流）
  // 与旧的顺序映射（板 0x20 / 0x0200+，参考预设）分开：读写都走真实板号/寄存器
  // ============================================================
  function realParams() {
    return XP.params.filter(function (p) { return !!p.real; });
  }
  async function readRealParam(s, p, timeout) {
    var r = await s.readReg(p.real.board, p.real.reg, p.real.len || 2, timeout || 700);
    return XP.rawToVal(p, r.value);
  }
  // 0xA6 原值备份（与「车控」「逆向探测 ⑦⑧」共用同一个 key，任一处写入另一处都能恢复）
  function loadA6Backup() {
    try { return JSON.parse(localStorage.getItem('xc.a6backup') || 'null'); } catch (e) { return null; }
  }
  function saveA6Backup(val) {
    try { localStorage.setItem('xc.a6backup', JSON.stringify({ val: val, t: Date.now() })); } catch (e) { }
  }
  // 板 0x02 寄存器原值备份（限速页 / ⑥ / 旧 ⑨ 共用）
  function b2BkLoad() {
    try { return JSON.parse(localStorage.getItem('xc.b2backup') || '{}') || {}; } catch (e) { return {}; }
  }
  function b2BkSave(o) {
    try { localStorage.setItem('xc.b2backup', JSON.stringify(o)); } catch (e) { }
  }
  // 其它入口（车控 / ⑦ / ⑧）直接写了 0xA6 后，把参数页「母线限流」同步成读回值
  function syncDisParam(v, markSynced) {
    var p = XP.byId.disLimit;
    if (!p || typeof v !== 'number' || !isFinite(v)) { return; }
    var val = roundTo(clamp(v, p.min, p.max), p.dec);
    state.values[p.id] = val;
    saveValues();
    if (markSynced) { state.synced = state.synced || {}; state.synced[p.id] = val; }
    updateRow(p.id);
    refreshSync();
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
    { key: 'gear', k: '当前档位', u: '', d: 0 },
    { key: 'limitI', k: '限流 0xA6', u: 'A', d: 0 }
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
      if (state.liveFrom === 'ble') { return '数据来源：<b>实车读取</b> · DIS 0x01（含限流 0xA6）+ 控制器 0x02（功率/电压单点标定）'; }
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
    var hintEl = $('#liveWinHint');
    if (hintEl) {
      if (state.mode !== 'ble' || !state.session || !state.session.paired) { hintEl.textContent = '未连接车辆 · 连接后自动刷新'; }
      else if (state.liveFrom === 'ble') { hintEl.textContent = '实车读取中 · 约每 1.4 秒自动刷新（DIS 0x01 + 控制器 0x02）'; }
      else if (state.liveFrom === 'sim') { hintEl.textContent = '车端未返回实时数据，暂时无法显示'; }
      else { hintEl.textContent = '正在读取实时数据…'; }
    }
  }

  // ---------- 车控（小陈同款）：读电压/电量/放流 + 0xA6 电流调节滑块 ----------
  function renderCarCtlCard(card) {
    card.innerHTML = '';
    var cc = state.carctl || (state.carctl = { volt: null, soc: null, cur: null });
    function isConn() { return state.mode === 'ble' && state.session && state.session.paired; }
    function fmt(v, d, suffix) {
      return (typeof v === 'number' && isFinite(v)) ? v.toFixed(d) + suffix : '--';
    }
    card.appendChild(el('p', { class: 'sub', style: 'margin:0 0 8px',
      text: '按小陈 App「九号车控」的读法：板 0x01 的 0xB1 电压、0xB5 电量、0xA6 放流（电流/限流）。点按钮直接读；下面滑块可改 0xA6，松手后需点一次确认才写。' }));

    var voltEl, socEl, curEl;
    var grid = el('div', { class: 'tiles c3' });
    function mkTile(k, txt) {
      var num = el('span', { class: 'num', text: txt });
      grid.appendChild(el('div', { class: 'tile live-tile' },
        el('div', { class: 'k', text: k }),
        el('div', { class: 'v' }, num)));
      return num;
    }
    voltEl = mkTile('电池电压', fmt(cc.volt, 2, ' V'));
    socEl = mkTile('当前电量', fmt(cc.soc, 0, ' %'));
    curEl = mkTile('放电电流', fmt(cc.cur, 0, ' A'));
    card.appendChild(grid);

    var msgEl = el('div', { style: 'margin-top:8px;font-family:monospace;font-size:11px;line-height:1.6;white-space:pre-wrap;color:var(--ok);min-height:18px' });
    function say(t) { msgEl.textContent = t; }

    async function readReg1(reg) {
      if (!isConn()) { toast('请先连接车辆并完成认证'); return null; }
      try {
        var r = await state.session.readReg(1, reg, 2, 700);
        return r.value;
      } catch (e) {
        say('读 板0x01/0x' + ('0' + reg.toString(16).toUpperCase()).slice(-2) + ' 失败：' + e.message);
        return null;
      }
    }
    async function readVolt() {
      var v = await readReg1(0xb1);
      if (v === null) { return; }
      cc.volt = v / 100; voltEl.textContent = fmt(cc.volt, 2, ' V');
      say('读 0x01/0xB1 = ' + v + ' → ' + cc.volt.toFixed(2) + ' V');
    }
    async function readSoc() {
      var v = await readReg1(0xb5);
      if (v === null) { return; }
      cc.soc = v; socEl.textContent = fmt(cc.soc, 0, ' %');
      say('读 0x01/0xB5 = ' + v + ' → ' + cc.soc + ' %');
    }
    async function readCur() {
      var v = await readReg1(0xa6);
      if (v === null) { return; }
      cc.cur = v; curEl.textContent = fmt(cc.cur, 0, ' A');
      say('读 0x01/0xA6 = ' + v + ' → ' + cc.cur + ' A');
      syncSlider();
    }
    card.appendChild(el('div', { class: 'field', style: 'margin-top:8px;flex-wrap:wrap' },
      el('button', { class: 'btn', type: 'button', text: '读电压', onclick: readVolt }),
      el('button', { class: 'btn', type: 'button', text: '读电量', onclick: readSoc }),
      el('button', { class: 'btn', type: 'button', text: '读放流', onclick: readCur }),
      el('button', { class: 'btn primary', type: 'button', text: '一键读全部', onclick: async function () { await readVolt(); await readSoc(); await readCur(); } })
    ));

    card.appendChild(el('div', { class: 'set-label', style: 'margin-top:12px', text: '电流调节（板 0x01 / 0xA6，小陈同款 40–120A 松手发送）' }));
    var curBig = el('div', { style: 'font-size:30px;font-weight:300;line-height:1.2', text: (typeof cc.cur === 'number' ? cc.cur : 40) + ' A' });
    var slider = el('input', { type: 'range', min: '40', max: '120', step: '1', value: String(clamp(typeof cc.cur === 'number' ? cc.cur : 40, 40, 120)), style: 'width:100%;margin-top:8px' });
    function syncSlider() {
      var v = clamp(typeof cc.cur === 'number' ? cc.cur : 40, 40, 120);
      slider.value = String(v);
      curBig.textContent = v + ' A';
    }
    slider.addEventListener('input', function () { curBig.textContent = slider.value + ' A'; });
    var cfm = el('div', { style: 'display:none;margin-top:8px;padding:8px 10px;border:1px solid var(--warn);border-radius:10px;font-size:12px;line-height:1.55;color:var(--text);background:var(--card-2)' });
    function hideCfm() { cfm.style.display = 'none'; cfm.innerHTML = ''; }
    function askSend(orig, nv) {
      cfm.style.display = 'block';
      cfm.innerHTML = '<b>⚠ 即将写入 板 0x01 / 0xA6</b><br>电流 / 限流：<b>' + orig + ' A → ' + nv + ' A</b>' +
        (nv > 120 ? '（超 120A 车端可能无回包）' : '') + '<br>· 原值会先备份到本机，可点「恢复原值」写回<br>· 请只在封闭场地、车辆静止时操作' +
        '<div class="field" style="margin-top:8px;flex-wrap:wrap">' +
        '<button class="btn primary" type="button" id="carCtlSend">确认发送</button>' +
        '<button class="btn" type="button" id="carCtlCancel">取消</button></div>';
      $('#carCtlSend', cfm).addEventListener('click', function () { hideCfm(); doWriteA6(orig, nv); });
      $('#carCtlCancel', cfm).addEventListener('click', function () { hideCfm(); syncSlider(); say('已取消，未写入'); });
    }
    async function doWriteA6(orig, nv) {
      if (!isConn()) { toast('连接已断开，请重新连接车辆'); return; }
      var sv = state.session;
      try {
        if (!localStorage.getItem('xc.a6backup')) { localStorage.setItem('xc.a6backup', JSON.stringify({ val: orig, t: Date.now() })); }
      } catch (e) { }
      say('写入中…');
      var msg = '【写入】板 0x01 / 0xA6：' + orig + ' → ' + nv + ' A\n';
      try {
        var wr = await sv.writeReg(1, 0xa6, nv, 2, 900);
        msg += '写应答 status=' + wr.status + (wr.status === 0 || wr.status === 1 ? '（车端已确认）' : '（非 0/1，可能被拒绝）') + '\n';
      } catch (e) {
        msg += '写应答无回执（' + e.message + '）——以读回为准\n';
      }
      await sleepMs(250);
      try {
        var rb = await sv.readReg(1, 0xa6, 2, 700);
        cc.cur = rb.value; curEl.textContent = fmt(cc.cur, 0, ' A');
        syncDisParam(rb.value, rb.value === nv);
        if (rb.value === nv) { msg += '读回 = ' + rb.value + ' A  ✔ 写入生效'; }
        else if (rb.value === orig) { msg += '读回 = ' + rb.value + ' A  ✘ 仍是原值（未生效或被拒绝）'; }
        else { msg += '读回 = ' + rb.value + ' A  ⚠ 与新旧值都不同'; }
      } catch (e2) {
        msg += '读回失败：' + e2.message;
      }
      say(msg);
      syncSlider();
      pushLog('车控 0xA6 写入：' + orig + ' → ' + nv + '，' + (msg.indexOf('✔') >= 0 ? '读回一致' : '读回未确认'));
      toast(msg.indexOf('✔') >= 0 ? '写入生效，读回一致' : '读回未确认，请看结果文字', 3200);
    }
    slider.addEventListener('change', function () {
      var nv = Number(slider.value);
      if (!isConn()) { toast('请先连接车辆并完成认证'); syncSlider(); return; }
      if (typeof cc.cur !== 'number') { toast('请先点「读放流」或「一键读全部」读出当前值'); syncSlider(); return; }
      if (nv === cc.cur) { say('滑块值 ' + nv + ' A 与车上当前值相同，未发送'); return; }
      if (Math.abs(nv - cc.cur) > 120) { toast('改动过大，已还原'); syncSlider(); return; }
      askSend(cc.cur, nv);
    });
    async function restoreA6() {
      if (!isConn()) { toast('请先连接车辆并完成认证'); return; }
      var bk = null;
      try { bk = JSON.parse(localStorage.getItem('xc.a6backup') || 'null'); } catch (e) { bk = null; }
      if (!bk || typeof bk.val !== 'number') { toast('本机没有 0xA6 的备份（要先写入一次才会备份）'); return; }
      var want = bk.val;
      say('恢复原值中…');
      var msg = '【恢复原值】板 0x01 / 0xA6 ← ' + want + ' A\n';
      try { await state.session.writeReg(1, 0xa6, want, 2, 900); } catch (e) { msg += '写应答无回执（以读回为准）\n'; }
      await sleepMs(280);
      try {
        var rb = await state.session.readReg(1, 0xa6, 2, 700);
        cc.cur = rb.value; curEl.textContent = fmt(cc.cur, 0, ' A');
        syncDisParam(rb.value, rb.value === want);
        if (rb.value === want) { msg += '读回 = ' + rb.value + ' A  ✔ 已恢复'; try { localStorage.removeItem('xc.a6backup'); } catch (e) { } }
        else { msg += '读回 = ' + rb.value + ' A  ✘ 未恢复'; }
      } catch (e2) {
        msg += '读回失败：' + e2.message;
      }
      say(msg); syncSlider();
      pushLog('车控 0xA6 恢复原值：' + want + '，' + (msg.indexOf('✔') >= 0 ? '成功' : '未确认'));
      toast(msg.indexOf('✔') >= 0 ? '已恢复原值' : '恢复未确认，请看结果文字', 3200);
    }

    card.appendChild(curBig);
    card.appendChild(slider);
    card.appendChild(el('div', { style: 'display:flex;justify-content:space-between;font-size:10px;color:var(--text-3)' },
      el('span', { text: '40 A' }), el('span', { text: '120 A' })));
    card.appendChild(el('div', { class: 'field', style: 'margin-top:8px;flex-wrap:wrap' },
      el('button', { class: 'btn primary', type: 'button', text: '检测当前电流', onclick: readCur }),
      el('button', { class: 'btn outline', type: 'button', text: '恢复原值', onclick: restoreA6 })
    ));
    card.appendChild(cfm);
    card.appendChild(msgEl);
    card.appendChild(el('p', { class: 'sub', style: 'margin:8px 0 0', text: '小陈里滑块是「松手自动发送」，这里为安全保留一次「确认发送」；写入前自动备份原值，写后立刻读回。写完请断电重启，再回来点「检测当前电流」看是否保存。' }));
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
        ' · 控制器最高放电（预设封顶）：母线 ' + m.hard.bus + ' A / 相 ' + m.hard.phase + ' A'));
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
      '套用后点底部「写入 Flash*」：目前只有「母线限流（DIS 0x01/0xA6）」会真正写入车辆并读回校验；其余项为参考预设（暂无实车寄存器），不会写入车辆。';
    var go = await confirmDialog('套用「' + pre.label + '」预设', body, '确认套用', '取消');
    if (!go) { return; }
    ch.forEach(function (c) { setParam(c.id, c.to); });
    saveValues();
    pushLog('已套用车型预设：' + m.name + ' · ' + pre.label + '（' + ch.length + ' 项改动）', 'ok');
    renderSection('model');
    refreshSync();
    toast('已套用「' + pre.label + '」' + ch.length + ' 项改动：点「写入 Flash*」写入实车限流（DIS 0x01/0xA6），其余项仅本机参考', 4200);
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
    if (id === 'carctl') { renderCarCtlCard(card); return; }
    if (id === 'model') { renderModelCard(card); return; }
    if (id === 'gear') { renderGearCard(card); return; }
    if (id === 'throttle') { renderThrottleCard(card); return; }
    if (id === 'battery') { renderBatteryCard(card); return; }
    if (id === 'regen') { renderRegenCard(card); return; }
    if (id === 'speed') { renderSpeedCard(card); return; }
    if (id === 'dis') { renderDisCard(card); return; }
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

  // ---------- 第 1 页：监控（只剩车型信息；车控页已移除） ----------
  function renderMonitorPage(content) {
    var id = 'model';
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

  // 参数页「电流 / 限速」顶部：车辆实时数据窗口（电量 / 电压 / 电流 / 功率 / 车速）
  // 数据由后台实时轮询（DIS 0x01 + 控制器 0x02）写入 state.live，再经 updateLiveTiles 刷新
  function buildLiveWindow() {
    var wrap = el('div', { class: 'live-window', style: 'margin:0 0 12px' });
    var head = el('div', { style: 'display:flex;align-items:center;gap:8px;margin-bottom:8px' },
      el('b', { style: 'font-size:13px', text: '车辆实时数据' }),
      el('span', { id: 'liveWinState', class: 'sub', style: 'margin-left:auto;font-size:11px', text: '' })
    );
    wrap.appendChild(head);

    var grid = el('div', { class: 'tiles c3', style: 'grid-template-columns:repeat(3,1fr)' });
    var defs = [
      { key: 'soc', k: '电量', u: '%' },
      { key: 'volt', k: '电压', u: 'V' },
      { key: 'busI', k: '电流', u: 'A' },
      { key: 'power', k: '功率', u: 'W' },
      { key: 'speed', k: '车速', u: 'km/h' }
    ];
    state.liveTileEls = state.liveTileEls || {};
    defs.forEach(function (d) {
      var v = el('span', { class: 'num', text: '--' });
      var tile = el('div', { class: 'tile live-tile' },
        el('div', { class: 'k', text: d.k }),
        el('div', { class: 'v' }, v, el('small', { text: ' ' + d.u }))
      );
      state.liveTileEls[d.key] = { val: v, tile: tile };
      grid.appendChild(tile);
    });
    wrap.appendChild(grid);

    var status = el('div', { id: 'liveWinHint', class: 'sub', style: 'margin:8px 0 0;font-size:11px' });
    function hint() {
      if (state.mode !== 'ble' || !state.session || !state.session.paired) { status.textContent = '未连接车辆 · 连接后自动刷新'; return; }
      if (state.liveFrom === 'ble') { status.textContent = '实车读取中 · 约每 1.4 秒自动刷新（DIS 0x01 + 控制器 0x02）'; return; }
      if (state.liveFrom === 'sim') { status.textContent = '车端未返回实时数据，暂时无法显示'; return; }
      status.textContent = '正在读取实时数据…';
    }
    hint();
    wrap.appendChild(status);

    wrap.appendChild(el('div', { class: 'field', style: 'margin-top:8px' },
      el('button', { class: 'btn', type: 'button', text: '立即刷新', onclick: async function () {
        if (state.mode !== 'ble' || !state.session || !state.session.paired) { toast('请先连接车辆并完成认证'); return; }
        await pollLiveOnce();
        hint();
      } })
    ));
    return wrap;
  }

  // 限流 DIS 分区：实时数据窗口 + 母线限流滑杆
  function renderDisCard(card) {
    card.innerHTML = '';
    card.appendChild(buildLiveWindow());
    var p = XP.byId.disLimit;
    if (p) { card.appendChild(createRow(p)); }
    updateLiveTiles();
  }

  // ============================================================
  // 控制器限速（板 0x02）—— 参照 N 系三层限速方案（自第三方工具截图整理，待实车逐项确认）
  // 0x09 固件绝对上限（只读）→ 0x31 档位最高速（15–140，可写）→ 0x53 限速锁（可写）
  // 车辆参数：0x48 额定最高速 ×0.1、0x93 限速（整数 km/h）
  // 写入前备份原值到 xc.b2backup（与 ⑥ 共用）→ 写 → 读回校验；可一键恢复
  // ============================================================
  var SPEED_REGS = [
    { reg: 0x09, name: '固件绝对上限', unit: 'km/h', dec: 0, ro: true, hint: '只读：固件写死的绝对上限，写它无效' },
    { reg: 0x31, name: '档位最高速', unit: 'km/h', dec: 0, min: 15, max: 140, hint: '可写：档位最高速（整数 15–140 km/h）' },
    { reg: 0x53, name: '限速锁', unit: '', dec: 0, hint: '可写：限速锁（常见 0/1）；若读到大数（如 13412）更像轮周长，本车此地址含义待确认，别乱写' },
    { reg: 0x48, name: '额定最高速', unit: 'km/h', dec: 1, hint: '可写：×0.1 存储（52.0 km/h → 原始 520）' },
    { reg: 0x93, name: '限速', unit: 'km/h', dec: 0, hint: '可写：总限速，整数 km/h（第三方工具示例 65）' }
  ];
  var speedCache = {};
  function renderSpeedCard(card) {
    card.innerHTML = '';
    var conn = state.mode === 'ble' && state.session && state.session.paired;
    function h2(x) { return ('0' + (x & 0xff).toString(16).toUpperCase()).slice(-2); }
    function disp(def, raw) {
      if (typeof raw !== 'number') { return '—'; }
      return def.dec > 0 ? String(roundTo(raw / Math.pow(10, def.dec), def.dec)) : String(raw);
    }
    var outEl = el('div', { id: 'speedOut', style: 'margin-top:6px;font-family:monospace;font-size:11px;line-height:1.55;white-space:pre-wrap;color:var(--text-2);min-height:18px' });
    card.appendChild(el('p', { class: 'sub', style: 'margin:0 0 6px;font-size:11px;line-height:1.5',
      text: '三层限速：0x09 固件绝对上限（只读）→ 0x31 档位最高速（15–140）→ 0x53 限速锁；另 0x48 额定最高速(×0.1)、0x93 限速(整数 km/h)。写入前自动备份原值（xc.b2backup，与⑥共用），写后读回校验；改完断电重启生效。' }));
    var rowsOut = el('div', { id: 'speedRows' });
    card.appendChild(rowsOut);
    card.appendChild(outEl);
    var refs = {};
    function setVal(def, raw) {
      speedCache[def.reg] = (typeof raw === 'number') ? raw : null;
      var r = refs[def.reg]; if (!r) { return; }
      r.val.textContent = typeof raw === 'number' ? (disp(def, raw) + (def.unit ? ' ' + def.unit : '')) : '无应答';
    }
    SPEED_REGS.forEach(function (def) {
      var valEl = el('span', { style: 'font-family:monospace;font-weight:700', text: conn ? '读取中…' : '未连接' });
      var rowMain = el('div', { style: 'display:flex;align-items:center;gap:6px;flex-wrap:wrap' },
        el('b', { text: '0x' + h2(def.reg) + ' · ' + def.name }),
        el('span', { style: 'margin-left:auto;font-size:12px' }, el('span', { class: 'sub', text: '当前 ' }), valEl)
      );
      var wrap = el('div', { style: 'padding:7px 9px;margin-bottom:6px;border:1px solid var(--line);border-radius:10px;background:var(--card-2)' },
        rowMain,
        el('div', { class: 'sub', style: 'margin:3px 0 0;font-size:11px;line-height:1.45', text: def.hint })
      );
      if (!def.ro) {
        var inp = el('input', { type: 'text', inputmode: def.dec > 0 ? 'decimal' : 'numeric', placeholder: '输入新值', style: 'width:110px' });
        var btn = el('button', { class: 'btn primary', type: 'button', text: '写入并读回', style: 'flex:1' });
        btn.addEventListener('click', function () { askWrite(def, inp); });
        wrap.appendChild(el('div', { class: 'field', style: 'margin-top:6px;flex-wrap:wrap' }, inp, btn));
        refs[def.reg] = { val: valEl, inp: inp };
      } else { refs[def.reg] = { val: valEl }; }
      rowsOut.appendChild(wrap);
    });
    card.appendChild(el('div', { class: 'field', style: 'margin-top:4px;flex-wrap:wrap' },
      el('button', { class: 'btn', type: 'button', text: '读取全部（0x02）', style: 'flex:1', onclick: readSpeedAll }),
      el('button', { class: 'btn outline', type: 'button', text: '恢复本页备份原值', style: 'flex:1', onclick: restoreBak })
    ));

    async function readSpeedAll() {
      var sv = state.session;
      if (!sv || !sv.paired) {
        outEl.textContent = '未连接车辆：先点顶部「连接车辆」完成认证，再点「读取全部（0x02）」';
        SPEED_REGS.forEach(function (d) { refs[d.reg].val.textContent = '未连接'; });
        return;
      }
      outEl.textContent = '读取板 0x02 寄存器中…';
      var got = [];
      for (var i = 0; i < SPEED_REGS.length; i++) {
        var def = SPEED_REGS[i], raw = null;
        try { var r = await sv.readReg(2, def.reg, 2, 700); raw = r.value; } catch (e) { raw = null; }
        setVal(def, raw);
        got.push('0x' + h2(def.reg) + '=' + (typeof raw === 'number' ? disp(def, raw) : '无应答'));
      }
      outEl.textContent = '读数：' + got.join('  ');
      pushLog('控制器限速读取：' + got.join('，'));
    }
    async function doWrite(def, raw) {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var cur = speedCache[def.reg];
      var bk = b2BkLoad();
      if (typeof cur === 'number' && bk[def.reg] === undefined) { bk[def.reg] = cur; b2BkSave(bk); }
      outEl.textContent = '写入中…';
      var msg = '【写入】板 0x02 / 0x' + h2(def.reg) + '（' + def.name + '）：' + (typeof cur === 'number' ? disp(def, cur) : '?') + ' → ' + disp(def, raw) + '（raw ' + raw + '）\n';
      try {
        var wr = await sv.writeReg(2, def.reg, raw, 2, 900);
        msg += '写应答 status=' + wr.status + (wr.status === 0 || wr.status === 1 ? '（车端已确认）' : '（非 0/1，可能被拒绝）') + '\n';
      } catch (e) { msg += '写应答无回执（' + e.message + '）——以读回为准\n'; }
      await sleepMs(260);
      try {
        var rb = await sv.readReg(2, def.reg, 2, 700);
        setVal(def, rb.value);
        if (rb.value === raw) { msg += '读回 = ' + rb.value + ' ✔ 写入生效（请断电重启后测车）'; }
        else if (rb.value === cur) { msg += '读回 = ' + rb.value + ' ✘ 仍是原值（未生效或被拒绝）'; }
        else { msg += '读回 = ' + rb.value + ' ⚠ 与新旧值都不同'; }
      } catch (e2) { msg += '读回失败：' + e2.message; }
      outEl.textContent = msg;
      pushLog('控制器限速写入：0x' + h2(def.reg) + ' → ' + raw + '，' + (msg.indexOf('✔') >= 0 ? '读回一致' : '读回未确认'));
      toast(msg.indexOf('✔') >= 0 ? '写入生效，读回一致；断电重启生效' : '读回未确认，请看结果文字', 3600);
    }
    function askWrite(def, inp) {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('请先连接车辆并完成认证'); return; }
      var cur = speedCache[def.reg];
      if (typeof cur !== 'number') { toast('当前值未读到，先点「读取全部（0x02）」'); return; }
      var txt = String(inp.value || '').replace(/[^0-9.\-]/g, '');
      var nv = Number(txt);
      if (!txt || isNaN(nv)) { toast('请输入新值'); return; }
      var raw = Math.round(nv * Math.pow(10, def.dec || 0));
      if (raw < 0 || raw > 65535) { toast('超出范围（0–65535）'); return; }
      if (typeof def.min === 'number' && raw < def.min) { toast(def.name + ' 建议 ' + def.min + '–' + def.max + ' ' + (def.unit || '')); return; }
      if (typeof def.max === 'number' && raw > def.max) { toast(def.name + ' 建议 ' + def.min + '–' + def.max + ' ' + (def.unit || '')); return; }
      if (raw === cur) { toast('新值与当前值相同'); return; }
      confirmDialog('写入控制器 0x' + h2(def.reg) + ' · ' + def.name,
        '板 0x02 / 0x' + h2(def.reg) + '：<b>' + disp(def, cur) + ' → ' + disp(def, raw) + '</b>' + (def.unit ? ' ' + def.unit : '') + '（raw ' + raw + '）<br><br>' +
        '· 原值先备份本机（xc.b2backup，可「恢复本页备份原值」）<br>· 写后自动读回校验；断电重启生效<br>· 该地址含义为待实车确认；只在封闭场地/后轮离地测试，安全自负',
        '确认写入', '取消').then(function (ok) { if (ok) { doWrite(def, raw); } });
    }
    async function restoreBak() {
      var sv = state.session; if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var bk = b2BkLoad(); var regs = Object.keys(bk).map(Number);
      if (!regs.length) { toast('本机没有板 0x02 的备份'); return; }
      var lines = ['【恢复原值】板 0x02'];
      for (var i = 0; i < regs.length; i++) {
        var reg = regs[i], want = bk[reg], noAck = false;
        try { await sv.writeReg(2, reg, want, 2, 700); } catch (e) { noAck = true; }
        await sleepMs(260);
        var line = '0x' + h2(reg) + ' ← ' + want + '：';
        try {
          var rb = await sv.readReg(2, reg, 2, 700);
          if (rb.value === want) {
            line += '读回 ' + rb.value + ' ✔ 已恢复' + (noAck ? '（写无回执）' : '');
            delete bk[reg];
            var d = SPEED_REGS.filter(function (x) { return x.reg === reg; })[0];
            if (d && refs[reg]) { setVal(d, want); }
          } else { line += '读回 ' + rb.value + ' ✘ 未恢复'; }
        } catch (e2) { line += '读回失败：' + e2.message; }
        lines.push(line);
      }
      b2BkSave(bk);
      outEl.textContent = lines.join('\n');
      toast(Object.keys(bk).length ? '部分地址未恢复，请看结果' : '已全部恢复原值，请断电重启', 3200);
    }
    if (conn) { readSpeedAll(); } else {
      outEl.textContent = '未连接车辆：先点顶部「连接车辆」完成认证，再点「读取全部（0x02）」';
    }
  }

  // ---------- 第 2 页：参数（顶部 2 按钮：电流 / 限速、电池计量模块；只保留能写车的项） ----------
  var PARAM_TABS = [
    { id: 'motor', label: '电流 / 限速', sub: '限流 0xA6 · 控制器限速' },
    { id: 'battery', label: '电池计量模块', sub: '容量 / SOC' }
  ];
  function renderParamPage(content) {
    if (state.paramTab !== 'motor' && state.paramTab !== 'battery') { state.paramTab = 'motor'; }
    // 顶部板块按钮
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
      motor: ['dis', 'speed'],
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
        // 同时找安卓 APK 与苹果 IPA 两个资产
        var assets = rel && rel.assets && rel.assets.length ? rel.assets : [];
        var apk = null, ipa = null, first = assets.length ? assets[0] : null;
        for (var i = 0; i < assets.length; i++) {
          if (/\.apk$/i.test(assets[i].name)) { apk = assets[i]; }
          if (/\.ipa$/i.test(assets[i].name)) { ipa = assets[i]; }
        }
        if (!apk) { apk = first; }
        if (!latest) { toast('未能获取最新版本信息'); return; }
        if (versionNewer(latest, APP_VERSION) && (apk || ipa)) {
          var st = $('#mineVerState');
          if (st) { st.textContent = '发现新版本 v' + latest; st.style.color = 'var(--warn)'; }
          showUpdateDialog(latest, apk, ipa, body);
        } else {
          toast('已是最新版本 v' + APP_VERSION);
        }
      })
      .catch(function () { fail(); });
  }
  function updateProxyUrl(p, url) {
    if (!p || !p.host) { return url; }
    return p.host + url; // 加速站格式：前缀 + 完整原始地址（不能去掉 https://github.com/）
  }
  function fmtBytes(n) {
    n = Number(n) || 0;
    if (n >= 1048576) { return (n / 1048576).toFixed(1) + ' MB'; }
    if (n >= 1024) { return Math.round(n / 1024) + ' KB'; }
    return n + ' B';
  }
  function dlSetProgress(name, pct, got, total, text) {
    var box = $('#dlProgress');
    if (!box) { return; }
    box.style.display = '';
    var nameEl = $('#dlProgressName'), pctEl = $('#dlProgressPct'), bar = $('#dlProgressBar'), txt = $('#dlProgressText');
    if (nameEl) { nameEl.textContent = name || '安装包'; }
    pct = Math.max(0, Math.min(100, Number(pct) || 0));
    if (pctEl) { pctEl.textContent = Math.round(pct) + '%'; }
    if (bar) { bar.style.width = pct.toFixed(1) + '%'; }
    if (txt) {
      if (text) { txt.textContent = text; }
      else if (total > 0) { txt.textContent = fmtBytes(got) + ' / ' + fmtBytes(total); }
      else { txt.textContent = got > 0 ? '已下载 ' + fmtBytes(got) : '正在连接下载服务器…'; }
    }
  }
  // 原生下载完成后回调：type = progress | done | error
  window.__xcDownloadEvent = function (type, pct, got, total, msg) {
    var sheet = $('#sheet');
    var nameEl = sheet ? $('#dlProgressName', sheet) : null;
    var name = nameEl ? nameEl.textContent : '';
    if (type === 'progress') { dlSetProgress(name, pct, got, total, ''); }
    else if (type === 'done') {
      dlSetProgress(name, 100, total || got, total || got, '下载完成' + (msg ? '：' + msg : '') + '，请确认是否安装');
      var lines = sheet ? $$('.dl-line', sheet) : [];
      lines.forEach(function (b) { b.disabled = false; });
    } else if (type === 'error') {
      dlSetProgress(name, 0, 0, 0, '下载失败：' + (msg || '未知错误'));
      var ls = sheet ? $$('.dl-line', sheet) : [];
      ls.forEach(function (b) { b.disabled = false; });
      toast('下载失败：' + (msg || '未知错误'), 3600);
    }
  };
  function startUpdateDownload(url, name) {
    if (!url) { toast('下载地址无效'); return; }
    var sheet = $('#sheet');
    var lines = sheet ? $$('.dl-line', sheet) : [];
    lines.forEach(function (b) { b.disabled = true; });
    dlSetProgress(name || '安装包', 0, 0, 0, '正在连接下载服务器…');
    // 安卓壳：原生 DownloadManager 下载（进度条 + 完成后询问安装）
    try {
      if (window.XCDownload && typeof window.XCDownload.startDownload === 'function') {
        window.XCDownload.startDownload(url);
        return;
      }
    } catch (e) { }
    // iOS 壳：交给系统浏览器/Safari 下载
    try {
      if (window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.xcUi) {
        window.webkit.messageHandlers.xcUi.postMessage({ action: 'openUrl', url: url });
        dlSetProgress(name || '安装包', 0, 0, 0, '已打开系统下载链接…');
        toast('已跳转到下载链接', 2400);
        return;
      }
    } catch (e2) { }
    // 普通浏览器：直接触发下载
    try {
      var a = document.createElement('a');
      a.href = url; a.download = name || ''; a.rel = 'noopener';
      document.body.appendChild(a); a.click(); a.remove();
      dlSetProgress(name || '安装包', 0, 0, 0, '已开始下载，请查看浏览器下载列表');
    } catch (e3) {
      window.location.href = url;
    }
  }
  function showUpdateDialog(ver, apk, ipa, note) {
    function routes(asset) {
      if (!asset || !asset.browser_download_url) { return '<div class="sub">该平台安装包暂未上传</div>'; }
      var url = asset.browser_download_url;
      var kb = asset.size ? ' · ' + fmtBytes(asset.size) : '';
      var rows = GH_PROXIES.map(function (p, i) {
        var u = updateProxyUrl(p, url);
        return '<button class="btn dl-line' + (i === 0 ? ' primary' : '') + '" type="button" data-dl="' + encodeURIComponent(u) + '" data-name="' + encodeURIComponent(asset.name || '') + '">' +
          '<span class="dl-line-name">' + p.name + (i === 0 ? kb : '') + '</span></button>';
      }).join('');
      return '<div class="dl-sub">' + asset.name + '</div><div class="dl-lines">' + rows + '</div>';
    }
    var noteText = note ? String(note).slice(0, 400).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/\n/g, '<br>') : '有新版本可用';
    var sheet = showModal(
      '<h2>发现新版本 v' + ver + '</h2>' +
      '<p class="sub update-note">' + noteText + '</p>' +
      '<div class="dl-group"><div class="dl-title">安卓 APK <small>安卓点即下载，完成后询问安装</small></div>' + routes(apk) + '</div>' +
      '<div class="dl-group"><div class="dl-title">苹果 IPA <small>iOS 未签名，下载后需自签安装</small></div>' + routes(ipa) + '</div>' +
      '<div id="dlProgress" class="dl-progress" style="display:none">' +
      '  <div class="dl-progress-top"><span id="dlProgressName">安装包</span><b id="dlProgressPct">0%</b></div>' +
      '  <div class="dl-progress-bar"><i id="dlProgressBar"></i></div>' +
      '  <div id="dlProgressText" class="sub" style="margin-top:4px"></div>' +
      '</div>' +
      '<div class="sheet-actions">' +
      '<button class="btn" data-act="close" type="button">稍后再说</button>' +
      '</div>',
      'dialog');
    $$('.dl-line', sheet).forEach(function (b) {
      b.addEventListener('click', function () {
        startUpdateDownload(decodeURIComponent(b.getAttribute('data-dl')), decodeURIComponent(b.getAttribute('data-name')));
      });
    });
    $('button[data-act="close"]', sheet).addEventListener('click', closeModal);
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
    var wasMon = !!state.monB2;
    state.monB2 = false;
    $('#scrim').classList.remove('show', 'center');
    modalOpen = false;
    if (wasMon && state.mode === 'ble' && state.session && state.session.paired) { startLivePoll(); }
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
      '  <p class="sub" style="margin:8px 0 0">默认映射：板 0x20，参数从 0x0200 起按界面顺序编号（u16 小端，×10^小数位）。仅对未标定实车寄存器的参考预设生效；「母线限流 DIS 0x01/0xA6」走固定实车地址，不受此映射影响。</p>' +
      '</div>' +
      '<div class="set-group">' +
      '  <div class="set-label">逆向探测 <small>连车后扫寄存器 / 静止↔动作对比</small></div>' +
      '  <div class="field" style="margin-top:4px;flex-wrap:wrap">' +
      '    <select id="inpScanBoard" style="flex:1;min-width:120px">' +
      '      <option value="1">板 0x01 · DIS 仪表</option>' +
      '      <option value="2">板 0x02 · 控制器候选</option>' +
      '      <option value="16">板 0x10 · BFG 电池计量</option>' +
      '      <option value="4">板 0x04 · BLE 芯片</option>' +
      '      <option value="9">板 0x09 · 在线板</option>' +
      '      <option value="19">板 0x13 · 在线板</option>' +
      '      <option value="20">板 0x14 · 在线板</option>' +
      '      <option value="35">板 0x23 · TFT 屏幕</option>' +
      '      <option value="32">板 0x20 · ESC(旧猜)</option>' +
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
      '  <div class="field" style="margin-top:6px;flex-wrap:wrap">' +
      '    <button id="btnScanDiag" class="btn" type="button" style="flex:1">③ 诊断命令</button>' +
      '    <button id="btnScanBoards" class="btn" type="button" style="flex:1">④ 探测在线板</button>' +
      '  </div>' +
      '  <div class="field" style="margin-top:6px">' +
      '    <button id="btnMonB2" class="btn primary" type="button" style="flex:1">⑤ 板 0x02 实时监视</button>' +
      '    <button id="btnB2Table" class="btn" type="button" style="flex:1">⑥ 参数表读写验证</button>' +
      '  </div>' +
      '  <div class="field" style="margin-top:6px">' +
      '    <button id="btnDisA6" class="btn primary" type="button" style="flex:1">⑦ 限流写入（DIS 0x01/0xA6）</button>' +
      '    <button id="btnDisRW" class="btn" type="button" style="flex:1">⑧ DIS 0x01 全量读写</button>' +
      '  </div>' +
      '  <div class="field" style="margin-top:6px">' +
      '    <button id="btnScanCopy" class="btn outline" type="button" style="flex:1">复制结果</button>' +
      '  </div>' +
      '  <p class="sub" style="margin:6px 0 0">① 先点「扫描」看 DIS 板哪些地址有应答；② 点「静止快照」记录静止数值；③ 把后轮离地（注意安全），点「动作对比」并拧转把，3 秒后自动读取并列出<b>数值发生变化的地址</b>——变化的就是车速 / 功率 / 电流 / 转速 / 温度等实时量候选。把结果复制发我分析。<br>⑥ 读出 0x22–0x2B / 0x3A–0x43 两组等差表，单地址小步写入并读回校验，写入前自动备份原值（<b>会真实写控制器，有风险</b>）。<br>⑦ 限流寄存器：<b>板 0x01 / 0xA6 = 电流(A)</b>；读出全部相关寄存器并支持写入 0xA6（写入前备份、写后读回、可恢复；<b>有风险</b>）。<br>⑧ 把 板 0x01（DIS）0x00–0xFF <b>全部有应答的寄存器</b>读出来，任选一个写入并读回；写前自动备份原值，可一键全部恢复（<b>有风险</b>）。</p>' +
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
    $('#btnScanBoards', sheet).addEventListener('click', function () {
      if (!probeReady()) { return; }
      scanBoards($('#scanOut', sheet));
    });
    $('#btnMonB2', sheet).addEventListener('click', function () {
      if (!probeReady()) { return; }
      openBoard2Monitor();
    });
    $('#btnB2Table', sheet).addEventListener('click', function () {
      if (!probeReady()) { return; }
      openBoard2Table();
    });
    $('#btnDisA6', sheet).addEventListener('click', function () {
      if (!probeReady()) { return; }
      openDisA6Panel();
    });
    $('#btnDisRW', sheet).addEventListener('click', function () {
      if (!probeReady()) { return; }
      openDisRW();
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
    var lines = ['【0x70 诊断命令探测】加密帧 · 只读'];
    var got = 0;
    for (var i = 0xf0; i <= 0xff; i++) {
      if (state.session !== s || !s.paired) { break; }
      try {
        var r = await s.readDiag(i, 400);
        got++;
        var line = '  0x' + i.toString(16).toUpperCase() + (names[i] ? ' ' + names[i] : '') + ': ' + XProto.bytesToHex(r.raw);
        if (i === 0xf4 && r.raw.length >= 15) {
          var s16 = function (off) { var v = r.raw[off] | (r.raw[off + 1] << 8); return v > 32767 ? v - 65536 : v; };
          line += '  [flags=' + r.raw[8] + ' normalized=' + s16(9) + ' raw=' + s16(11) + ' divisor=' + s16(13) + ']';
        }
        lines.push(line);
        if (outEl) { outEl.textContent = lines.join('\n'); outEl.scrollTop = outEl.scrollHeight; }
      } catch (e) { /* 无应答 */ }
    }
    lines.push('— 完成：' + got + ' / 16 个诊断索引有应答 —');
    if (outEl) { outEl.textContent = lines.join('\n'); outEl.scrollTop = outEl.scrollHeight; }
    pushLog('诊断命令探测：' + got + ' / 16 个索引有应答');
    toast('诊断命令探测完成：' + got + ' 个索引有应答');
  }

  // 板号探测：遍历 0x00–0x3F，读 0x00 / 0x26，定位这台车有哪些在线板
  async function scanBoards(outEl) {
    var s = state.session;
    var lines = ['【在线板号探测】0x00–0x3F，读 0x00 / 0x26'];
    var online = [];
    for (var b = 0; b <= 0x3f; b++) {
      if (state.session !== s || !s.paired) { break; }
      var vals = [];
      var regs = [0x00, 0x26];
      for (var j = 0; j < regs.length; j++) {
        try {
          var x = await s.readReg(b, regs[j], 2, 120);
          vals.push(hexReg(regs[j]) + '=' + x.value);
        } catch (e) { }
      }
      if (vals.length) {
        online.push(b);
        lines.push('  板 0x' + ('0' + b.toString(16).toUpperCase()).slice(-2) + '：' + vals.join('  '));
        if (outEl) { outEl.textContent = lines.join('\n'); outEl.scrollTop = outEl.scrollHeight; }
      }
    }
    lines.push('— 完成：' + online.length + ' 个板有应答' +
      (online.length ? '（' + online.map(function (b) { return '0x' + b.toString(16).toUpperCase(); }).join(', ') + '）' : '') + ' —');
    if (outEl) { outEl.textContent = lines.join('\n'); }
    // 把探测到的在线板号自动加入下拉，方便直接切换扫描
    var sel = $('#inpScanBoard');
    if (sel && online.length) {
      online.forEach(function (b) {
        var exists = false;
        for (var k = 0; k < sel.options.length; k++) {
          if (Number(sel.options[k].value) === b) { exists = true; break; }
        }
        if (!exists) {
          var op = el('option', { value: String(b), text: '板 0x' + ('0' + b.toString(16).toUpperCase()).slice(-2) + ' · 在线' });
          sel.appendChild(op);
        }
      });
    }
    pushLog('在线板号探测：' + online.map(function (b) { return '0x' + b.toString(16).toUpperCase(); }).join(', '));
    toast('在线板探测完成：' + online.length + ' 个板');
  }

  // 板 0x02 实时监视：连续读取 0x80–0x90，方便边拧转把边看数值跳变
  async function openBoard2Monitor() {
    var regs = [];
    for (var r = 0x80; r <= 0x90; r++) { regs.push(r); }
    var recRegs = [0x89, 0x8a, 0x8e, 0x90]; // 高速录制只采关键 4 个地址
    stopLivePoll();
    state.monB2 = true;
    var sheet = showModal(
      '<h2>板 0x02 实时监视</h2>' +
      '<p class="sub">点「录 6 秒」后去捏刹车拧转把（后轮着地），自动记录带载数值峰值，不用同框拍照。关闭后自动恢复实时数据轮询。</p>' +
      '<div id="b2MonGrid" class="b2-mon" style="font-family:monospace;font-size:12px;line-height:1.7"></div>' +
      '<div id="b2RecOut" style="margin-top:8px;font-family:monospace;font-size:11px;line-height:1.5;white-space:pre-wrap;color:var(--ok)"></div>' +
      '<div class="sheet-actions" style="flex-wrap:wrap">' +
      '  <button class="btn primary" id="btnB2Rec" type="button" style="flex:1">录 6 秒</button>' +
      '  <button class="btn" id="btnB2RecCopy" type="button" style="flex:1">复制录制</button>' +
      '  <button class="btn outline" id="btnB2Close" type="button" style="flex:1">关闭</button>' +
      '</div>'
    );
    $('#btnB2Close', sheet).addEventListener('click', closeModal);
    $('#btnB2RecCopy', sheet).addEventListener('click', function () {
      var t = state.b2RecText || $('#b2RecOut', sheet).textContent;
      if (!t) { toast('还没有录制结果'); return; }
      copyText(t);
    });
    $('#btnB2Rec', sheet).addEventListener('click', function () {
      state.b2RecUntil = Date.now() + 6000;
      state.b2Samples = [];
      state.b2RecText = '';
      var out = $('#b2RecOut', sheet);
      if (out) { out.textContent = '录制中 6 秒…请现在捏刹车拧转把'; }
      toast('开始录制 6 秒：现在去捏刹车拧转把');
    });
    var s = state.session;
    while (state.monB2 && modalOpen && state.session === s && s.paired) {
      var box = $('#b2MonGrid', sheet);
      if (!box) { break; }
      var recording = !!(state.b2RecUntil && Date.now() < state.b2RecUntil);
      var readList = recording ? recRegs : regs;
      var lines = [], snap = {};
      for (var i = 0; i < readList.length; i++) {
        var reg = readList[i];
        var txt = '等待…';
        try {
          var x = await s.readReg(2, reg, 2, 160);
          txt = x.value + '  (0x' + x.value.toString(16).toUpperCase() + ')';
          snap[reg] = x.value;
        } catch (e) { txt = '—'; }
        lines.push('0x' + ('0' + reg.toString(16).toUpperCase()).slice(-2) + ' = ' + txt);
        if (!state.monB2 || !modalOpen) { break; }
      }
      if (state.monB2 && modalOpen) {
        box.innerHTML = lines.map(function (l) { return '<div>' + l + '</div>'; }).join('');
      }
      if (state.b2RecUntil) {
        if (Date.now() < state.b2RecUntil) {
          state.b2Samples.push(snap);
        } else {
          state.b2RecUntil = 0;
          if (state.b2Samples.length) {
            var rows = ['【板 0x02 高速录制】' + state.b2Samples.length + ' 轮（0x89/0x8A/0x8E/0x90）'];
            recRegs.forEach(function (reg) {
              var vals = state.b2Samples.map(function (q) { return q[reg]; }).filter(function (v) { return typeof v === 'number'; });
              if (!vals.length) { return; }
              rows.push('0x' + ('0' + reg.toString(16).toUpperCase()).slice(-2) +
                '  min=' + Math.min.apply(null, vals) + '  max=' + Math.max.apply(null, vals) +
                '  首=' + vals[0] + '  末=' + vals[vals.length - 1]);
              rows.push('   曲线: ' + vals.join(', '));
            });
            var txt = rows.join('\n');
            state.b2RecText = txt;
            var rout = $('#b2RecOut', sheet);
            if (rout) { rout.textContent = txt; }
            pushLog('高速录制完成：' + state.b2Samples.length + ' 轮');
            toast('录制完成，点「复制录制」发我');
          }
        }
      }
      await sleepMs(recording ? 60 : 300);
    }
  }

  // 板 0x02 参数表读写验证：读出等差参数表 → 单地址小步写入 → 立刻读回校验 → 可一键恢复原值
  async function openBoard2Table() {
    stopLivePoll();
    state.monB2 = true; // 复用「关闭弹层后自动恢复实时轮询」的逻辑
    var pageRegs = [];
    // 候选低区：0x09=52（疑限速 km/h，与 M385C 极速 52 一致）、0x10/0x17/0x1D 未定性
    [0x09, 0x10, 0x17, 0x1d].forEach(function (rx) { pageRegs.push(rx); });
    for (var r = 0x20; r <= 0x2f; r++) { pageRegs.push(r); }
    for (var r2 = 0x38; r2 <= 0x48; r2++) { pageRegs.push(r2); }
    for (var r2b = 0x50; r2b <= 0x5f; r2b++) { pageRegs.push(r2b); }
    var writeRegs = [];
    for (var r3 = 0x22; r3 <= 0x2b; r3++) { writeRegs.push(r3); }
    for (var r4 = 0x3a; r4 <= 0x43; r4++) { writeRegs.push(r4); }
    // 候选：0x09 限速/转速候选；0x10/0x17/0x1D 未定性；0x2C=40 疑母线限流；0x44/0x52–0x5B 未定性
    [0x09, 0x10, 0x17, 0x1d, 0x2c, 0x44, 0x52, 0x53, 0x54, 0x55, 0x56, 0x57, 0x58, 0x59, 0x5a, 0x5b].forEach(function (rx) { writeRegs.push(rx); });
    var sheet = showModal(
      '<h2>板 0x02 参数表 · 写入验证</h2>' +
      '<p class="sub">先读出三块参数区（0x20–0x2F / 0x38–0x48 / 0x50–0x5F）。单地址写入每次只改一个地址；整表写入把第一张表 0x22–0x2B 或第二张表 0x3A–0x43 十个地址一起改（只允许往低）。写入前自动把原值备份到本机，写完立刻读回校验，可随时恢复。</p>' +
      '<div id="b2TabOut" style="font-family:monospace;font-size:11px;line-height:1.55;white-space:pre-wrap;color:var(--text-2);max-height:150px;overflow:auto">读取中…</div>' +
      '<div class="set-group" style="margin-top:8px">' +
      '  <div class="set-label">单地址写入 <small>幅度 ±2000；可选 0x22–0x2B / 0x3A–0x43 / 0x09（限速候选，M385C=52）/ 0x10 / 0x17 / 0x1D / 0x2C / 0x44 / 0x52–0x5B</small></div>' +
      '  <div class="field" style="margin-top:4px;flex-wrap:wrap">' +
      '    <select id="b2RegSel" style="flex:1;min-width:150px"></select>' +
      '    <input id="b2NewVal" type="text" inputmode="numeric" placeholder="新值" style="width:88px">' +
      '  </div>' +
      '  <div class="field" style="margin-top:6px;flex-wrap:wrap">' +
      '    <button id="btnB2Minus10" class="btn" type="button" style="flex:1">原值−10</button>' +
      '    <button id="btnB2Minus400" class="btn" type="button" style="flex:1">原值−400</button>' +
      '    <button id="btnB2Plus10" class="btn" type="button" style="flex:1">原值+10</button>' +
      '  </div>' +
      '  <div class="field" style="margin-top:6px;flex-wrap:wrap">' +
      '    <button id="btnB2Write" class="btn primary" type="button" style="flex:1">写入并读回</button>' +
      '    <button id="btnB2Restore" class="btn outline" type="button" style="flex:1">恢复全部原值</button>' +
      '  </div>' +
      '  <div class="set-label">整表写入 <small>0x22–0x2B 或 0x3A–0x43 十个一起改（只许往低）</small></div>' +
      '  <div class="field" style="margin-top:4px;flex-wrap:wrap">' +
      '    <input id="b2AllVal" type="text" inputmode="numeric" placeholder="如 1000" style="flex:1;min-width:90px">' +
      '    <button id="btnB2AllWrite" class="btn primary" type="button" style="flex:1">写第一张表 0x22–0x2B</button>' +
      '  </div>' +
      '  <div class="field" style="margin-top:6px;flex-wrap:wrap">' +
      '    <button id="btnB2AllWrite2" class="btn" type="button" style="flex:1">整表写入第二张表 0x3A–0x43</button>' +
      '  </div>' +
      '  <div id="b2Confirm" style="display:none;margin-top:8px;padding:8px 10px;border:1px solid var(--warn);border-radius:10px;font-size:12px;line-height:1.55;color:var(--text);background:var(--card-2)"></div>' +
      '  <p class="sub" style="margin:6px 0 0">建议先用「原值−10」写一次验证可写性（几乎不改变手感），断电重启再进来看是否保存；确认能写，再决定要不要做 −400 的体感测试。写入期间保持车辆静止。</p>' +
      '</div>' +
      '<div id="b2WrOut" style="font-family:monospace;font-size:11px;line-height:1.6;white-space:pre-wrap;color:var(--ok);min-height:46px"></div>' +
      '<div class="sheet-actions" style="flex-wrap:wrap">' +
      '  <button class="btn" id="btnB2ReRead" type="button" style="flex:1">重读表格</button>' +
      '  <button class="btn" id="btnB2TabCopy" type="button" style="flex:1">复制结果</button>' +
      '  <button class="btn outline" id="btnB2TabClose" type="button" style="flex:1">关闭</button>' +
      '</div>'
    );
    var outEl = $('#b2TabOut', sheet), wrEl = $('#b2WrOut', sheet);
    var sel = $('#b2RegSel', sheet), inp = $('#b2NewVal', sheet);
    var live = {}, resultLines = [];
    var s = state.session;
    function hex2(x) { return ('0' + x.toString(16).toUpperCase()).slice(-2); }
    function loadBk() {
      try { return JSON.parse(localStorage.getItem('xc.b2backup') || '{}') || {}; } catch (e) { return {}; }
    }
    function saveBk(o) { try { localStorage.setItem('xc.b2backup', JSON.stringify(o)); } catch (e) { } }
    function drawTable() {
      var rows = [];
      [[0x00, 0x1f], [0x20, 0x2f], [0x38, 0x48], [0x50, 0x5f]].forEach(function (rg) {
        var base = rg[0], end = rg[1];
        var seg = [];
        for (var rr = base; rr <= end; rr++) {
          seg.push('0x' + hex2(rr) + '=' + (typeof live[rr] === 'number' ? live[rr] : '—'));
        }
        rows.push(seg.join('  '));
      });
      outEl.textContent = rows.join('\n\n');
    }
    function hasOpt(v) {
      for (var k = 0; k < sel.options.length; k++) { if (sel.options[k].value === v) { return true; } }
      return false;
    }
    function fillSel() {
      var prev = sel.value;
      sel.innerHTML = '';
      writeRegs.forEach(function (rr) {
        if (typeof live[rr] !== 'number') { return; }
        sel.appendChild(el('option', { value: String(rr), text: '0x' + hex2(rr) + ' · 当前 ' + live[rr] }));
      });
      if (prev && hasOpt(prev)) { sel.value = prev; }
      else if (hasOpt(String(0x26))) { sel.value = String(0x26); }
      else if (sel.options.length) { sel.value = sel.options[0].value; }
      if (sel.value && !inp.value && typeof live[Number(sel.value)] === 'number') {
        inp.value = String(live[Number(sel.value)] - 10);
      }
    }
    function delta(d) {
      var reg = Number(sel.value);
      if (typeof live[reg] !== 'number') { toast('请先等表格读取完成'); return; }
      inp.value = String(live[reg] + d);
    }
    sel.addEventListener('change', function () {
      var reg = Number(sel.value);
      if (typeof live[reg] === 'number') { inp.value = String(live[reg] - 10); }
    });
    $('#btnB2Minus10', sheet).addEventListener('click', function () { delta(-10); });
    $('#btnB2Minus400', sheet).addEventListener('click', function () { delta(-400); });
    $('#btnB2Plus10', sheet).addEventListener('click', function () { delta(10); });
    $('#btnB2TabClose', sheet).addEventListener('click', closeModal);
    $('#btnB2TabCopy', sheet).addEventListener('click', function () {
      var txt = '【板 0x02 参数表】\n' + outEl.textContent + '\n\n' + (wrEl.textContent || '');
      if (!outEl.textContent) { toast('还没有结果'); return; }
      copyText(txt);
    });

    // 读出两组表（单个地址超时重试一次；无应答保留旧值并记日志）
    var reading = false;
    async function readAll() {
      if (reading) { return; }
      reading = true;
      var sv = state.session;
      var miss = [];
      outEl.textContent = '读取中…';
      for (var i = 0; i < pageRegs.length; i++) {
        if (!sv || !sv.paired || !modalOpen) { break; }
        var reg = pageRegs[i];
        var val; // 注意：var 会提升，必须每轮显式清空，否则读失败会沿用上一轮的值
        val = undefined;
        for (var tryN = 0; tryN < 2; tryN++) {
          try { var x = await sv.readReg(2, reg, 2, 200); val = x.value; break; } catch (e) { }
        }
        if (typeof val === 'number') { live[reg] = val; }
        else if (typeof live[reg] !== 'number') { miss.push('0x' + hex2(reg)); }
        if (i % 6 === 5) { drawTable(); }
      }
      drawTable();
      fillSel();
      reading = false;
      if (miss.length) { pushLog('板 0x02 参数表：' + miss.length + ' 个地址无应答（' + miss.join(',') + '）'); }
    }
    await readAll();
    $('#btnB2ReRead', sheet).addEventListener('click', function () { readAll(); });

    // 弹层内的二次确认（不复用 confirmDialog：那会把当前弹层整个替换掉）
    var cfm = $('#b2Confirm', sheet);
    var pendingOp = null;
    function showConfirm(html, okText, op) {
      pendingOp = op;
      cfm.style.display = 'block';
      cfm.innerHTML = html + '<div class="field" style="margin-top:8px;flex-wrap:wrap">' +
        '<button class="btn primary" id="b2CfmOk" type="button" style="flex:1">' + okText + '</button>' +
        '<button class="btn" id="b2CfmCancel" type="button" style="flex:1">取消</button></div>';
      $('#b2CfmOk', cfm).addEventListener('click', function () {
        var fn = pendingOp; pendingOp = null; cfm.style.display = 'none'; cfm.innerHTML = '';
        if (fn) { fn(); }
      });
      $('#b2CfmCancel', cfm).addEventListener('click', function () {
        pendingOp = null; cfm.style.display = 'none'; cfm.innerHTML = '';
      });
    }

    async function execWrite(reg, cur, nv) {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var bk = loadBk();
      if (bk[reg] === undefined) { bk[reg] = cur; saveBk(bk); }
      wrEl.textContent = '写入中…';
      var msg = '【写入】0x' + hex2(reg) + '：原值 ' + cur + ' → ' + nv + '\n';
      try {
        var wr = await sv.writeReg(2, reg, nv, 2, 700);
        msg += '写应答 status=' + wr.status + (wr.status === 0 || wr.status === 1 ? '（车端已确认）' : '（非 0/1，可能被拒绝）') + '\n';
      } catch (e) {
        msg += '写应答无回执（' + e.message + '）——该板可能不回写应答，以读回为准\n';
      }
      await sleepMs(250);
      try {
        var rb = await sv.readReg(2, reg, 2, 600);
        live[reg] = rb.value;
        if (rb.value === nv) { msg += '读回 = ' + rb.value + '  ✔ 写入生效'; }
        else if (rb.value === cur) { msg += '读回 = ' + rb.value + '  ✘ 仍是原值（未生效或被控制器拒绝）'; }
        else { msg += '读回 = ' + rb.value + '  ⚠ 与新旧值都不同'; }
      } catch (e2) {
        msg += '读回失败：' + e2.message;
      }
      wrEl.textContent = msg;
      resultLines.push(msg);
      drawTable(); fillSel();
      pushLog('板 0x02 写入验证：0x' + hex2(reg) + ' → ' + nv + '，' + (msg.indexOf('✔') >= 0 ? '读回一致' : '读回未确认'));
      toast(msg.indexOf('✔') >= 0 ? '写入生效，读回一致' : '读回未确认，请看结果文字', 3200);
    }

    async function execRestore() {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var bk = loadBk();
      var regs = Object.keys(bk).map(Number);
      if (!regs.length) { toast('本机没有备份过任何写入，无需恢复'); return; }
      var out = ['【恢复原值】'];
      wrEl.textContent = '恢复原值中 0/' + regs.length + '…';
      for (var j = 0; j < regs.length; j++) {
        var reg = regs[j], want = bk[reg];
        var line = '0x' + hex2(reg) + ' ← ' + want + '：';
        var noAck = false;
        try {
          await sv.writeReg(2, reg, want, 2, 700);
        } catch (e) {
          noAck = true;
        }
        await sleepMs(280);
        try {
          var rb = await sv.readReg(2, reg, 2, 700);
          live[reg] = rb.value;
          if (rb.value === want) { line += '读回 ' + rb.value + ' ✔ 已恢复' + (noAck ? '（写无回执）' : ''); delete bk[reg]; }
          else { line += '读回 ' + rb.value + ' ✘ 未恢复' + (noAck ? '（写无回执）' : ''); }
        } catch (e2) {
          line += '读回失败：' + e2.message;
        }
        out.push(line);
        wrEl.textContent = out.join('\n');
      }
      saveBk(bk);
      var txt = out.join('\n');
      wrEl.textContent = txt;
      resultLines.push(txt);
      drawTable(); fillSel();
      pushLog('板 0x02 恢复原值：' + (Object.keys(bk).length ? '仍有未恢复项' : '全部恢复完成'));
      toast(Object.keys(bk).length ? '部分地址未恢复成功，请查看结果' : '已全部恢复原值', 3200);
    }

    $('#btnB2Write', sheet).addEventListener('click', function () {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开，请重新连接车辆'); return; }
      var reg = Number(sel.value);
      var cur = live[reg];
      if (typeof cur !== 'number') { toast('该地址当前值未知，无法写入'); return; }
      var nv = parseInt(String(inp.value).replace(/[^0-9]/g, ''), 10);
      if (isNaN(nv) || nv < 0 || nv > 65535) { toast('新值必须是 0–65535 的整数'); return; }
      if (nv === cur) { toast('新值和当前值相同，无需写入'); return; }
      if (Math.abs(nv - cur) > 2000) { toast('为安全起见单次改动限制在 ±2000 内（当前差 ' + (nv - cur) + '）'); return; }
      showConfirm(
        '<b>⚠ 即将写入控制器参数（有风险）</b><br>' +
        '板 0x02 · 寄存器 <b>0x' + hex2(reg) + '</b>：<b>' + cur + '</b> → <b>' + nv + '</b>（Δ ' + (nv - cur > 0 ? '+' : '') + (nv - cur) + '）<br>' +
        '· 原值会先备份到本机，可随时点「恢复全部原值」<br>' +
        '· 该表含义尚未实车确认，写入可能影响动力 / 限流 / 制动<br>' +
        '· 请只在封闭场地、车辆静止、人员远离后轮时操作',
        '确认写入', function () { execWrite(reg, cur, nv); });
    });

    $('#btnB2Restore', sheet).addEventListener('click', function () {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开，请重新连接车辆'); return; }
      var bk = loadBk();
      var regs = Object.keys(bk).map(Number);
      if (!regs.length) { toast('本机没有备份过任何写入，无需恢复'); return; }
      var desc = regs.map(function (rr) { return '0x' + hex2(rr) + ' ← ' + bk[rr]; }).join('，');
      showConfirm('<b>⚠ 即将把之前写入过的 ' + regs.length + ' 个地址写回原值</b><br>' + desc, '确认恢复', execRestore);
    });

    /// 整表写入：第一张表 0x22–0x2B 十个地址统一改成 nv（只允许往低改），逐个写 + 读回 + 先备份
    async function execAllWrite(nv, targets, label) {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var bk = loadBk();
      targets.forEach(function (rr) { if (bk[rr] === undefined) { bk[rr] = live[rr]; } });
      saveBk(bk);
      var out = ['【整表写入】' + label + ' → ' + nv + '（共 ' + targets.length + ' 个地址）'];
      var ok = 0, bad = 0;
      wrEl.textContent = '整表写入中 0/' + targets.length + '…';
      for (var j = 0; j < targets.length; j++) {
        var rr = targets[j], noAck = false;
        wrEl.textContent = '整表写入中 ' + (j + 1) + '/' + targets.length + '…';
        try { await sv.writeReg(2, rr, nv, 2, 700); } catch (e) { noAck = true; }
        await sleepMs(250);
        var line = '0x' + hex2(rr) + '：';
        try {
          var rb = await sv.readReg(2, rr, 2, 700);
          live[rr] = rb.value;
          if (rb.value === nv) { line += '读回 ' + rb.value + ' ✔' + (noAck ? '（无回执）' : ''); ok++; }
          else { line += '读回 ' + rb.value + ' ✘（写入前 ' + bk[rr] + '）' + (noAck ? '（无回执）' : ''); bad++; }
        } catch (e2) {
          line += '读回失败：' + e2.message;
          bad++;
        }
        out.push(line);
        wrEl.textContent = out.join('\n');
      }
      out.push('— 完成：成功 ' + ok + ' / ' + targets.length + (bad ? '，失败 ' + bad : '') + '；重启后请点「重读表格」确认生效 —');
      var txt = out.join('\n');
      wrEl.textContent = txt;
      resultLines.push(txt);
      drawTable(); fillSel();
      pushLog('板 0x02 整表写入（' + label + '）→ ' + nv + '，成功 ' + ok + '/' + targets.length);
      toast('整表写入完成：成功 ' + ok + ' / ' + targets.length + '；断电重启后重读确认', 3400);
    }

    function startAllWrite(regs, label) {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开，请重新连接车辆'); return; }
      var nv = parseInt(String($('#b2AllVal', sheet).value || '').replace(/[^0-9]/g, ''), 10);
      if (isNaN(nv) || nv < 0 || nv > 65535) { toast('请先在上面输入新值（0–65535 的整数，例如 1000）'); return; }
      var targets = [];
      for (var i = 0; i < regs.length; i++) {
        var rr = regs[i];
        if (typeof live[rr] !== 'number') { toast('参数表还没读全，请先点「重读表格」'); return; }
        if (nv > live[rr]) { toast('整表只允许往低改：' + nv + ' 大于 0x' + hex2(rr) + ' 当前值 ' + live[rr]); return; }
        if (nv !== live[rr]) { targets.push(rr); }
      }
      if (!targets.length) { toast('这十个地址已经是该值，无需写入'); return; }
      showConfirm(
        '<b>⚠ 即将整表写入控制器参数（有风险）</b><br>' +
        '板 0x02 · <b>' + label + ' 共 ' + targets.length + ' 个地址</b> 全部改成 <b>' + nv + '</b><br>' +
        '将改动：' + targets.map(function (rr) { return '0x' + hex2(rr) + '：' + live[rr] + '→' + nv; }).join('，') + '<br>' +
        '· 每个地址原值都会先备份到本机，可随时点「恢复全部原值」<br>' +
        '· 请只在封闭场地、车辆静止、人员远离后轮时操作',
        '确认整表写入', function () { execAllWrite(nv, targets, label); });
    }

    var table1Regs = [], table2Regs = [];
    for (var t1 = 0x22; t1 <= 0x2b; t1++) { table1Regs.push(t1); }
    for (var t2 = 0x3a; t2 <= 0x43; t2++) { table2Regs.push(t2); }
    $('#btnB2AllWrite', sheet).addEventListener('click', function () { startAllWrite(table1Regs, '0x22–0x2B'); });
    $('#btnB2AllWrite2', sheet).addEventListener('click', function () { startAllWrite(table2Regs, '0x3A–0x43'); });
  }

  // 小陈（XiaoChen_2.0）寄存器：板 0x01 / 0xA6 = 电流（限流），小陈用滑块 40–120A 直接写这个寄存器
  async function openDisA6Panel() {
    stopLivePoll();
    state.monB2 = true; // 复用「关闭弹层后自动恢复实时轮询」的逻辑
    var sheet = showModal(
      '<h2>⑦ 限流写入（DIS 0x01/0xA6）</h2>' +
      '<p class="sub">写法规格：板 0x01（DIS）寄存器 <b>0xA6 = 电流（限流）</b>，常用 40–120A（帧 <code>5AA5 02 3E 01 02 A6 值 00</code>）。下面读出当前值和其它相关寄存器；写入前自动备份原值，写后立刻读回，可随时恢复。</p>' +
      '<div id="a6Out" style="font-family:monospace;font-size:11px;line-height:1.6;white-space:pre-wrap;color:var(--text-2);max-height:170px;overflow:auto">读取中…</div>' +
      '<div class="set-group" style="margin-top:8px">' +
      '  <div class="set-label">写 0xA6 <small>单位 A，常用 40–120</small></div>' +
      '  <div class="field" style="margin-top:4px;flex-wrap:wrap">' +
      '    <input id="a6Val" type="text" inputmode="numeric" placeholder="如 60" style="flex:1;min-width:90px">' +
      '    <button id="btnA6Write" class="btn primary" type="button" style="flex:1">写入并读回</button>' +
      '    <button id="btnA6Restore" class="btn outline" type="button" style="flex:1">恢复原值</button>' +
      '  </div>' +
      '  <div id="a6Confirm" style="display:none;margin-top:8px;padding:8px 10px;border:1px solid var(--warn);border-radius:10px;font-size:12px;line-height:1.55;color:var(--text);background:var(--card-2)"></div>' +
      '  <p class="sub" style="margin:6px 0 0">写完断电重启，再进来看看 0xA6 是否仍是新值（判断掉电保存）；然后去 ⑤ 实时监视 F 档「录 6 秒」对比峰值，最后点「恢复原值」。</p>' +
      '</div>' +
      '<div id="a6WrOut" style="font-family:monospace;font-size:11px;line-height:1.6;white-space:pre-wrap;color:var(--ok);min-height:46px"></div>' +
      '<div class="sheet-actions" style="flex-wrap:wrap">' +
      '  <button class="btn" id="btnA6ReRead" type="button" style="flex:1">重读</button>' +
      '  <button class="btn" id="btnA6Copy" type="button" style="flex:1">复制结果</button>' +
      '  <button class="btn outline" id="btnA6Close" type="button" style="flex:1">关闭</button>' +
      '</div>'
    );
    var outEl = $('#a6Out', sheet), wrEl = $('#a6WrOut', sheet), inp = $('#a6Val', sheet);
    var cfm = $('#a6Confirm', sheet);
    var live = {}, pendingOp = null, bkKey = 'xc.a6backup';
    function k(b, r) { return b + ':' + r; }
    function loadBk() { try { return JSON.parse(localStorage.getItem(bkKey) || 'null'); } catch (e) { return null; } }
    function saveBk(v) { try { if (v === null) { localStorage.removeItem(bkKey); } else { localStorage.setItem(bkKey, JSON.stringify(v)); } } catch (e) { } }
    function fmtVer(x) {
      if (x < 0) { return '--'; }
      return (x / 1000 | 0) + '.' + ((x % 1000 / 100) | 0) + '.' + ((x % 100 / 10) | 0) + '.' + (x % 10);
    }
    function fmtAh(x) { return x < 0 ? '--' : (x / 1000 | 0) + '.' + ((x % 1000) / 100 | 0) + ' Ah'; }
    var list = [
      { b: 1, r: 0xa6, name: '电流/限流（要写的就是它）' },
      { b: 1, r: 0xb1, name: '电压 ÷100 = V' },
      { b: 1, r: 0xb5, name: '电量 %' },
      { b: 1, r: 0x44, name: '剩余容量（fmtAh）' },
      { b: 1, r: 0x1a, name: '仪表版本（fmtVer）' },
      { b: 1, r: 0x1e, name: '能量/其它' },
      { b: 1, r: 0x3d, name: 'BFG 相关' },
      { b: 1, r: 0x92, name: '仪表配置' },
      { b: 1, r: 0xd1, name: '彩屏固件版本' },
      { b: 9, r: 0x02, name: '中控版本' },
      { b: 0x10, r: 0x00, name: '电池 profile' },
      { b: 0x10, r: 0x02, name: 'SOC（电池）' },
      { b: 0x10, r: 0x1c, name: '容量（0x1C）' }
    ];
    function draw() {
      var lines = [];
      list.forEach(function (it) {
        var v = live[k(it.b, it.r)];
        var s = '板 0x' + ('0' + it.b.toString(16).toUpperCase()).slice(-2) + ' / 0x' + ('000' + it.r.toString(16).toUpperCase()).slice(-4) + ' = ' +
          (typeof v === 'number' ? v : '—') + '   ' + it.name;
        if (typeof v === 'number') {
          if (it.b === 1 && it.r === 0xb1) { s += '  → ' + (v / 100).toFixed(2) + ' V'; }
          if (it.b === 1 && it.r === 0x44) { s += '  → ' + fmtAh(v); }
          if (it.b === 1 && it.r === 0x1a) { s += '  → ' + fmtVer(v); }
          if (it.b === 1 && it.r === 0xa6) { s += '  → ' + v + ' A'; }
        }
        lines.push(s);
      });
      outEl.textContent = lines.join('\n');
    }
    var reading = false;
    async function readAll() {
      if (reading) { return; }
      reading = true;
      var sv = state.session;
      live = {};
      outEl.textContent = '读取中…';
      for (var i = 0; i < list.length; i++) {
        if (!sv || !sv.paired || !modalOpen) { break; }
        var it = list[i];
        for (var tryN = 0; tryN < 2; tryN++) {
          try { var x = await sv.readReg(it.b, it.r, 2, 220); live[k(it.b, it.r)] = x.value; break; } catch (e) { }
        }
      }
      draw();
      reading = false;
      var cur = live[k(1, 0xa6)];
      if (typeof cur === 'number' && !inp.value) { inp.value = String(cur); }
    }
    await readAll();
    $('#btnA6ReRead', sheet).addEventListener('click', function () { readAll(); });
    $('#btnA6Close', sheet).addEventListener('click', closeModal);
    $('#btnA6Copy', sheet).addEventListener('click', function () {
      copyText('【限流 0x01/0xA6】\n' + outEl.textContent + '\n\n' + (wrEl.textContent || ''));
    });
    function showConfirm(html, okText, op) {
      pendingOp = op;
      cfm.style.display = 'block';
      cfm.innerHTML = html + '<div class="field" style="margin-top:8px;flex-wrap:wrap">' +
        '<button class="btn primary" id="a6CfmOk" type="button" style="flex:1">' + okText + '</button>' +
        '<button class="btn" id="a6CfmCancel" type="button" style="flex:1">取消</button></div>';
      $('#a6CfmOk', cfm).addEventListener('click', function () {
        var fn = pendingOp; pendingOp = null; cfm.style.display = 'none'; cfm.innerHTML = '';
        if (fn) { fn(); }
      });
      $('#a6CfmCancel', cfm).addEventListener('click', function () {
        pendingOp = null; cfm.style.display = 'none'; cfm.innerHTML = '';
      });
    }
    async function doWrite(orig, nv) {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var bk = loadBk();
      if (!bk || typeof bk.val !== 'number') { bk = { val: orig, t: Date.now() }; saveBk(bk); }
      wrEl.textContent = '写入中…';
      var msg = '【写入】板 0x01 / 0xA6：原值 ' + orig + ' → ' + nv + ' A\n';
      try {
        var wr = await sv.writeReg(1, 0xa6, nv, 2, 900);
        msg += '写应答 status=' + wr.status + (wr.status === 0 || wr.status === 1 ? '（车端已确认）' : '（非 0/1，可能被拒绝）') + '\n';
      } catch (e) {
        msg += '写应答无回执（' + e.message + '）——以读回为准\n';
      }
      await sleepMs(250);
      try {
        var rb = await sv.readReg(1, 0xa6, 2, 700);
        live[k(1, 0xa6)] = rb.value;
        syncDisParam(rb.value, rb.value === nv);
        if (rb.value === nv) { msg += '读回 = ' + rb.value + ' A  ✔ 写入生效'; }
        else if (rb.value === orig) { msg += '读回 = ' + rb.value + ' A  ✘ 仍是原值（未生效或被拒绝）'; }
        else { msg += '读回 = ' + rb.value + ' A  ⚠ 与新旧值都不同'; }
      } catch (e2) {
        msg += '读回失败：' + e2.message;
      }
      wrEl.textContent = msg;
      draw();
      pushLog('限流 0x01/0xA6 写入：' + orig + ' → ' + nv + '，' + (msg.indexOf('✔') >= 0 ? '读回一致' : '读回未确认'));
      toast(msg.indexOf('✔') >= 0 ? '写入生效，读回一致' : '读回未确认，请看结果文字', 3200);
    }
    async function doRestore() {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var bk = loadBk();
      if (!bk || typeof bk.val !== 'number') { toast('没有备份'); return; }
      var want = bk.val;
      wrEl.textContent = '恢复原值中…';
      var msg = '【恢复原值】板 0x01 / 0xA6 ← ' + want + ' A\n';
      try { await sv.writeReg(1, 0xa6, want, 2, 900); } catch (e) { msg += '写应答无回执（以读回为准）\n'; }
      await sleepMs(280);
      try {
        var rb = await sv.readReg(1, 0xa6, 2, 700);
        live[k(1, 0xa6)] = rb.value;
        syncDisParam(rb.value, rb.value === want);
        if (rb.value === want) { msg += '读回 = ' + rb.value + ' A  ✔ 已恢复'; saveBk(null); }
        else { msg += '读回 = ' + rb.value + ' A  ✘ 未恢复'; }
      } catch (e2) {
        msg += '读回失败：' + e2.message;
      }
      wrEl.textContent = msg;
      draw();
      pushLog('限流 0x01/0xA6 恢复原值：' + want + '，' + (msg.indexOf('✔') >= 0 ? '成功' : '未确认'));
      toast(msg.indexOf('✔') >= 0 ? '已恢复原值' : '恢复未确认，请看结果文字', 3200);
    }
    $('#btnA6Write', sheet).addEventListener('click', function () {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开，请重新连接车辆'); return; }
      var cur = live[k(1, 0xa6)];
      if (typeof cur !== 'number') { toast('读不到 0xA6 当前值，请先点「重读」'); return; }
      var nv = parseInt(String(inp.value).replace(/[^0-9]/g, ''), 10);
      if (isNaN(nv) || nv < 1 || nv > 255) { toast('请填 1–255 的整数（常用 40–120）'); return; }
      if (nv === cur) { toast('新值和当前值相同，无需写入'); return; }
      if (Math.abs(nv - cur) > 120) { toast('改动太大（当前 ' + cur + 'A → ' + nv + 'A），请分小步改'); return; }
      showConfirm(
        '<b>⚠ 即将写入板 0x01 / 0xA6（限流，有风险）</b><br>' +
        '电流 / 限流：<b>' + cur + ' A → ' + nv + ' A</b>（寄存器 0x01/0xA6）<br>' +
        (nv > 120 ? '· 超过 120A 车端可能无回包<br>' : '') +
        '· 原值会先备份到本机，写后可点「恢复原值」<br>' +
        '· 请只在封闭场地、车辆静止时操作',
        '确认写入', function () { doWrite(cur, nv); });
    });
    $('#btnA6Restore', sheet).addEventListener('click', function () {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开，请重新连接车辆'); return; }
      var bk = loadBk();
      if (!bk || typeof bk.val !== 'number') { toast('本机没有 0xA6 的备份（要先写入一次才会备份）'); return; }
      showConfirm('<b>⚠ 即将把 板 0x01 / 0xA6 写回原值 ' + bk.val + ' A</b>', '确认恢复', doRestore);
    });
  }

  // ============================================================
  // ⑨ 候选参数待验证：集中列出目前已知/猜测的 板 0x02 候选（极速 / 转速百分比 / 轮周长 / 相电流表）
  // 全部为待验证猜测；写入共用 xc.b2backup（与 ⑥ 互通，可一键恢复原值）
  // ============================================================
  var CAND_LIST = [
    { sec: 'speed', reg: 0x09, sug: 65, ph: '52 → 65', name: '总极速限速（候选）',
      hyp: '原值 52 正好 = 官方极速 52 km/h。测试：52 → 65 → 断电重启后看 F 档极速/表显是否突破 52；完全不变则不是限速。' },
    { sec: 'speed', reg: 0x52, sug: 50, ph: '70 → 50', name: 'E 档速度/转速上限 %（候选）',
      hyp: '原值 70 ≈ E 26 ÷ C 38 = 0.68，猜是 E 档速度（或扭矩）上限百分比。测试：70 → 50，看 E 档极速是否按比例降到约 19 km/h，或只是加速变肉。' },
    { sec: 'speed', reg: 0x54, sug: 80, ph: '100 → 80', name: 'C / F 档速度/转速上限 %（候选）',
      hyp: '原值 100，猜 C、F 两档共用。测试：100 → 80，看 C/F 是否一起降到约 80%（38→30、52→42），E 不变。' },
    { sec: 'speed', reg: 0x53, sug: 14200, ph: '13412 → 14200', name: '轮周长（数值基本确认）',
      hyp: '13412 = 1341.2 mm（0.1 mm 单位，12 寸轮周长）。改大让表显车速/里程偏大（14200 约 +5.9%）；按转速限速时实际极速略降。' },
    { sec: 'speed', reg: 0x2c, sug: 20, ph: '40 → 20', name: '母线限流上限（候选）',
      hyp: '值 40 与 0xA6=40 一致，疑为母线限流/额定（硬件封顶 40A）。测试：40 → 20，看是否与把 0xA6 调到 20 效果一致。' },
    { sec: 'speed', reg: 0x28, sug: 5000, ph: '18020 → 5000', name: '十档表 1 · 第 7 格（疑相电流 180.2 A）',
      hyp: '表1 0x22–0x2B / 表2 0x3A–0x43 各 10 格，2660→25700（×0.01 = 26.6→257.0 A 等差）。0x28=18020 ≈ 180.2 A，与相线 160–180 A 上限吻合。测起步（0–30 是否变肉）；也测回收（看 DIS 0xBD 负功率），可能兼管电刹/回充相电流。整表测试用 ⑥。' },
    // —— 动能回收候选（测法：电量 70–85% SOC，后轮离地，加速后松把/捏刹，看 DIS 0xBD 负功率幅度）——
    { sec: 'regen', reg: 0x44, sug: 1, ph: '0 → 1', name: '电刹 / 回充等级（候选）',
      hyp: '单独一个 0，疑为回收/电刹等级或开关。测：0 → 1（无变化再试 2、3）→ 重启 → 后轮转起来松把/捏刹，看 0xBD 负功率是否变大、拖拽是否变强。' },
    { sec: 'regen', reg: 0x59, sug: 1, ph: '0 → 1（无变化再试 10）', name: '回充 / 滑行回收强度 候选 1',
      hyp: '0x59–0x5B 三个零之一，疑回充电流/回收强度。测：0 → 1（太小/无变化再试 10）→ 重启 → 看 0xBD 负功率与松把拖拽。' },
    { sec: 'regen', reg: 0x5a, sug: 1, ph: '0 → 1（无变化再试 10）', name: '回充 / 滑行回收强度 候选 2',
      hyp: '0x59–0x5B 三个零之一，疑回充电流/回收强度。测：0 → 1（太小/无变化再试 10）→ 重启 → 看 0xBD 负功率。' },
    { sec: 'regen', reg: 0x5b, sug: 1, ph: '0 → 1（无变化再试 10）', name: '回充 / 滑行回收强度 候选 3',
      hyp: '0x59–0x5B 三个零之一，疑回充电流/回收强度。测：0 → 1（太小/无变化再试 10）→ 重启 → 看 0xBD 负功率。' },
    { sec: 'regen', reg: 0x1d, sug: 1564, ph: '1574 → 1564（−10）', name: '回充电压阈值（候选）',
      hyp: '1574 × 0.05 ≈ 78.7 V，像回充/泄放电压阈值。测：1574 → 1564（−10）或 1584（+10）→ 重启 → 看回收是否提前/延后截止或 0xBD 负功率变化；改动小、可恢复。' },
    { sec: 'regen', reg: 0x55, sug: 0, ph: '1 → 0（高风险，放最后）', name: '四开关位之一（0x55–0x58 = 1,1,1,1）',
      hyp: '疑功能开关（回充使能 / TCS / HHC / 刹车断电等之一）。只动 0x55 一位 1→0，后轮离地测仪表报不报故障/功能变化，立刻恢复；其余 0x56–0x58 不提供写入，先别碰。' }
  ];
  var CAND_SEC_TITLES = {
    speed: '一、极速 / 转速 / 轮周长 / 相电流候选',
    regen: '二、动能回收候选（测法：电量 70–85% SOC，后轮离地，加速后松把/捏刹，看悬浮窗或 0xBD 的负功率）'
  };

  async function openCandidatesPanel() {
    stopLivePoll();
    state.monB2 = true; // 关闭弹层后自动恢复实时轮询
    var sheet = showModal(
      '<h2>⑨ 候选参数待验证</h2>' +
      '<div class="card" style="border-color:var(--warn);padding:8px 10px;margin-bottom:8px;font-size:12px;line-height:1.55">' +
      '  <b>⚠ 实车实测结论（2026-12-24）：</b>本页 0x02 候选（极速 0x09、转速 0x52/0x54、轮周长 0x53、母线 0x2C、十档表 0x28、回收 0x44/0x59–0x5B/0x1D、开关位 0x55）写入后<b>均无可观察效果</b>；目前车上唯一确认有效的是 <b>板 0x01 / 0xA6 母线限流（0–40A）</b>。下方卡片仅作记录，不必再试。' +
      '</div>' +
      '<p class="sub">备份与 ⑥ 共用（xc.b2backup）；卡片仍保留「写入并读回」供以后复查，但已实测无效，不需要再逐个试。</p>' +
      '<div id="candRows"></div>' +
      '<div id="candConfirm" style="display:none;margin-top:8px;padding:8px 10px;border:1px solid var(--warn);border-radius:10px;font-size:12px;line-height:1.55;color:var(--text);background:var(--card-2)"></div>' +
      '<div style="margin-top:8px;font-size:11px;color:var(--text-2);line-height:1.55">' +
      '  <b>只读观察项（不提供写入）：</b>板 0x02 的 0x10=49588、0x17=37107（未定性大数，等上面测完再看）、0x56–0x58（另外三个开关位，已并入最后一张 0x55 卡片说明）。' +
      '<br>  <b>十档表其余 19 格：</b>0x22–0x2B、0x3A–0x43 用 ⑥「参数表读写验证」单格或整表（整表 → 1000 看起步是否变肉）。' +
      '<br>  <b>板 0x01 / 0xA6（已确认）：</b>在「参数 → 限流」或「监控 → 车控」里调，0–40A，超 40 无效。' +
      '</div>' +
      '<div id="candOut" style="margin-top:8px;font-family:monospace;font-size:11px;line-height:1.55;white-space:pre-wrap;color:var(--ok);min-height:36px"></div>' +
      '<div class="sheet-actions" style="flex-wrap:wrap">' +
      '  <button class="btn" id="btnCandReRead" type="button" style="flex:1">重新读取</button>' +
      '  <button class="btn outline" id="btnCandRestore" type="button" style="flex:1">恢复全部原值</button>' +
      '  <button class="btn outline" id="btnCandClose" type="button" style="flex:1">关闭</button>' +
      '</div>'
    );
    var rowsEl = $('#candRows', sheet), outEl = $('#candOut', sheet), cfm = $('#candConfirm', sheet);
    var live = {}, rowRefs = {}, pending = null;
    function hex2(x) { return ('0' + (x & 0xff).toString(16).toUpperCase()).slice(-2); }
    function bkLoad() { try { return JSON.parse(localStorage.getItem('xc.b2backup') || '{}') || {}; } catch (e) { return {}; } }
    function bkSave(o) { try { localStorage.setItem('xc.b2backup', JSON.stringify(o)); } catch (e) { } }
    function showCfm(html, okText, fn) {
      pending = fn;
      cfm.style.display = 'block';
      cfm.innerHTML = html + '<div class="field" style="margin-top:8px;flex-wrap:wrap">' +
        '<button class="btn primary" id="candCfmOk" type="button" style="flex:1">' + okText + '</button>' +
        '<button class="btn" id="candCfmCancel" type="button" style="flex:1">取消</button></div>';
      $('#candCfmOk', cfm).addEventListener('click', function () {
        var f = pending; pending = null; cfm.style.display = 'none'; cfm.innerHTML = '';
        if (f) { f(); }
      });
      $('#candCfmCancel', cfm).addEventListener('click', function () {
        pending = null; cfm.style.display = 'none'; cfm.innerHTML = '';
      });
    }

    var lastSec = '';
    CAND_LIST.forEach(function (c) {
      if (c.sec !== lastSec) {
        lastSec = c.sec;
        rowsEl.appendChild(el('div', { class: 'set-label', style: 'margin:10px 0 4px', text: CAND_SEC_TITLES[c.sec] || c.sec }));
      }
      var valEl = el('span', { style: 'font-family:monospace;font-weight:700', text: '读…' });
      var inp = el('input', { type: 'text', inputmode: 'numeric', placeholder: '建议 ' + c.ph, style: 'width:118px', value: String(c.sug) });
      var btn = el('button', { class: 'btn primary', type: 'button', text: '写入并读回', style: 'flex:1' });
      var resEl = el('div', { style: 'display:none;margin-top:6px;font-size:11px;font-family:monospace;white-space:pre-wrap;color:var(--text-2)' });
      var card = el('div', { class: 'card', style: 'padding:8px 10px;margin-bottom:6px;opacity:.86' },
        el('div', { style: 'display:flex;align-items:center;gap:6px;flex-wrap:wrap' },
          el('b', { text: '板 0x02 / 0x' + hex2(c.reg) + ' · ' + c.name }),
          el('span', { style: 'font-size:10px;padding:1px 6px;border-radius:6px;border:1px solid var(--line);color:var(--text-2);white-space:nowrap', text: '已实测无效' }),
          el('span', { style: 'margin-left:auto' }, el('span', { class: 'sub', text: '当前 ' }), valEl)
        ),
        el('div', { class: 'sub', style: 'margin:4px 0 0;font-size:11px;line-height:1.5', text: c.hyp }),
        el('div', { class: 'field', style: 'margin-top:6px;flex-wrap:wrap' },
          el('span', { class: 'sub', style: 'font-size:11px;white-space:nowrap', text: '建议 ' + c.ph + '：' }),
          inp, btn),
        resEl
      );
      rowsEl.appendChild(card);
      rowRefs[c.reg] = { valEl: valEl, inp: inp, resEl: resEl };
      btn.addEventListener('click', function () { askWrite(c, inp); });
    });

    async function readAllVals() {
      var sv = state.session;
      if (!sv || !sv.paired) {
        outEl.textContent = '未连接车辆：请先返回点「连接车辆」完成认证后再进来';
        CAND_LIST.forEach(function (c) { rowRefs[c.reg].valEl.textContent = '未连车'; });
        return;
      }
      outEl.textContent = '读取中…';
      for (var i = 0; i < CAND_LIST.length; i++) {
        var c = CAND_LIST[i], v = null;
        if (!state.session || !state.session.paired) { break; }
        try { var r = await sv.readReg(2, c.reg, 2, 600); v = r.value; } catch (e) { v = null; }
        live[c.reg] = (typeof v === 'number') ? v : null;
        rowRefs[c.reg].valEl.textContent = (typeof v === 'number') ? String(v) : '无应答';
      }
      outEl.textContent = '已读取当前值（板 0x02）。按卡片里的「建议」值写入 → 确认 → 读回生效 → 断电重启后测车。';
    }

    function askWrite(c, inp) {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开，请重新连接车辆'); return; }
      var cur = live[c.reg];
      if (typeof cur !== 'number') { toast('该地址当前无应答/未读到，先点「重新读取」'); return; }
      var nv = parseInt(String(inp.value).replace(/[^0-9]/g, ''), 10);
      if (isNaN(nv) || nv < 0 || nv > 65535) { toast('新值必须是 0–65535 的整数'); return; }
      if (nv === cur) { toast('新值与当前值相同，无需写入'); return; }
      if (Math.abs(nv - cur) > 20000) { toast('单次改动过大（>20000），请按建议值小步测试'); return; }
      showCfm(
        '<b>⚠ 即将写入 板 0x02 / 0x' + hex2(c.reg) + '（' + c.name + '）</b><br>' +
        '当前 <b>' + cur + '</b> → 新值 <b>' + nv + '</b>（Δ ' + (nv > cur ? '+' : '') + (nv - cur) + '）<br>' +
        '· 含义是<b>待验证猜测</b>；原值先备份本机（与 ⑥ 共用，可「恢复全部原值」）<br>' +
        '· 写入后请断电重启再测车，测完恢复原值；车辆静止、后轮离地/封闭场地',
        '确认写入', function () { doTestWrite(c, nv); });
    }

    async function doTestWrite(c, nv) {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var cur = live[c.reg];
      var rec = rowRefs[c.reg];
      var bk = bkLoad();
      if (typeof cur === 'number' && bk[c.reg] === undefined) { bk[c.reg] = cur; bkSave(bk); }
      var msg = '【写入】板 0x02 / 0x' + hex2(c.reg) + '（' + c.name + '）：' + cur + ' → ' + nv + '\n';
      rec.resEl.style.display = 'block';
      rec.resEl.textContent = '写入中…';
      try {
        var wr = await sv.writeReg(2, c.reg, nv, 2, 700);
        msg += '写应答 status=' + wr.status + (wr.status === 0 || wr.status === 1 ? '（车端已确认）' : '（非 0/1，可能被拒绝）') + '\n';
      } catch (e) {
        msg += '写应答无回执（' + e.message + '）——以读回为准\n';
      }
      await sleepMs(250);
      try {
        var rb = await sv.readReg(2, c.reg, 2, 600);
        live[c.reg] = rb.value;
        rec.valEl.textContent = String(rb.value);
        if (rb.value === nv) { msg += '读回 = ' + rb.value + ' ✔ 写入生效（请断电重启后测车）'; }
        else if (rb.value === cur) { msg += '读回 = ' + rb.value + ' ✘ 仍是原值（未生效或被拒绝）'; }
        else { msg += '读回 = ' + rb.value + ' ⚠ 与新旧值都不同'; }
      } catch (e2) {
        msg += '读回失败：' + e2.message;
      }
      rec.resEl.textContent = msg;
      outEl.textContent = msg;
      pushLog('候选参数写入：0x' + hex2(c.reg) + ' ' + cur + ' → ' + nv + '，' + (msg.indexOf('✔') >= 0 ? '读回一致' : '读回未确认'));
      toast(msg.indexOf('✔') >= 0 ? '写入生效，读回一致；断电重启后测车' : '读回未确认，请看卡片下方结果', 3600);
    }

    async function restoreAll() {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var bk = bkLoad();
      var regs = Object.keys(bk).map(Number);
      if (!regs.length) { toast('本机没有板 0x02 的备份，无需恢复'); return; }
      var lines = ['【恢复原值】板 0x02 共 ' + regs.length + ' 个地址'];
      for (var i = 0; i < regs.length; i++) {
        var reg = regs[i], want = bk[reg], noAck = false;
        try { await sv.writeReg(2, reg, want, 2, 700); } catch (e) { noAck = true; }
        await sleepMs(260);
        var line = '0x' + hex2(reg) + ' ← ' + want + '：';
        try {
          var rb = await sv.readReg(2, reg, 2, 700);
          if (rb.value === want) {
            line += '读回 ' + rb.value + ' ✔ 已恢复' + (noAck ? '（写无回执）' : '');
            delete bk[reg];
            if (rowRefs[reg]) { live[reg] = want; rowRefs[reg].valEl.textContent = String(want); }
          } else { line += '读回 ' + rb.value + ' ✘ 未恢复'; }
        } catch (e2) {
          line += '读回失败：' + e2.message;
        }
        lines.push(line);
        outEl.textContent = lines.join('\n');
      }
      bkSave(bk);
      pushLog('候选参数恢复原值：' + (Object.keys(bk).length ? '仍有未恢复项' : '全部恢复完成'));
      toast(Object.keys(bk).length ? '部分地址未恢复成功，请查看结果' : '已全部恢复原值，请断电重启', 3200);
    }

    $('#btnCandReRead', sheet).addEventListener('click', function () { readAllVals(); });
    $('#btnCandClose', sheet).addEventListener('click', closeModal);
    $('#btnCandRestore', sheet).addEventListener('click', function () {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var bk = bkLoad();
      var regs = Object.keys(bk).map(Number);
      if (!regs.length) { toast('本机没有板 0x02 的备份'); return; }
      showCfm('<b>⚠ 即将把备份的板 0x02 地址写回原值</b><br>' + regs.map(function (rr) { return '0x' + hex2(rr) + ' ← ' + bk[rr]; }).join('，'),
        '确认恢复', restoreAll);
    });
    await readAllVals();
  }

  // ⑧ DIS（板 0x01）0x00–0xFF 全量读写：读出全部有应答寄存器，任意地址可写；写前备份原值，可一键全部恢复
  async function openDisRW() {
    stopLivePoll();
    state.monB2 = true; // 关闭弹层后自动恢复实时轮询
    var sheet = showModal(
      '<h2>⑧ DIS 0x01 全量读写</h2>' +
      '<p class="sub">把 板 0x01（DIS）0x00–0xFF 所有有应答的寄存器读出来（约 240 个，需十几秒）。任选地址填新值写入并读回；写入前自动把原值备份到本机，可随时「恢复全部原值」。<b>写 DIS 参数有风险</b>，请逐项确认。</p>' +
      '<div id="disOut" style="font-family:monospace;font-size:11px;line-height:1.55;white-space:pre-wrap;color:var(--text-2);max-height:150px;overflow:auto">读取中…</div>' +
      '<div class="set-group" style="margin-top:8px">' +
      '  <div class="set-label">单地址读写 <small>选中地址 → 填新值 → 写入并读回</small></div>' +
      '  <div class="field" style="margin-top:4px;flex-wrap:wrap">' +
      '    <select id="disSel" style="flex:1;min-width:150px"></select>' +
      '    <input id="disVal" type="text" inputmode="numeric" placeholder="新值 0–65535" style="width:110px">' +
      '  </div>' +
      '  <div class="field" style="margin-top:6px;flex-wrap:wrap">' +
      '    <button id="btnDisWrite" class="btn primary" type="button" style="flex:1">写入并读回</button>' +
      '    <button id="btnDisRestore" class="btn outline" type="button" style="flex:1">恢复全部原值</button>' +
      '  </div>' +
      '  <div id="disCfm" style="display:none;margin-top:8px;padding:8px 10px;border:1px solid var(--warn);border-radius:10px;font-size:12px;line-height:1.55;color:var(--text);background:var(--card-2)"></div>' +
      '</div>' +
      '<div id="disWrOut" style="font-family:monospace;font-size:11px;line-height:1.6;white-space:pre-wrap;color:var(--ok);min-height:46px"></div>' +
      '<div class="sheet-actions" style="flex-wrap:wrap">' +
      '  <button class="btn" id="btnDisReRead" type="button" style="flex:1">重读全部</button>' +
      '  <button class="btn" id="btnDisCopy" type="button" style="flex:1">复制结果</button>' +
      '  <button class="btn outline" id="btnDisClose" type="button" style="flex:1">关闭</button>' +
      '</div>'
    );
    var outEl = $('#disOut', sheet), wrEl = $('#disWrOut', sheet), sel = $('#disSel', sheet), inp = $('#disVal', sheet), cfm = $('#disCfm', sheet);
    var live = {}, pendingOp = null, bkKey = 'xc.disBackup';
    function hex2(x) { return ('0' + x.toString(16).toUpperCase()).slice(-2); }
    function loadBk() { try { return JSON.parse(localStorage.getItem(bkKey) || '{}') || {}; } catch (e) { return {}; } }
    function saveBk(o) {
      try {
        if (!o || !Object.keys(o).length) { localStorage.removeItem(bkKey); }
        else { localStorage.setItem(bkKey, JSON.stringify(o)); }
      } catch (e) { }
    }
    function draw() {
      var regs = Object.keys(live).map(Number).sort(function (a, b) { return a - b; });
      var lines = [];
      for (var i = 0; i < regs.length; i += 4) {
        var seg = [];
        for (var j = i; j < i + 4 && j < regs.length; j++) {
          var rr = regs[j];
          seg.push('0x' + hex2(rr) + '=' + ('     ' + live[rr]).slice(-5));
        }
        lines.push(seg.join('  '));
      }
      outEl.textContent = regs.length ? ('有应答 ' + regs.length + ' 个（板 0x01）\n' + lines.join('\n')) : '没有读到任何应答';
    }
    function fillSel(pick) {
      var prev = sel.value;
      sel.innerHTML = '';
      Object.keys(live).map(Number).sort(function (a, b) { return a - b; }).forEach(function (rr) {
        sel.appendChild(el('option', { value: String(rr), text: '0x' + hex2(rr) + ' · 当前 ' + live[rr] }));
      });
      var want = pick !== undefined && pick !== '' ? String(pick) : prev;
      if (want && sel.querySelector('option[value="' + want + '"]')) { sel.value = want; }
      else if (sel.querySelector('option[value="166"]')) { sel.value = '166'; }
      if (sel.value && !inp.value) { inp.value = String(live[Number(sel.value)]); }
    }
    var reading = false;
    async function readAll() {
      if (reading) { return; }
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      reading = true;
      live = {};
      outEl.textContent = '读取中… 0/256';
      for (var reg = 0; reg <= 0xff; reg++) {
        if (!sv.paired || !modalOpen) { break; }
        var val; // 注意 var 会提升：必须每轮清空，否则读失败会沿用上一个地址的值
        val = undefined;
        for (var tryN = 0; tryN < 2; tryN++) {
          try { var x = await sv.readReg(1, reg, 2, 150); val = x.value; break; } catch (e) { }
        }
        if (typeof val === 'number') { live[reg] = val; }
        if (reg % 16 === 15) { outEl.textContent = '读取中… ' + (reg + 1) + '/256（已有应答 ' + Object.keys(live).length + '）'; }
      }
      draw();
      fillSel();
      reading = false;
      pushLog('DIS 0x01 全量读取：' + Object.keys(live).length + ' 个地址有应答');
    }
    sel.addEventListener('change', function () {
      var rr = Number(sel.value);
      if (typeof live[rr] === 'number') { inp.value = String(live[rr]); }
    });
    function showConfirm(html, okText, op) {
      pendingOp = op;
      cfm.style.display = 'block';
      cfm.innerHTML = html + '<div class="field" style="margin-top:8px;flex-wrap:wrap">' +
        '<button class="btn primary" id="disCfmOk" type="button" style="flex:1">' + okText + '</button>' +
        '<button class="btn" id="disCfmCancel" type="button" style="flex:1">取消</button></div>';
      $('#disCfmOk', cfm).addEventListener('click', function () {
        var fn = pendingOp; pendingOp = null; cfm.style.display = 'none'; cfm.innerHTML = '';
        if (fn) { fn(); }
      });
      $('#disCfmCancel', cfm).addEventListener('click', function () {
        pendingOp = null; cfm.style.display = 'none'; cfm.innerHTML = '';
      });
    }
    async function execWrite(reg, cur, nv) {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var bk = loadBk();
      if (bk[reg] === undefined) { bk[reg] = cur; saveBk(bk); }
      wrEl.textContent = '写入中…';
      var msg = '【写入】0x01/0x' + hex2(reg) + '：原值 ' + cur + ' → ' + nv + '\n';
      try {
        var wr = await sv.writeReg(1, reg, nv, 2, 900);
        msg += '写应答 status=' + wr.status + (wr.status === 0 || wr.status === 1 ? '（车端已确认）' : '（非 0/1，可能被拒绝）') + '\n';
      } catch (e) {
        msg += '写应答无回执（' + e.message + '）——以读回为准\n';
      }
      await sleepMs(250);
      try {
        var rb = await sv.readReg(1, reg, 2, 700);
        live[reg] = rb.value;
        if (reg === 0xa6) { syncDisParam(rb.value, rb.value === nv); }
        if (rb.value === nv) { msg += '读回 = ' + rb.value + '  ✔ 写入生效'; }
        else if (rb.value === cur) { msg += '读回 = ' + rb.value + '  ✘ 仍是原值（未生效或被拒绝）'; }
        else { msg += '读回 = ' + rb.value + '  ⚠ 与新旧值都不同'; }
      } catch (e2) {
        msg += '读回失败：' + e2.message;
      }
      wrEl.textContent = msg;
      draw(); fillSel(sel.value);
      pushLog('DIS 0x01 写入：0x' + hex2(reg) + ' → ' + nv + '，' + (msg.indexOf('✔') >= 0 ? '读回一致' : '读回未确认'));
      toast(msg.indexOf('✔') >= 0 ? '写入生效，读回一致' : '读回未确认，请看结果文字', 3200);
    }
    async function execRestore() {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开'); return; }
      var bk = loadBk();
      var regs = Object.keys(bk).map(Number);
      if (!regs.length) { toast('本机没有备份过任何写入，无需恢复'); return; }
      var out = ['【恢复原值】共 ' + regs.length + ' 个地址'];
      wrEl.textContent = '恢复原值中 0/' + regs.length + '…';
      for (var j = 0; j < regs.length; j++) {
        var reg = regs[j], want = bk[reg];
        var noAck = false;
        wrEl.textContent = '恢复原值中 ' + (j + 1) + '/' + regs.length + '…';
        try { await sv.writeReg(1, reg, want, 2, 700); } catch (e) { noAck = true; }
        await sleepMs(260);
        var line = '0x' + hex2(reg) + ' ← ' + want + '：';
        try {
          var rb = await sv.readReg(1, reg, 2, 700);
          live[reg] = rb.value;
          if (reg === 0xa6) { syncDisParam(rb.value, rb.value === want); }
          if (rb.value === want) { line += '读回 ' + rb.value + ' ✔ 已恢复' + (noAck ? '（无回执）' : ''); delete bk[reg]; }
          else { line += '读回 ' + rb.value + ' ✘ 未恢复' + (noAck ? '（无回执）' : ''); }
        } catch (e2) {
          line += '读回失败：' + e2.message;
        }
        out.push(line);
        wrEl.textContent = out.join('\n');
      }
      saveBk(bk);
      draw(); fillSel(sel.value);
      pushLog('DIS 0x01 恢复原值：' + (Object.keys(bk).length ? '仍有未恢复项' : '全部恢复完成'));
      toast(Object.keys(bk).length ? '部分地址未恢复成功，请查看结果' : '已全部恢复原值', 3200);
    }
    $('#btnDisClose', sheet).addEventListener('click', closeModal);
    $('#btnDisReRead', sheet).addEventListener('click', function () { readAll(); });
    $('#btnDisCopy', sheet).addEventListener('click', function () {
      copyText('【DIS 0x01 全量寄存器】\n' + outEl.textContent + '\n\n' + (wrEl.textContent || ''));
    });
    $('#btnDisWrite', sheet).addEventListener('click', function () {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开，请重新连接车辆'); return; }
      var reg = Number(sel.value);
      var cur = live[reg];
      if (typeof cur !== 'number') { toast('该地址当前值未知，请先点「重读全部」'); return; }
      var nv = parseInt(String(inp.value).replace(/[^0-9]/g, ''), 10);
      if (isNaN(nv) || nv < 0 || nv > 65535) { toast('新值必须是 0–65535 的整数'); return; }
      if (nv === cur) { toast('新值和当前值相同，无需写入'); return; }
      showConfirm(
        '<b>⚠ 即将写入 板 0x01（DIS）/ 0x' + hex2(reg) + '</b><br>' +
        '寄存器 0x' + hex2(reg) + '：<b>' + cur + '</b> → <b>' + nv + '</b>（Δ ' + (nv - cur > 0 ? '+' : '') + (nv - cur) + '）<br>' +
        '· 原值会先备份到本机，可随时点「恢复全部原值」写回<br>' +
        '· DIS 板寄存器含义多数未确认，写错可能影响仪表显示、限速、电量等<br>' +
        '· 请只在车辆静止、封闭场地时操作',
        '确认写入', function () { execWrite(reg, cur, nv); });
    });
    $('#btnDisRestore', sheet).addEventListener('click', function () {
      var sv = state.session;
      if (!sv || !sv.paired) { toast('连接已断开，请重新连接车辆'); return; }
      var bk = loadBk();
      var regs = Object.keys(bk).map(Number);
      if (!regs.length) { toast('本机没有备份过任何写入，无需恢复'); return; }
      var desc = regs.slice(0, 12).map(function (rr) { return '0x' + hex2(rr) + ' ← ' + bk[rr]; }).join('，') + (regs.length > 12 ? ' 等 ' + regs.length + ' 个' : '');
      showConfirm('<b>⚠ 即将把之前写入过的 ' + regs.length + ' 个地址写回原值</b><br>' + desc, '确认恢复', execRestore);
    });
    await readAll();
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
      '  <p class="sub" style="margin:0">打开本工具时须先阅读并同意启动声明。「母线限流（DIS 0x01/0xA6）」走固定实车寄存器，写入后自动读回校验；其余参数为参考预设（暂无实车寄存器），仅保存在本机，不会写入车辆。因参数设置不当造成的后果由使用者自行承担。</p>' +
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
    var btnC = $('#btnConnect');
    if (!btnC) { return; }
    btnC.disabled = false;
    // 车型识别结果展示在连接条
    var cm = $('#connModel');
    if (cm) {
      var am = activeModel();
      if (state.mode === 'ble' && am && am.model) {
        cm.textContent = am.auto ? '已识别：' + am.model.name : am.model.name;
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
    } else {
      setChip('', '未连接');
      btnC.textContent = '连接车辆';
      btnC.classList.add('primary'); btnC.classList.remove('outline');
    }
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

  // ---------- 读参数（只读标定了实车寄存器的项，如 DIS 0x01/0xA6 母线限流） ----------
  async function pullParams() {
    var s = state.session;
    if (!s || !s.paired) { return; }
    stopLivePoll();
    var rp = realParams();
    var ok = 0, got = [], firstFail = null;
    pushLog('开始读取实车参数：' + rp.map(function (p) {
      return p.title + '（板 0x' + hexUp(p.real.board) + ' / 寄存器 0x' + hexUp(p.real.reg) + '）';
    }).join('、'));
    for (var i = 0; i < rp.length; i++) {
      var p = rp[i];
      if (state.session !== s || !s.paired) { break; }
      try {
        var v = await readRealParam(s, p, 700);
        if (typeof v === 'number' && isFinite(v)) {
          state.values[p.id] = roundTo(clamp(v, p.min, p.max), p.dec);
          ok++;
          got.push(p.title.replace(/（.*?）/g, '') + ' = ' + valueText(p, state.values[p.id]));
          updateRow(p.id);
        } else { firstFail = '读回值无效'; }
      } catch (e) {
        if (!firstFail) {
          firstFail = '板 0x' + hexUp(p.real.board) + ' / 0x' + hexUp(p.real.reg) + '：' + e.message;
        }
      }
    }
    if (ok > 0) {
      saveValues();
      state.synced = snapshot();
      state.writtenFlag = false;
      refreshSync();
      updateLiveTiles();
      pushLog('读取完成：实车参数已同步（' + got.join('，') + '）', 'ok');
      toast('已从车辆读取：' + got.join('，'), 2800);
    } else {
      pushLog('实车参数读取无应答' + (firstFail ? '（' + firstFail + '）' : '') + '：界面保留本机数值', 'err');
      toast('车辆未返回限流寄存器 0xA6，已保留本机数值（可重连重试）', 4200);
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
    // 板 0x01 / 0xA6：小陈（XiaoChen）里的「电流 / 限流」寄存器（小陈用滑块直接写它）
    if (state.session === s && s.paired) {
      try {
        var ra6 = await s.readReg(1, 0xa6, 2, 260);
        out.limitI = ra6.value; got++;
      } catch (e) { }
    }
    // 板 0x02（原厂控制器）实车标定：0x8E=电压×32，0x90×2.82≈功率W（仪表1515W@537）
    if (state.session === s && s.paired) {
      try {
        var r8e = await s.readReg(2, 0x8e, 2, 260);
        var v2 = r8e.value / 32;
        if (v2 > 20 && v2 < 120) { out.volt = v2; got++; }
      } catch (e) { }
      try {
        var r90 = await s.readReg(2, 0x90, 2, 260);
        var p2 = r90.value * 2.82;
        if (p2 >= 0 && p2 < 30000) {
          out.power = Math.round(p2);
          out.busI = Math.round(p2 / (out.volt || 79.4) * 10) / 10; // 母线电流=功率/电压
          got++;
        }
      } catch (e) { }
    }
    state.liveBusy = false;
    if (state.session !== s) { return; }
    if (got > 0) {
      state.liveFails = 0;
      if (state.liveFrom !== 'ble') { state.liveFrom = 'ble'; updateLiveSource(); pushLog('实时寄存器读取成功（DIS 0x01 + 控制器 0x02 标定）'); }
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

  // ---------- 写入实车寄存器（只写 p.real 标定的项：板 0x01 DIS / 0xA6 母线限流） ----------
  async function writeFlash() {
    if (state.busy) { return; }
    var ids = dirtyIds();
    if (state.mode === 'sim') {
      state.busy = 'write'; refreshSync();
      var ft = $('#flashText'); ft.textContent = '模拟写入中…';
      await new Promise(function (r) { setTimeout(r, 650); });
      state.synced = snapshot(); state.writtenFlag = true;
      state.busy = false; ft.textContent = '写入 Flash*'; refreshSync();
      pushLog('模拟写入：' + (ids.length || XP.params.length) + ' 项参数（演示，未连接真实车辆）', 'ok');
      toast('模拟模式：已模拟写入 ' + (ids.length || XP.params.length) + ' 项（未操作真实车辆）', 3000);
      return;
    }
    if (state.mode !== 'ble' || !state.session || !state.session.paired) {
      toast('请先点「连接车辆」完成蓝牙认证；没有车辆可点「模拟演示」体验写入流程', 3200);
      return;
    }
    var list = realParams().filter(function (p) { return !ids.length || ids.indexOf(p.id) >= 0; });
    var skipped = XP.params.filter(function (p) { return !p.real && ids.indexOf(p.id) >= 0; });
    if (!list.length) {
      if (skipped.length) {
        toast('这 ' + skipped.length + ' 项是参考预设（暂无实车寄存器），没有写入车辆；目前只有「母线限流 DIS 0x01/0xA6」可实车写入', 4800);
      } else if (state.writtenFlag) {
        toast('参数已写入车辆，请断电重启控制器后生效', 3200);
      } else {
        toast('没有待写入的实车参数');
      }
      return;
    }
    var lines = list.map(function (p) {
      return '· ' + p.title + '：' + valueText(p, state.values[p.id]) +
        '（板 0x' + hexUp(p.real.board) + ' / 寄存器 0x' + hexUp(p.real.reg) + '）';
    });
    var go = await confirmDialog('写入实车寄存器',
      '即将写入 ' + list.length + ' 项实车寄存器（写后自动读回，读回一致才算生效）：\n' + lines.join('\n') + '\n\n' +
      '· 写入前自动备份原值到本机（可在限流页或设置里恢复原值）\n' +
      '· 写入期间请保持车辆静止并靠近车辆\n' +
      '· 0xA6 是否真的限制放流，需写入后实测功率 / 极速确认\n' +
      '· 参数异常可能导致控制器工作异常，请确认后再写入' +
      (skipped.length ? '\n· 另有 ' + skipped.length + ' 项是参考预设（暂无实车寄存器），本次不会写入' : ''),
      '确认写入', '取消');
    if (!go) { return; }
    stopLivePoll();
    state.busy = 'write';
    var ft2 = $('#flashText'), fb = $('#btnFlash');
    fb.disabled = true;
    refreshSync();
    var done = 0, failed = [];
    for (var i = 0; i < list.length; i++) {
      var p = list[i];
      if (!state.session || !state.session.paired) { break; }
      ft2.textContent = '写入中 ' + (i + 1) + '/' + list.length;
      var nv = state.values[p.id];
      var raw = XP.enc(p, nv) & 0xffff;
      var bk = loadA6Backup();
      try {
        if (!bk || typeof bk.val !== 'number') {
          try {
            var orig = await readRealParam(state.session, p, 700);
            if (typeof orig === 'number' && isFinite(orig)) { saveA6Backup(orig); }
          } catch (e0) {
            pushLog('写前读取原值失败（不阻止写入）：' + e0.message, 'err');
          }
        }
        try {
          var wr = await state.session.writeReg(p.real.board, p.real.reg, raw, p.real.len || 2, 900);
          pushLog('写入 ' + p.title.replace(/（.*?）/g, '') + ' ← ' + valueText(p, nv) + '（raw 0x' + raw.toString(16) + '），写应答 status=' + wr.status);
        } catch (e1) {
          pushLog('写应答无回执（' + e1.message + '）——以读回为准', 'err');
        }
        await sleepMs(260);
        var rb = await readRealParam(state.session, p, 800);
        if (rb === nv) {
          done++;
          state.synced = state.synced || {};
          state.synced[p.id] = nv;
          state.writtenFlag = true;
          updateRow(p.id);
          pushLog('读回 ' + valueText(p, rb) + ' ✔ 写入生效', 'ok');
        } else {
          failed.push(p.title.replace(/（.*?）/g, '') + ' 读回 ' + valueText(p, rb) + '（目标 ' + valueText(p, nv) + '）');
          pushLog('读回 ' + valueText(p, rb) + ' ✘ 未达到目标值 ' + valueText(p, nv), 'err');
          if (typeof rb === 'number' && isFinite(rb)) { syncDisParam(rb, false); }
        }
      } catch (e) {
        failed.push(p.title.replace(/（.*?）/g, '') + '：' + e.message);
        pushLog('写入失败：' + e.message, 'err');
      }
    }
    ft2.textContent = '写入 Flash*';
    fb.disabled = false;
    state.busy = false;
    refreshSync();
    if (done && !failed.length) {
      toast('写入生效（读回一致）：' + list.map(function (p) { return p.title.replace(/（.*?）/g, '') + ' ' + valueText(p, state.values[p.id]); }).join('；') +
        (skipped.length ? '。另有 ' + skipped.length + ' 项参考预设未写入' : ''), 4600);
    } else if (done) {
      toast('部分生效；未生效：' + failed.join('；'), 4800);
    } else {
      toast('未生效：' + (failed.join('；') || '车端无应答或读回不一致'), 4800);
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
    var realDirty = ids.filter(function (id) { var p = XP.byId[id]; return !!(p && p.real); });
    var legacyCount = ids.length - realDirty.length;
    if (!realDirty.length) {
      toast('这 ' + legacyCount + ' 项改动是参考预设（暂无实车寄存器），不会写入车辆；目前只有「母线限流 DIS 0x01/0xA6」可实车写入', 4600);
      return;
    }
    var names = realDirty.slice(0, 5).map(function (id) {
      var p = XP.byId[id];
      return p.title.replace(/（.*?）/g, '') + ' ' + valueText(p, state.values[id]);
    });
    toast('待写入实车寄存器 ' + realDirty.length + ' 项：' + names.join('；') + (realDirty.length > 5 ? ' 等' : '') +
      (legacyCount ? '（另有 ' + legacyCount + ' 项参考预设不会写入）' : '') + '。点「写入 Flash*」提交', 4200);
  }

  function bind() {
    $('#btnTheme').addEventListener('click', cycleTheme);
    $('#btnBack').addEventListener('click', openAbout);
    $('#btnSettings').addEventListener('click', openSettings);
    $('#btnConnect').addEventListener('click', connectBle);
    var simBtn = $('#btnSim');
    if (simBtn) {
      simBtn.addEventListener('click', function () {
        if (state.mode === 'sim') { stopSim(); toast('已退出模拟演示'); }
        else { startSim(); }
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
"""#

    static let shimJs: String = #"""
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
"""#

}
