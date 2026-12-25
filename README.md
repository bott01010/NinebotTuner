# 九号控调参 NinebotTuner

一款针对九号（Ninebot）电动车的第三方蓝牙调参工具，支持**网页版 / 安卓 APK / iOS IPA** 三种形态，共用同一套界面与协议代码。

> ⚠️ **免责声明（务必阅读）**：本工具仅供个人学习、研究与测试，与九号公司（Ninebot / Segway）官方无关。**电动自行车法定车速只有 25 km/h**，请只在赛道、封闭道路自行实验；严禁用于非法改装、解除限速上路、营运、竞赛等违法用途。自行上路后的一切责任与本人无关。调参可能损坏控制器 / 电机 / 电池，操作后果由使用者自行承担。

---

## 功能特性

- **蓝牙连接与加密协议**：还原九号 Encryption2 BLE 协议（5B 预通信 → 5C 配对 → 5D AUTH → 加密帧读写寄存器）
- **车辆实时数据**：参数页「电流 / 限速」顶部显示 电量、电压、电流、功率、车速，约 1.4 秒自动刷新
- **可选车型信息**：内置 67 款九号车型资料（M3 / M5 / Mz / Nz / Fz / MMAX 等），供识别与参考
- **母线限流（实车可写）**：DIS 板 0x01 / 0xA6，写入后自动读回校验；M385C 原厂控制器硬件上限 40A
- **控制器限速**：板 0x02 的 0x09（只读上限）、0x31、0x53、0x48、0x93，写入前备份原值、写后读回、可恢复
- **电池计量模块**：板 0x10 BFG 容量档 profile（0x00）与 SOC（0x02）
- **检查更新**：基于 GitHub Releases 自动检查新版本；弹窗同时提供 APK 与 IPA，直连 / gh-proxy / tbap 三条线路一键点击；安卓应用内下载显示进度并在完成后询问安装，iOS 应用内 URLSession 下载并支持存储/分享
- 深 / 浅双主题、启动免责声明、写入后读回校验

## 下载

| 平台 | 文件 | 说明 |
|---|---|---|
| 安卓 | GitHub Releases：`NinebotTuner-v1.7.5.apk` | 已签名，直接安装 |
| 苹果 | GitHub Releases：`NinebotTuner-v1.7.5.ipa` | 未签名，需用爱思助手 / Sideloadly 自签 |
| 网页 | `dist/web/` | 电脑 Chrome/Edge 打开即可（Web Bluetooth） |

## 快速开始

1. 打开 App / 网页，阅读并同意免责声明
2. 点「连接车辆」连真车：蓝牙配对 → 自动识别车型
3. 参数页调参 → 点「写入 Flash*」或各卡片写入按钮 → 断电重启生效

## 项目结构

```
app/
  web/        网页版（APK/IPA 内嵌的同一套页面）
  android/    Android 壳（WebView + BluetoothGatt 桥）
  ios/        iOS 壳（SwiftUI + WKWebView + CoreBluetooth 桥）
  dev/        开发自测脚本
dist/         APK / IPA / web 交付物
```

## 构建

```bash
# 安卓 APK（Windows Git Bash）
bash app/android/build_android.sh

# iOS IPA（需 WSL + xtool）
node app/ios/gen_assets.js
bash app/ios/build_ipa.sh
```

## 作者

**99 ᝰ** · 抖音：`52982chaox`

## 许可与声明

- 本工具为第三方独立开发，与九号公司无任何关系，「九号」等商标归其权利人所有
- 车型数据来自公开资料与推算，仅供参考，以实车为准
- 高级参数寄存器地址为默认映射，若与你的固件不符，请在「设置 → 参数寄存器映射」校准
- 免费使用，禁止倒卖
