module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 300 },
  { name: 'settings', eval: 'document.getElementById("btnSettings").click(); "ok"', wait: 400 },
  { name: 'check', eval: 'JSON.stringify({sel:!!document.getElementById("inpScanBoard"), a:!!document.getElementById("btnSnapA"), b:!!document.getElementById("btnSnapB"), diag:!!document.getElementById("btnScanDiag"), copy:!!document.getElementById("btnScanCopy"), opts:Array.from(document.querySelectorAll("#inpScanBoard option")).map(function(o){return o.textContent;})})', print: true, wait: 200 },
  { name: 'shot', eval: 'var el=document.getElementById("scanOut"); if(el){el.scrollIntoView({block:"center"});} "ok"', wait: 300, shot: 'v122_probe' }
];
