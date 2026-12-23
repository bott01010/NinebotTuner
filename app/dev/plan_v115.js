module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'param', eval: 'document.getElementById("navParam").click(); "ok"', wait: 400 },
  { name: 'motor', eval: 'JSON.stringify({gears:document.querySelectorAll(".gear-chip").length, rows:document.querySelectorAll(".row").length})', print: true, wait: 300, shot: 'v115_param' }
];
