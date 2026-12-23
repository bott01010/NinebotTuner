// v1.0.4 验证：免责声明新增强调句、四档预设（含解除限速后）、新车型别名
module.exports = [
  { name: 'legal', eval: 'JSON.stringify({finalTop: document.querySelector(".legal-final").textContent, finalCount: document.querySelectorAll(".legal-final").length, items: document.querySelectorAll(".legal-list li").length})', print: true, wait: 250, shot: 'v104_legal' },
  { name: 'agree', eval: 'document.getElementById("legalAgree").click(); "ok"', wait: 300 },
  { name: 'levels', eval: 'JSON.stringify({presets: Array.from(document.querySelectorAll("#modelPresets .mp")).map(function(e){return e.getAttribute("data-level")+":"+e.querySelector(".mp-name").textContent;})})', print: true },
  { name: 'sim', eval: 'document.getElementById("btnSim").click(); "ok"', wait: 500 },
  { name: 'pick-mz', eval: 'var s=document.getElementById("modelSelect"); s.value="mz_mix_2025"; s.dispatchEvent(new Event("change")); JSON.stringify({title:document.getElementById("modelTitle").textContent, nums:Array.from(document.querySelectorAll("#modelPresets .mp-nums")).map(function(e){return e.textContent;})})', print: true, wait: 300 },
  { name: 'model-shot', eval: 'document.querySelector(\'[data-sec="model"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64); "ok"', wait: 300, shot: 'v104_model_mz' },
  { name: 'open-unlocked', eval: 'document.querySelector(\'#modelPresets .mp[data-level="unlocked"]\').click(); "opened"', wait: 400 },
  { name: 'unlock-dialog', eval: 'JSON.stringify({title: document.querySelector("#sheet h3") ? document.querySelector("#sheet h3").textContent : null, body: document.querySelector("#sheet p") ? document.querySelector("#sheet p").textContent.slice(0,300) : null})', print: true, shot: 'v104_unlock_dialog' },
  { name: 'confirm', eval: 'document.querySelector(\'#sheet [data-act="ok"]\').click(); "ok"', wait: 500 },
  { name: 'state', eval: 'JSON.stringify({level: document.querySelector("#modelPresets .mp.sel") ? document.querySelector("#modelPresets .mp.sel").getAttribute("data-level") : null, busD: document.querySelector(\'.row[data-id="busCont_D"] .pill\').textContent, phaseD: document.querySelector(\'.row[data-id="maxPhase_D"] .pill\').textContent, limitS: document.querySelector(\'.row[data-id="limitS"] .pill\').textContent, fwBase: document.querySelector(\'.row[data-id="fwBase"] .pill\').textContent, sync: document.getElementById("syncText").textContent})', print: true },
  { name: 'm395c', eval: 'var s=document.getElementById("modelSelect"); s.value="m3_95c"; s.dispatchEvent(new Event("change")); document.querySelector(\'[data-sec="model"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64); JSON.stringify({title:document.getElementById("modelTitle").textContent})', print: true, wait: 350, shot: 'v104_model_m395c' },
  { name: 'count', eval: 'JSON.stringify({models: XCModels.list.length, about: document.body.innerText.indexOf("66 款") >= 0})', print: true }
];
