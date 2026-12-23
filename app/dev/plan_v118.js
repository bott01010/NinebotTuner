module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'to-mine', eval: 'document.getElementById("navMine").click(); "ok"', wait: 300 },
  { name: 'check', eval: 'JSON.stringify({ver:document.querySelector(".mine-ver-num")?document.querySelector(".mine-ver-num").textContent:null, state:document.querySelector(".mine-ver-state")?document.querySelector(".mine-ver-state").textContent:null, hasBtn:!!document.querySelector(".mine-card .btn.primary")})', print: true, wait: 250, shot: 'v118_mine' },
  { name: 'click-check', eval: 'document.querySelector(".mine-card .btn.primary").click(); "ok"', wait: 400 },
  { name: 'after', eval: 'JSON.stringify({btnText:document.querySelector(".mine-card .btn.primary").textContent})', print: true }
];
