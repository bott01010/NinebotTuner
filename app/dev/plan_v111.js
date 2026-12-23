module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'to-param', eval: 'document.getElementById("navParam").click(); "ok"', wait: 350 },
  { name: 'param-motor', eval: 'JSON.stringify({tabs:Array.from(document.querySelectorAll(".ptab")).map(function(t){return t.querySelector(".ptab-name").textContent+":"+t.classList.contains("sel")}).join("|"), secs:Array.from(document.querySelectorAll("section[data-sec]")).map(function(s){return s.getAttribute("data-sec")}).join(","), gears:document.querySelectorAll(".gear-chip").length})', print: true, wait: 350, shot: 'v111_motor' },
  { name: 'to-regen', eval: 'var ts=document.querySelectorAll(".ptab"); ts[1].click(); "ok"', wait: 400 },
  { name: 'regen', eval: 'JSON.stringify({modes:document.querySelectorAll(".regen-seg button").length, levels:document.querySelectorAll(".regen-lvl button").length, hasSlider:!!document.querySelector(".regen-slider-wrap"), secs:Array.from(document.querySelectorAll("section[data-sec]")).map(function(s){return s.getAttribute("data-sec")}).join(",")})', print: true, wait: 350, shot: 'v111_regen' },
  { name: 'to-battery', eval: 'var ts=document.querySelectorAll(".ptab"); ts[2].click(); "ok"', wait: 400 },
  { name: 'battery', eval: 'JSON.stringify({secs:Array.from(document.querySelectorAll("section[data-sec]")).map(function(s){return s.getAttribute("data-sec")}).join(",")})', print: true, wait: 300, shot: 'v111_battery' }
];
