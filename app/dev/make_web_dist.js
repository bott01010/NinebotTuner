// 组装 dist/web：拷贝网页源文件 + 启动脚本
const fs = require('fs');
const path = require('path');
const root = path.resolve(__dirname, '..', '..');
const web = path.join(root, 'app', 'web');
const dir = path.join(root, 'dist', 'web');
const files = ['index.html', 'styles.css', 'params.js', 'models.js', 'protocol.js', 'app.js', 'ble_shim.js'];

fs.rmSync(dir, { recursive: true, force: true });
fs.mkdirSync(dir, { recursive: true });
for (const f of files) {
  fs.copyFileSync(path.join(web, f), path.join(dir, f));
}
fs.copyFileSync(path.join(root, 'app', 'dev', 'serve.js'), path.join(dir, 'serve.js'));

fs.writeFileSync(path.join(dir, 'Start-Web-Windows.bat'), [
  '@echo off',
  'chcp 65001 >nul',
  'cd /d "%~dp0"',
  'echo 正在启动「原厂控蓝牙调参」网页版本地服务：http://127.0.0.1:8791/',
  'echo 请使用 Chrome 或 Edge 浏览器打开（网页版 Web Bluetooth 需要 Chrome/Edge）',
  'start "" "http://127.0.0.1:8791/"',
  'node serve.js 8791',
  'pause',
  ''
].join('\r\n'));

fs.writeFileSync(path.join(dir, 'start-web-mac-linux.sh'), [
  '#!/usr/bin/env bash',
  'cd "$(dirname "$0")"',
  'echo "打开 http://127.0.0.1:8791/ （请使用 Chrome / Edge）"',
  '(sleep 1; (command -v open >/dev/null && open http://127.0.0.1:8791/) || (command -v xdg-open >/dev/null && xdg-open http://127.0.0.1:8791/)) >/dev/null 2>&1 &',
  'if command -v node >/dev/null; then node serve.js 8791; else python3 -m http.server 8791; fi',
  ''
].join('\n'));

console.log('dist/web ready:', fs.readdirSync(dir).join(', '));
