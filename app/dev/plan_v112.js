module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'conn-bar', eval: 'JSON.stringify({hasGlobalConn:!!document.getElementById("globalConn"), hasBtn:!!document.getElementById("btnConnect"), connText:document.getElementById("connText").textContent, liveFloatHidden:document.getElementById("liveFloat").classList.contains("hidden")})', print: true, wait: 300, shot: 'v112_monitor' },
  { name: 'sim', eval: 'document.getElementById("btnSim").click(); "ok"', wait: 500 },
  { name: 'after-sim', eval: 'JSON.stringify({liveFloatHidden:document.getElementById("liveFloat").classList.contains("hidden"), tiles:document.querySelectorAll("#liveFloatGrid .tile").length, firstVal:document.querySelector("#liveFloatGrid .tile .v")?document.querySelector("#liveFloatGrid .tile .v").textContent:null, connText:document.getElementById("connText").textContent})', print: true, wait: 400, shot: 'v112_livefloat' },
  { name: 'to-param', eval: 'document.getElementById("navParam").click(); "ok"', wait: 300 },
  { name: 'param-float', eval: 'JSON.stringify({liveFloatStill:!document.getElementById("liveFloat").classList.contains("hidden"), connStill:!!document.getElementById("btnConnect")})', print: true }
];
