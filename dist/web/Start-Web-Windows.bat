@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo 正在启动「原厂控蓝牙调参」网页版本地服务：http://127.0.0.1:8791/
echo 请使用 Chrome 或 Edge 浏览器打开（网页版 Web Bluetooth 需要 Chrome/Edge）
start "" "http://127.0.0.1:8791/"
node serve.js 8791
pause
