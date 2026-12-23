module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'monitor', eval: 'JSON.stringify({seg:document.querySelectorAll(".mseg").length, selTab:document.querySelector(".mseg.sel")?document.querySelector(".mseg.sel").textContent:null, sec:Array.from(document.querySelectorAll("section[data-sec]")).map(function(s){return s.getAttribute("data-sec")}).join(",")})', print: true, wait: 300, shot: 'v113_monitor' },
  { name: 'pick-model', eval: 'document.querySelectorAll(".mseg")[1].click(); "ok"', wait: 300 },
  { name: 'sample', eval: 'JSON.stringify({sec:Array.from(document.querySelectorAll("section[data-sec]")).map(function(s){return s.getAttribute("data-sec")}).join(",")})', print: true, wait: 250 },
  { name: 'back-model', eval: 'document.querySelectorAll(".mseg")[0].click(); "ok"', wait: 300 },
  { name: 'sim', eval: 'document.getElementById("btnSim").click(); "ok"', wait: 400 },
  { name: 'model-card', eval: 'JSON.stringify({order:Array.from(document.querySelectorAll(".card > div")).slice(0,6).map(function(d){return d.className;})})', print: true, wait: 300, shot: 'v113_model_order' },
  { name: 'to-param-regen', eval: 'document.getElementById("navParam").click(); document.querySelectorAll(".ptab")[1].click(); "ok"', wait: 400 },
  { name: 'brakeonly', eval: 'var btns=document.querySelectorAll(".regen-seg button"); btns[1].click(); "ok"', wait: 400 },
  { name: 'brake-slider', eval: 'JSON.stringify({hasLvl:document.querySelectorAll(".regen-lvl button").length, hasSlider:!!document.querySelector(".regen-slider-wrap"), sliderLabel:document.querySelector(".regen-slider-wrap .regen-label")?document.querySelector(".regen-slider-wrap").previousSibling?null:null:null, label:document.querySelector(".regen-slider-wrap")?document.querySelector(".regen-slider-wrap").parentNode.textContent.slice(0,40):null})', print: true, wait: 300, shot: 'v113_brake_slider' }
];
