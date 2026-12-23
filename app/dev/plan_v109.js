module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'home', eval: 'var p=document.getElementById("pageTabs"); JSON.stringify({tabs:p?p.querySelectorAll(".page-tab").length:0, ctrlSel:document.getElementById("pageCtrl").classList.contains("sel"), batSel:document.getElementById("pageBattery").classList.contains("sel"), secs:Array.from(document.querySelectorAll("section[data-sec]")).map(function(s){return s.getAttribute("data-sec");}).join(",")})', print: true, wait: 300, shot: 'v109_ctrl' },
  { name: 'to-battery', eval: 'document.getElementById("pageBattery").click(); "ok"', wait: 400 },
  { name: 'battery', eval: 'JSON.stringify({batSel:document.getElementById("pageBattery").classList.contains("sel"), secs:Array.from(document.querySelectorAll("section[data-sec]")).map(function(s){return s.getAttribute("data-sec");}).join(","), chemBtns:document.querySelectorAll("#chemSeg button").length, overflow:document.documentElement.scrollWidth>document.documentElement.clientWidth})', print: true, wait: 300, shot: 'v109_battery' },
  { name: 'to-ctrl', eval: 'document.getElementById("pageCtrl").click(); "ok"', wait: 400 },
  { name: 'ctrl-back', eval: 'JSON.stringify({ctrlSel:document.getElementById("pageCtrl").classList.contains("sel"), secs:Array.from(document.querySelectorAll("section[data-sec]")).map(function(s){return s.getAttribute("data-sec");}).join(",")})', print: true }
];
