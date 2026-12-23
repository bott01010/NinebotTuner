# 九号控调参（复刻版）

参照你提供的三张截图复刻的「九号控调参」App：深/浅双主题、电机采样、实时数据（车速/转速/功率/母线电流/相电流/电压/温度/SOC）、分档动力电刹回收（E/D/S）、制动与单转把精细调校、起步油门与防共振（含油门风格预设）、限速与表显、弱磁，底部「已同步 / 写入 Flash*」固定条；并在底层实现了从 `XiaoChen_2.0.apk` 中还原的九号 Encryption2 BLE 协议（5B 预通信 → 5C 配对 → 5D AUTH → 加密帧读写寄存器）。

**v1.1.8 新增**：「我的」页「检查更新」改为真功能——点击弹出「下载安装包」按钮，跳转到夸克网盘下载最新 APK 手动安装覆盖；安卓端外链自动调起系统浏览器。

## 一、交付物（都在 `dist/`）

| 形态 | 路径 | 说明 |
|---|---|---|
| 安卓 APK | `dist/NinebotTuner-v1.1.8.apk` | 已用 v1+v2+v3 签名，可直接装（约 89 KB） |
| 苹果 IPA | `dist/NinebotTuner-v1.1.8.ipa` | **未签名**，需用爱思助手 / Sideloadly / AltStore 自签安装（约 476 KB） |
| 网页版 | `dist/web/` | 静态文件 + 启动脚本；Windows 双击 `Start-Web-Windows.bat`，macOS/Linux 执行 `start-web-mac-linux.sh`，然后浏览器打开 `http://127.0.0.1:8791/` |

