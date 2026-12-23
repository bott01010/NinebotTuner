module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'monitor', eval: 'JSON.stringify({sec:Array.from(document.querySelectorAll("section[data-sec]")).map(function(s){return s.getAttribute("data-sec")}).join(","), hasChev:!!document.querySelector("section[data-sec] .chev"), collapsed:!!document.querySelector("section[data-sec].collapsed")})', print: true, wait: 300, shot: 'v114_monitor' },
  { name: 'sim', eval: 'document.getElementById("btnSim").click(); "ok"', wait: 400 },
  { name: 'sim-model', eval: 'JSON.stringify({collapsed:!!document.querySelector("section[data-sec].collapsed"), hasModelContent:document.querySelectorAll(".model-presets .mp").length})', print: true, wait: 300 }
];
