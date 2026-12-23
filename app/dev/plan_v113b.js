module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'sim', eval: 'document.getElementById("btnSim").click(); "ok"', wait: 400 },
  { name: 'pick', eval: 'var it=document.querySelector(\'.mitem[data-id="mz3_30_sq"]\'); if(it){it.click();} "ok"', wait: 400 },
  { name: 'order', eval: 'JSON.stringify({order:Array.from(document.querySelectorAll(".card > div")).slice(0,8).map(function(d){var t=d.className||""; return t.split(" ")[0];})})', print: true, wait: 300, shot: 'v113_order2' }
];