桌面也放了一份：`C:\Users\1\Desktop\NinebotTuner-v1.1.8.apk`、`NinebotTuner-v1.1.8.ipa`、`XiaoChenWeb\`。

三种形态共用**同一套 Web 界面与协议代码**（`app/web/`）：
- 网页版：Chrome / Edge（电脑或安卓）自带 Web Bluetooth 直接连接；
- APK：`WebView + 原生 BluetoothGatt 桥`（`app/android/`），把 `navigator.bluetooth` 映射到安卓 BLE；
- IPA：`WKWebView + CoreBluetooth 桥`（`app/ios/`），SwiftUI 壳（iOS 16+，仅 iPhone 竖屏）。

## 二、怎么用

0. **打开即弹使用前声明**：每次打开网页 / App 都会先显示「使用前请阅读 · 免责声明与责任划分」，共 7 条（仅个人学习研究、非官方无授权、数据仅供参考、改装风险自担、操作要求、合规与资格、不提供担保），并用醒目底色强调：电自本身车速法定只有 25 km/h；本网页 / App 只供个人研究测试，只准在赛道、封闭道路自行实验；自行上路后的责任与本人无关。再次强调！点「我已知晓并自行承担风险，继续使用」才进入界面；点「不同意并退出」则隐藏界面、不启用任何功能。每次启动都会显示，不提供一次性跳过。
   0.5 **车型识别与推荐**：连接车辆后，用握手拿到的 SN 与广播名按别名表自动匹配车型（`app/web/models.js`，共 66 款，按 闪骑系列 / M3 / M5 / Mz / Nz / N3 / N / M / Q3 / 机械师 / F / Fz / E 分组）；匹配不到可在「车型识别与电流 / 弱磁推荐」卡片手动选择（只预览，不写车）。卡片展示平台 / 电机 / 控制器 / 原厂限流 / 原厂极速 / 极对数与数据来源说明，并给出四档推荐：**原厂电流**、**解除限速后**（电自：网络实测解限极速与放流；电摩：放开档位限速）、**均衡电流**（+12%）、**激励电流**（+25%，封顶 +30%），弱磁同步联动。点任一档会先弹确认单，逐项列出「原参数 → 新参数」与风险提示，确认后才改本机参数；手动改了任一项会显示「当前参数：自定义」。推荐值来自公开资料与推算，仅供参考；套用后仍需点底部「写入 Flash*」才会写入车辆。
1. **先体验（无需车辆）**：点顶部「模拟演示」。界面全部可拖动，实时数据（转速、母线/相电流、电压、功率、温度）会按当前档位参数实时推算；切档位、改「最大相电流 / 持续母线放流 / 回充限流」等，数据会立刻跟着变。改完点「写入 Flash*」会模拟写入并显示「已写入 Flash · 待断电重启」。**「电机采样」的自动/手动采样也只在模拟演示里有数据**（界面会标「演示数据，非实车辨识」）；未连接或已连接真车时点采样只会提示不可用，不会生成数字。
2. **连真车**：
   - 网页版用 Chrome/Edge 打开；APK/IPA 直接打开 App（IPA 需先自签安装，免费 Apple ID 签的 7 天有效）。
   - 车辆上电、手机蓝牙打开，点「连接车辆」→ 选择车辆（APK 是列表弹窗，iOS 是底部选择卡片，网页版是浏览器自带选择框）。
   - 首次配对：App 发 5B 预通信 → 用 `randomC[:16]` 发 3 次 5D 试探（间隔 510ms）→ 切名字会话发 5C 设置密钥 → **在车辆上按电源键/仪表确认** → 切回 `randomC[:16]` 会话发 5D AUTH → 成功后密钥缓存在本机（`xc.pwd.<SN>`）。以后连接直接用缓存密钥认证，不用再按键。
   - 若已知 16 字节密钥，可在「设置 → 手动配对密钥」填入跳过按键。
3. **读参数**：认证成功后自动读参数区（回显到界面），并每 1.4 秒轮询 ESC 实时寄存器（0x20：车速 0x26、相电流 0x53、母线电流 0x49、电压 0x47、温度 0x3E、功率 0xBD、SOC 0x10/0x02）。若车端不回这些寄存器，实时卡片会标明并自动退化为「模拟推算」。
4. **写入**：改动后右下按钮从「已同步」变为「未同步 · N 项改动」，点「写入 Flash*」→ 确认 → 逐项 `0x02` 写寄存器 → 写 `0x02F0 ← 0x5A5A` 提交 Flash → 提示断电重启生效。
5. **设置**（顶部「设置」）：主题（跟随系统/浅/深）、手动密钥、已缓存密钥管理、寄存器映射 JSON 覆盖、BLE 收发日志。
6. **右上角 ⟳**：从车辆重新读取参数；**左上角 ‹**：关于/协议说明。

> 注意：九号车辆同一时间只允许一台手机连接，连不上时先确认车端没有被官方 App 占着蓝牙。

## 三、关于「原理」与实测说明（请务必看）

从 `XiaoChen_2.0.apk`（包名 `com.xiaolinmao.net`，360 加固）中解出的 dex 源码还原了协议与寄存器用法，核心结论：

- **帧格式** `5A A5 LEN SRC DST CMD ARG payload[LEN]`；源/目的：`0x3E` 手机、`0x04` 车端 BLE 芯片（握手）、`0x01` 仪表/控制器板、`0x20` ESC、`0x10` 电池/中控等。
- **命令**：`0x01` 读寄存器（arg=寄存器，payload=[长度 0x02]）、`0x02` 写带应答、`0x03` 写无应答、`0x04` 读应答、`0x05` 写应答；`0x5B` PRE_COMM、`0x5C` SET_PWD、`0x5D` AUTH。
- **加密**：`keyA=SHA1(pad16(设备名前16字节) ‖ pad16(97CFB802844143DE56002B3B34780A5D))[:16]`，预通信 `preMask=AES-128-ECB(keyA, FIXED_KEY)`，密文体 XOR preMask + 6 字节尾部；会话密钥 `authKey=SHA1(pad16(password16)‖pad16(authParam16))[:16]`，帧体 CTR-XOR（nonce=counter+authParam[0..8]）+ 4 字节 CBC-MAC + 2 字节 counter。**本机 JS 实现已与 Node 的 AES/SHA1 标准向量、以及模拟车端对端握手/读写测试（`app/dev/mock_peer_test.js`）逐项对齐**。
- APK 里能确认的寄存器：`0x01` 板 `0xA6` 当前电流（可读写）、`0xB1` 电压、`0xB5` 电量、`0x10` 板 `0x02` SOC、`0x1C` 总容量等；截图里「最大相电流 / 弱磁 Id / 防共振斜率 / 霍尔偏移」这类**高级 PID 调参寄存器在 APK 中没有出现，公开资料也查不到九号新代控制器的地址表**。
- 因此本工具默认把 44 项参数顺序映射到 `板 0x20，0x0200 起`（u16 小端，值×10^小数位），**这套默认地址是自定的，不保证与你实车固件一致**。连上真车后：
  - 若读参数有回显 → 地址大概率对上了（或至少车端有实现该寄存器区）；
  - 若「参数区读取无应答」→ 在「设置 → 参数寄存器映射」填 JSON 校准，例如 `{"board":32,"base":512,"regs":{"maxPhase_D":544}}`，保存后界面会按新地址读写；
  - 写入时连续 4 项无应答会自动中止，不会蒙着写完。
- **电机采样说明**：ψf / Ls / 回路电阻 / 最高转速 / 霍尔扇区这些需要控制器执行辨识（注入测试脉冲、空转测试）并回传结果的指令，在 XiaoChen APK 中并不存在，公开资料也查不到；因此本版本**不能在实车上采样**，采样面板在未采样状态显示 `—`，只有「模拟演示」里能跑采样动画并生成演示值（已醒目标注）。这一版修正了此前启动即显示一组「采样完成」占位数字的问题。

## 四、工程结构与重新构建

```
app/
  web/                 网页版（也是 APK/IPA 内嵌的同一套页面）
    index.html styles.css params.js models.js protocol.js app.js ble_shim.js
  android/             Android 壳（MainActivity + BleBridge）与 build_android.sh
  ios/                 iOS 壳（SwiftUI + WKWebView + CoreBluetooth 桥）
    gen_assets.js      把 app/web 内嵌成 WebAssets.swift
    build_ipa.sh       WSL(Ubuntu) 里调用 xtool 出未签名 IPA
    post_ipa.py        给 IPA 补标准图标与 CFBundleIcons
  dev/                 开发自测脚本（mock 车端、Edge headless 截图、adb WebView 调试）
