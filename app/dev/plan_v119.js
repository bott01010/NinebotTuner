module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'to-mine', eval: 'document.getElementById("navMine").click(); "ok"', wait: 300 },
  { name: 'click', eval: 'document.querySelector(".mine-card .btn.primary").click(); "ok"', wait: 500 },
  { name: 'dialog', eval: 'var a=document.querySelector(".dialog a.btn"); JSON.stringify({hasDialog:!!document.querySelector(".dialog"), link:a?a.getAttribute("href"):null})', print: true, wait: 300, shot: 'v119_dialog' }
];
