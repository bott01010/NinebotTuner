// 网页版截图脚本（配合 web_snaps.js 使用）
module.exports = [
  { name: 'legal', eval: 'JSON.stringify({legal: !document.getElementById("legal").classList.contains("hide"), items: document.querySelectorAll(".legal-list li").length, agree: document.getElementById("legalAgree").textContent.trim()})', print: true, wait: 250, shot: 'legal_warn' },
  { name: 'legal-agree', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'init', eval: '({theme: document.documentElement.dataset.theme, rows: Object.keys(window.__xcDebug||{}).length, title: document.title, sections: document.querySelectorAll(".section").length, rows: document.querySelectorAll(".row").length, err: window.__errs||[]})', print: true, wait: 200 },
  { name: 'dark-top', shot: 'dark_top' },
  { name: 'dark-stats', eval: 'window.scrollTo(0, 330)', wait: 200, shot: 'dark_sample2' },
  { name: 'dark-gear', eval: 'document.querySelector(\'[data-sec="gear"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-60)', wait: 250, shot: 'dark_gear' },
  { name: 'dark-brake', eval: 'document.querySelector(\'[data-sec="brake"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-60)', wait: 250, shot: 'dark_brake' },
  { name: 'sim-start', eval: 'document.getElementById("btnSim").click(); "ok"', wait: 1700 },
  { name: 'sim-live', eval: 'document.querySelector(\'[data-sec="live"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64)', wait: 2500, shot: 'dark_live_sim', print: false },
  { name: 'sim-live-state', eval: 'JSON.stringify(document.querySelectorAll("#liveTiles, .live-tile").length) + " | " + Array.from(document.querySelectorAll(".live-tile .v")).map(e=>e.textContent.trim()).join(", ") + " | " + document.getElementById("liveSrc").textContent', print: true },
  { name: 'sim-change', eval: 'document.querySelector(\'[data-sec="gear"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64); "ok"', wait: 200 },
  { name: 'sim-change2', eval: 'document.querySelector(".gear-chip[data-gear=\\"S\\"]").click(); "ok"', wait: 300, shot: 'dark_gear_S' },
  { name: 'light-gear', scheme: 'light', eval: 'document.querySelector(\'[data-sec="gear"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64)', wait: 300, shot: 'light_gear' },
  { name: 'light-top', eval: 'window.scrollTo(0,0)', wait: 250, shot: 'light_top' },
  { name: 'light-throttle', eval: 'document.querySelector(\'[data-sec="throttle"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64)', wait: 250, shot: 'light_throttle' },
  { name: 'light-sample-mid', eval: 'document.querySelector(\'[data-sec="sample"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64); window.scrollBy(0, 430)', wait: 250, shot: 'light_sample_mid' },
  { name: 'light-bottom', eval: 'window.scrollTo(0, document.body.scrollHeight)', wait: 250, shot: 'light_bottom' },
  { name: 'open-settings', eval: 'document.getElementById("btnSettings").click(); "ok"', wait: 350, shot: 'light_settings' },
  { name: 'close-settings', eval: 'document.querySelector(\'[data-act="close"]\').click(); "ok"', wait: 250 },
  { name: 'dark-throttle', scheme: 'dark', eval: 'document.querySelector(\'[data-sec="throttle"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64)', wait: 250, shot: 'dark_throttle' },
  { name: 'open-log', eval: 'document.getElementById("btnSettings").click(); setTimeout(()=>document.getElementById("btnOpenLog").click(), 100); "ok"', wait: 500, shot: 'dark_log' }
];
