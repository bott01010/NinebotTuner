# 九号控调参 NinebotTuner

一款针对九号（Ninebot）电动车的第三方蓝牙调参工具，支持**网页版 / 安卓 APK / iOS IPA** 三种形态，共用同一套界面与协议代码。

> ⚠️ **免责声明（务必阅读）**：本工具仅供个人学习、研究与测试，与九号公司（Ninebot / Segway）官方无关。**电动自行车法定车速只有 25 km/h**，请只在赛道、封闭道路自行实验；严禁用于非法改装、解除限速上路、营运、竞赛等违法用途。自行上路后的一切责任与本人无关。调参可能损坏控制器 / 电机 / 电池，操作后果由使用者自行承担。

---

## 功能特性

- **蓝牙连接与加密协议**：还原九号 Encryption2 BLE 协议（5B 预通信 → 5C 配对 → 5D AUTH → 加密帧读写寄存器）
- **实时数据**：车速、电机转速、功率、母线/相电流、电压、温度、SOC（悬浮小窗口）
- **车型识别**：连接后自动匹配 60+ 款车型（M3 / M5 / Mz / Nz / Fz / MMAX 等），并给出「原厂 / 解除限速后 / 均衡 / 激励」四档电流与弱磁推荐
- **分档调参（E/D/S）**：母线电流、相电流、电刹、回收、限速、弱磁、氮气
- **动能回收傻瓜化**：原厂回收 / 刹车才回收 / 优化版（缓慢增加）+ 慢/中/快 三档强度 + 精细滑块
- **电池计量模块**：可选铅酸 / 三元锂 / 磷酸铁锂 / 钛酸锂 / 钠离子，自填电压容量，SOC 校准，优化 SOC 算法
- **检查更新**：基于 GitHub Releases 自动检查新版本，支持多线路加速下载
- 深 / 浅双主题、启动免责声明、参数写入 Flash

## 下载

| 平台 | 文件 | 说明 |
|---|---|---|
| 安卓 | `dist/NinebotTuner-v1.1.8.apk`（或 GitHub Releases） | 已签名，直接安装 |
| 苹果 | `dist/NinebotTuner-v1.1.8.ipa` | 需用爱思助手 / Sideloadly 自签 |
| 网页 | `dist/web/` | 电脑 Chrome/Edge 打开即可（Web Bluetooth） |

## 快速开始

1. 打开 App / 网页，阅读并同意免责声明
2. 点「模拟演示」可先体验全部功能（不连车）
3. 点「连接车辆」连真车：蓝牙配对 → 自动识别车型 → 调参 → 点「写入 Flash*」→ 断电重启生效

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
