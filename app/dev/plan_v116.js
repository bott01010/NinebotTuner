module.exports = [
  { name: 'legal', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 250 },
  { name: 'param-battery', eval: 'document.getElementById("navParam").click(); document.querySelectorAll(".ptab")[2].click(); "ok"', wait: 400 },
  { name: 'check', eval: 'var de=document.documentElement; var b=document.body; var overflow=de.scrollWidth>de.clientWidth; var els=[]; document.querySelectorAll("*").forEach(function(e){var r=e.getBoundingClientRect(); if(r.right>de.clientWidth+1){els.push(e.className.toString().slice(0,40)+":"+Math.round(r.right));}}); JSON.stringify({overflow:overflow, scrollW:de.scrollWidth, clientW:de.clientWidth, overflowEls:els.slice(0,10)})', print: true, wait: 300, shot: 'v116_batt' }
];
