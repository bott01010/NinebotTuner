module.exports = [
  { name: 'legal-agree', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'click', eval: 'document.querySelector(".btn-auto").click(); "clicked"' },
  { name: 'wait', wait: 2300 },
  { name: 'after', eval: 'JSON.stringify({st: document.getElementById("smpSt").textContent, pct: document.getElementById("smpPct").textContent, tiles: Array.from(document.querySelectorAll(\'[data-sec="sample"] .tile .v\')).map(function(e){return e.textContent.trim();}), hall: Array.from(document.querySelectorAll(".hall-cell .v")).map(function(e){return e.textContent;})})', print: true, shot: 'sample_done' }
];
