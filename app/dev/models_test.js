/* 车型库自测：识别、预设范围、档位分配合理性 */
const fs = require('fs'), vm = require('vm');
const ctx = { console, Math, Object, Array, Number, String, JSON };
vm.createContext(ctx);
vm.runInContext(fs.readFileSync('app/web/params.js', 'utf8'), ctx);
vm.runInContext(fs.readFileSync('app/web/models.js', 'utf8'), ctx);
const XP = ctx.XCParams, XM = ctx.XCModels;
let bad = 0;

console.log('models:', XM.list.length);
const ids = [
  ['NB-M95C-XXXX', 'x'], ['E300P MK2', ''], ['E300PMK2_123', ''], ['E300P', ''], ['E200P MK2', ''], ['E200P', ''],
  ['M85C', ''], ['M80C', ''], ['MMAX110P', ''], ['F90M', ''], ['F90', ''], ['F2Z 110', ''], ['N100', 'SN12345'], ['', 'NXYZ1234']
];
ids.forEach(([name, sn]) => {
  const r = XM.identify(sn, name);
  console.log('identify', JSON.stringify(name), '->', r ? r.model.id + ' | ' + r.basis : 'null');
});

XM.list.forEach(m => {
  XM.LEVEL_KEYS.forEach(lv => {
    const pre = XM.buildPreset(m, lv);
    for (const id in pre.values) {
      const p = XP.byId[id], v = pre.values[id];
      if (!p) { console.log('NO PARAM', m.id, id); bad++; continue; }
      if (v < p.min || v > p.max) { console.log('OUT OF RANGE', m.id, lv, id, v, p.min, p.max); bad++; }
    }
    ['busCont_E', 'busCont_D', 'busCont_S'].forEach(k => {
      const p = XP.byId[k];
      if (pre.values[k] > m.hard.bus) { console.log('BUS > hard', m.id, lv, k); bad++; }
    });
    ['maxPhase_E', 'maxPhase_D', 'maxPhase_S'].forEach(k => {
      if (pre.values[k] > m.hard.phase) { console.log('PHASE > hard', m.id, lv, k); bad++; }
    });
  });
  const st = XM.buildPreset(m, 'stock').values, ba = XM.buildPreset(m, 'balanced').values, ag = XM.buildPreset(m, 'aggressive').values;
  if (!(st.busCont_S <= ba.busCont_S && ba.busCont_S <= ag.busCont_S)) { console.log('NON-MONOTONIC bus', m.id, st.busCont_S, ba.busCont_S, ag.busCont_S); bad++; }
  if (!(st.maxPhase_S <= ba.maxPhase_S && ba.maxPhase_S <= ag.maxPhase_S)) { console.log('NON-MONOTONIC phase', m.id, st.maxPhase_S, ba.maxPhase_S, ag.maxPhase_S); bad++; }
  if (!(st.fwBase <= ba.fwBase && ba.fwBase <= ag.fwBase)) { console.log('NON-MONOTONIC fw', m.id, st.fwBase, ba.fwBase, ag.fwBase); bad++; }
  if (!(st.fwLow <= ba.fwLow && ba.fwLow <= ag.fwLow)) { console.log('NON-MONOTONIC fwLow', m.id, st.fwLow, ba.fwLow, ag.fwLow); bad++; }
  console.log(m.id.padEnd(12), 'stock  S bus', st.busCont_S, 'phase', st.maxPhase_S, 'lim', st.limitE + '/' + st.limitD + '/' + st.limitS, 'fw', st.fwBase + '/' + st.fwLow, 'nitro', st.nitro);
  console.log(''.padEnd(12), 'balanc S bus', ba.busCont_S, 'phase', ba.maxPhase_S, 'lim', ba.limitE + '/' + ba.limitD + '/' + ba.limitS, 'fw', ba.fwBase + '/' + ba.fwLow, 'nitro', ba.nitro);
  console.log(''.padEnd(12), 'aggressS bus', ag.busCont_S, 'phase', ag.maxPhase_S, 'lim', ag.limitE + '/' + ag.limitD + '/' + ag.limitS, 'fw', ag.fwBase + '/' + ag.fwLow, 'nitro', ag.nitro);
});
console.log(bad ? ('BAD=' + bad) : 'ALL OK');
process.exit(bad ? 1 : 0);
