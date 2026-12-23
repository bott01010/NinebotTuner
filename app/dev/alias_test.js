var fs = require('fs'), vm = require('vm');
var ctx = { console: console };
vm.createContext(ctx);
vm.runInContext(fs.readFileSync('app/web/params.js', 'utf8'), ctx);
vm.runInContext(fs.readFileSync('app/web/models.js', 'utf8'), ctx);
var XM = ctx.XCModels;
console.log('total models: ' + XM.list.length);

var cases = [
  'Ninebot M395CMAX',
  'M395CMAX闪骑',
  'NB-M385CMAXSQ',
  'M3100闪骑',
  '九号 N385C',
  'NZMIX',
  'NZMIX2025',
  'MZMIX',
  'MZMIX2025',
  'MZ110',
  'MZMAX',
  'MZ330闪骑',
  'FZMIX2025',
  'F2Z110MAX',
  'JXS1MK2',
  'Q385C',
  'M5200'
];
for (var i = 0; i < cases.length; i++) {
  var r = XM.identify('', cases[i]);
  console.log((r ? r.model.id : 'NONE') + '  <=  ' + cases[i] + (r ? '  (' + r.basis + ')' : ''));
}

// duplicate alias check
var seen = {};
var dup = 0;
XM.list.forEach(function (m) {
  (m.aliases || []).forEach(function (a) {
    var k = String(a).toUpperCase().replace(/[\s_\-\/]+/g, '');
    if (seen[k] && seen[k] !== m.id) { console.log('DUP alias ' + a + ' : ' + seen[k] + ' vs ' + m.id); dup++; }
    seen[k] = m.id;
  });
});
console.log('dup aliases: ' + dup);