dist/                  APK / IPA / web
web_shots/ emu_shots/  验证截图（Edge 渲染 / 安卓模拟器实机）
```

重新构建：
```bash
# APK（Windows Git Bash）
bash app/android/build_android.sh
# IPA（WSL Ubuntu，xtool 1.26 + Swift 6.4.3）
node app/ios/gen_assets.js
WSL_UTF8=1 wsl.exe -d Ubuntu-24.04 -- bash -lc 'cd /mnt/c/Users/1/WorkBuddy/2026-12-23-21-32-21 && bash app/ios/build_ipa.sh'
python app/ios/post_ipa.py dist/NinebotTuner-v1.1.8-unsigned.ipa app/ios/Resources/AppIcon.png dist/NinebotTuner-v1.1.8.ipa
```
修改网页后记得：重新 `gen_assets.js` 再编 IPA；APK 构建脚本会自动拷贝 `app/web`。密钥签名文件 `app/android/xc.keystore`（口令 `xiaochen2026`，后续升级 APK 请继续用同一份 keystore 才能覆盖安装）。

## 五、已完成的验证

- 协议：`node app/dev/mock_peer_test.js` → 新配对（5B → 3×5D 试探 → 5C 状态 0/1 → 5D AUTH）、缓存密钥免配对二次连接、寄存器读写全部通过。
- 网页版：Edge headless 实跑（`app/dev/web_snaps.js` + `plan_*.js`）无异常；模拟演示、采样（未连接时只提示不生成；模拟演示中生成并标注演示数据，退出模拟后清空）、预设套用、精确输入、折叠、写入 Flash 模拟、寄存器映射保存/重置均通过；截图见 `web_shots/`（`idle_sample.png`、`sim_sample.png`）。
- APK：`aapt2/javac/d8/zipalign/apksigner` 构建，`apksigner verify` v1/v2 通过；装到 Android 14 模拟器（`emulator-5554`）启动、渲染、模拟演示实时数据、点击「连接车辆」触发权限与扫描、9 秒无设备超时回退均正常；通过 WebView 远程调试确认 `window.NB` 桥与 `navigator.bluetooth` 注入成功。截图 `emu_shots/apk_home_s.png`、`emu_shots/apk_gear_s.png`。
- IPA：xtool 交叉编译成功；IPA 内为 arm64 Mach-O、Info.plist 含 `com.xiaolinmao.control`、显示名「九号控调参」、`NSBluetoothAlwaysUsageDescription`，图标与内嵌网页/桥脚本均已写入。**未在真 iPhone 上运行**（本机无真机部署通道、无签名证书），真机安装后若遇到问题请把现象反馈给我。
