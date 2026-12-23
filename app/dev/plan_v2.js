// v1.0.2 新功能验证：启动声明弹窗、车型识别、原厂/均衡/激励预设（含弱磁）、模拟模式
module.exports = [
  { name: 'legal-shot', shot: 'v2_legal', eval: 'JSON.stringify({legalShown: !document.getElementById("legal").classList.contains("hide"), agreeText: document.getElementById("legalAgree").textContent.trim(), items: document.querySelectorAll(".legal-list li").length})', print: true, wait: 350 },
  { name: 'legal-agree', eval: 'document.getElementById("legalAgree").click(); JSON.stringify({hidden: document.getElementById("legal").classList.contains("hide")})', print: true, wait: 300 },

  { name: 'idle-model', eval: 'JSON.stringify({title: document.getElementById("modelTitle").textContent, basis: document.getElementById("modelBasis").textContent, picker: document.getElementById("modelSelect").value, presets: document.querySelectorAll("#modelPresets .mp").length})', print: true },
  { name: 'idle-model-shot', eval: 'document.querySelector(\'[data-sec="model"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64); "ok"', wait: 300, shot: 'v2_model_idle_dark' },

  // 模拟演示 + 选择车型 M95C
  { name: 'sim', eval: 'document.getElementById("btnSim").click(); "ok"', wait: 600 },
  { name: 'pick', eval: 'var s = document.getElementById("modelSelect"); s.value = "m95c"; s.dispatchEvent(new Event("change")); JSON.stringify({title: document.getElementById("modelTitle").textContent, basis: document.getElementById("modelBasis").textContent, kvs: Array.from(document.querySelectorAll(\'[data-sec="model"] .model-kv .v\')).map(function(e){return e.textContent;})})', print: true, wait: 300 },
  { name: 'model-m95c-shot', eval: 'document.querySelector(\'[data-sec="model"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64); "ok"', wait: 300, shot: 'v2_model_m95c' },

  // 套用 均衡电流（含弱磁）：点开确认框
  { name: 'open-balanced', eval: 'document.querySelector(\'#modelPresets .mp[data-level="balanced"]\').click(); "opened"', wait: 400 },
  { name: 'dialog-state', eval: 'JSON.stringify({title: document.querySelector("#sheet h3") ? document.querySelector("#sheet h3").textContent : null, body: document.querySelector("#sheet p") ? document.querySelector("#sheet p").textContent.slice(0, 500) : null})', print: true, shot: 'v2_confirm_balanced' },
  { name: 'confirm', eval: 'document.querySelector(\'#sheet [data-act="ok"]\').click(); "confirmed"', wait: 450 },
  { name: 'after-apply', eval: 'JSON.stringify({fwBase: document.querySelector(\'.row[data-id="fwBase"] .pill\').textContent, fwLow: document.querySelector(\'.row[data-id="fwLow"] .pill\').textContent, limitS: document.querySelector(\'.row[data-id="limitS"] .pill\').textContent, busD: document.querySelector(\'.row[data-id="busCont_D"] .pill\').textContent, phaseD: document.querySelector(\'.row[data-id="maxPhase_D"] .pill\').textContent, nitro: document.querySelector(\'.row[data-id="nitro"] .pill\').textContent, selLevel: document.querySelector("#modelPresets .mp.sel") ? document.querySelector("#modelPresets .mp.sel").getAttribute("data-level") : null, sync: document.getElementById("syncText").textContent, toast: document.getElementById("toast").textContent})', print: true },
  { name: 'fw-shot', eval: 'document.querySelector(\'[data-sec="fw"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64); "ok"', wait: 300, shot: 'v2_fw_after' },
  { name: 'gear-shot', eval: 'document.querySelector(\'[data-sec="gear"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64); "ok"', wait: 300, shot: 'v2_gear_after' },
  { name: 'gear-chips', eval: 'JSON.stringify(Array.from(document.querySelectorAll(".gear-chip")).map(function(e){return e.textContent;}))', print: true },

  // 套用 激励电流
  { name: 'open-agg', eval: 'document.querySelector(\'[data-sec="model"]\').scrollIntoView({block:"start"}); document.querySelector(\'#modelPresets .mp[data-level="aggressive"]\').click(); "opened"', wait: 400 },
  { name: 'agg-dialog', eval: 'document.querySelector("#sheet p") ? document.querySelector("#sheet p").textContent.slice(0, 260) : "no-dialog"', print: true },
  { name: 'agg-ok', eval: 'document.querySelector(\'#sheet [data-act="ok"]\').click(); "ok"', wait: 500 },
  { name: 'agg-state', eval: 'JSON.stringify({fwBase: document.querySelector(\'.row[data-id="fwBase"] .pill\').textContent, fwLow: document.querySelector(\'.row[data-id="fwLow"] .pill\').textContent, busD: document.querySelector(\'.row[data-id="busCont_D"] .pill\').textContent, phaseD: document.querySelector(\'.row[data-id="maxPhase_D"] .pill\').textContent, limitS: document.querySelector(\'.row[data-id="limitS"] .pill\').textContent, sel: document.querySelector("#modelPresets .mp.sel") ? document.querySelector("#modelPresets .mp.sel").getAttribute("data-level") : null, toast: document.getElementById("toast").textContent})', print: true },
  { name: 'model-after-agg', eval: 'document.querySelector(\'[data-sec="model"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64); "ok"', wait: 250, shot: 'v2_model_applied' },

  // 手动改一项后应显示「自定义」
  { name: 'custom-edit', eval: 'document.querySelector(".gear-chip[data-gear=\\"S\\"]").click(); var b = document.querySelector(\'.row[data-id="maxPhase_S"] .step-btn:last-child\'); b.click(); JSON.stringify({sel: document.querySelector("#modelPresets .mp.sel") ? document.querySelector("#modelPresets .mp.sel").getAttribute("data-level") : null, cur: document.getElementById("modelCur") ? document.getElementById("modelCur").textContent : null, mind: document.getElementById("syncText").textContent})', print: true, wait: 400 },

  // 其他车型识别
  { name: 'pick-e300', eval: 'var s = document.getElementById("modelSelect"); s.value = "e300p_mk2"; s.dispatchEvent(new Event("change")); JSON.stringify({title: document.getElementById("modelTitle").textContent, nums: Array.from(document.querySelectorAll("#modelPresets .mp-nums")).map(function(e){return e.textContent;})})', print: true, wait: 250 },
  { name: 'light-model', scheme: 'light', eval: 'document.querySelector(\'[data-sec="model"]\').scrollIntoView({block:"start"}); window.scrollBy(0,-64); "ok"', wait: 300, shot: 'v2_model_light' },
  { name: 'light-legal', eval: 'document.getElementById("legal").classList.remove("hide"); "shown"', wait: 250, shot: 'v2_legal_light' },
  { name: 'dark-again', scheme: 'dark', eval: 'document.getElementById("legal").classList.add("hide"); window.scrollTo(0,0); "ok"', wait: 250 },

  // 断开模拟后回到未连接状态（车型保留为手动选择预览）
  { name: 'exit-sim', eval: 'document.getElementById("btnSim").click(); JSON.stringify({title: document.getElementById("modelTitle").textContent, basis: document.getElementById("modelBasis").textContent})', print: true, wait: 400 },
  { name: 'reload-persist', eval: 'JSON.stringify({lsModel: localStorage.getItem("xc.model"), legalVisibleNextLoad: !document.getElementById("legal").classList.contains("hide")})', print: true }
];
