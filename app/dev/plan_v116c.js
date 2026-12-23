module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'sim', eval: 'document.getElementById("btnSim").click(); "ok"', wait: 400 },
  { name: 'float', eval: 'var f=document.getElementById("liveFloat"); JSON.stringify({bg:getComputedStyle(f).backgroundColor, filter:getComputedStyle(f).backdropFilter||getComputedStyle(f).webkitBackdropFilter, width:getComputedStyle(f).width})', print: true, wait: 300, shot: 'v116_float' }
];
