module.exports = [
  { name: 'legal-agree', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'fresh', eval: 'JSON.stringify({st: document.getElementById("smpSt").textContent, pct: document.getElementById("smpPct").textContent, badge: document.querySelector(".sample-banner .badge-ok").className, tiles: Array.from(document.querySelectorAll(\'[data-sec="sample"] .tile .v\')).map(function(e){return e.textContent.trim()}), hall: document.getElementById("hallRight").textContent, applyDisabled: document.querySelector("[data-id=apply]") ? true : document.querySelector(".btn-apply").disabled, note: document.querySelector(".sample-note").textContent.slice(0,30)})', print: true, shot: 'idle_sample' },
  { name: 'autoidle', eval: 'document.querySelector(".btn-auto").click(); JSON.stringify({st: document.getElementById("smpSt").textContent, toast: document.getElementById("toast").textContent})', print: true, wait: 400 },
  { name: 'sim', eval: 'document.getElementById("btnSim").click(); "ok"', wait: 900 },
  { name: 'autosim', eval: 'document.querySelector(".btn-auto").click(); document.getElementById("smpSt").textContent', print: true, wait: 500 },
  { name: 'mid', eval: 'JSON.stringify({st: document.getElementById("smpSt").textContent, pct: document.getElementById("smpPct").textContent})', print: true },
  { name: 'w', wait: 1900 },
  { name: 'done', eval: 'JSON.stringify({st: document.getElementById("smpSt").textContent, pct: document.getElementById("smpPct").textContent, badge: document.querySelector(".sample-banner .badge-ok").className, tiles: Array.from(document.querySelectorAll(\'[data-sec="sample"] .tile .v\')).map(function(e){return e.textContent.trim()}), hall: document.getElementById("hallRight").textContent, applyDisabled: document.querySelector(".btn-apply").disabled})', print: true, shot: 'sim_sample' },
  { name: 'exit', eval: 'document.getElementById("btnSim").click(); JSON.stringify({st: document.getElementById("smpSt").textContent, tiles: Array.from(document.querySelectorAll(\'[data-sec="sample"] .tile .v\')).map(function(e){return e.textContent.trim()})})', print: true, wait: 400 },
  { name: 'exitshot', wait: 300, shot: 'idle_after_exit' }
];
