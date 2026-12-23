// 把 app/web 的网页资源内嵌为 Swift 源码 app/ios/Sources/XiaoChenControl/WebAssets.swift
const fs = require('fs'), path = require('path');
const web = path.join(__dirname, '..', 'web');
const out = path.join(__dirname, 'Sources', 'XiaoChenControl', 'WebAssets.swift');
const files = [
  ['indexHtml', 'index.html'],
  ['stylesCss', 'styles.css'],
  ['paramsJs', 'params.js'],
  ['modelsJs', 'models.js'],
  ['protocolJs', 'protocol.js'],
  ['appJs', 'app.js'],
  ['shimJs', 'ble_shim.js']
];
let s = '// 本文件由 app/ios/gen_assets.js 从 app/web 自动生成，请勿手改。\n';
s += '// 运行：node app/ios/gen_assets.js\n\nenum WebAssets {\n';
for (const [name, file] of files) {
  let txt = fs.readFileSync(path.join(web, file), 'utf8').replace(/\r\n/g, '\n');
  if (txt.includes('"""#')) { throw new Error(file + ' contains """# sequence'); }
  if (!txt.endsWith('\n')) { txt += '\n'; }
  s += '    static let ' + name + ': String = #"""\n' + txt + '"""#\n\n';
}
s += '}\n';
fs.mkdirSync(path.dirname(out), { recursive: true });
fs.writeFileSync(out, s, 'utf8');
console.log('written', out, s.length, 'bytes');
