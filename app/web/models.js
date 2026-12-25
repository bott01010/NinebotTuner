/*
 * 原厂控蓝牙调参 · 车型库与档位电流 / 弱磁推荐
 * ---------------------------------------------------------------
 * 数据说明（请务必如实展示给使用者）：
 * - bus / phase / top 等标注为「公开」的数值整理自九号官网/说明书/公开百科与评测；
 * - 没有公开数据的项目（多数相电流、部分母线限流）按同平台合理推算并标记 phaseEst；
 * - 每个车型的 E/D/S 档位分配、电刹/回收/弱磁分配是按原厂总限流推出的「参考配置」，
 * 不代表任何固件的真实出厂标定值，不同年款/批次可能不同，以实车为准。
 * - 任何预设都只是「建议值」，必须由使用者确认后才写入参数，写入风险由使用者承担。
 */
(function (global) {
 'use strict';

 function r5(x) { return Math.round(x / 5) * 5; }
 function r1(x) { return Math.round(x); }
 function clamp(v, a, b) { return v < a ? a : (v > b ? b : v); }
 function norm(s) { return String(s || '').toUpperCase().replace(/[\s_\-\/]+/g, ''); }

 // ---------------------------------------------------------------
 // 车型库（九号 / Ninebot 常见车型；未收录的车型可在设置里用 JSON 扩展）
 // ---------------------------------------------------------------
 var RAW = [
 {
 id: 'e300p_mk2', name: '九号 E300P MK2', series: 'E', cls: '电摩', ebike: false, voltage: 74,
 platform: '74V 28Ah×3 锂电 · 额定 10kW / 峰值 29kW', ctrl: '鼹鼠控 X1000 / E320',
 bus: 100, phase: 480, phaseEst: true, top: 135, poles: 30,
 aliases: ['E300P MK2', 'E300PMK2'],
 src: '九号官网 / 百度百科：极速 135 km/h（三电）、峰值 29 kW；E320 母线最大 100 A；相电流为估算值'
 },
 {
 id: 'e300p', name: '九号 E300P', series: 'E', cls: '电摩', ebike: false, voltage: 74,
 platform: '74V 54Ah 锂电 · 峰值 20kW', ctrl: '鼹鼠控 X700（23 kW 级）',
 bus: 100, phase: 450, phaseEst: true, top: 105, poles: 30, busEst: true,
 aliases: ['E300P'],
 src: '九号 E300P 说明书：最高设计车速约 105 km/h、74V 54Ah、峰值 20 kW；母线 100 A / 相 450 A 为参考推算'
 },
 {
 id: 'e200p_mk2', name: '九号 E200P MK2', series: 'E', cls: '电摩', ebike: false, voltage: 74,
 platform: '74V 27Ah×2 锂电 · 额定 5kW / 峰值 15kW', ctrl: '鼹鼠控 X600 / X450',
 bus: 90, phase: 450, phaseEst: false, top: 100, poles: 30, busEst: true,
 aliases: ['E200P MK2', 'E200PMK2'],
 src: '九号官网 E200P MK2：极速 100 km/h、峰值 15 kW；百度百科：X450 持续相电流 450 A；母线 90 A 为估算'
 },
 {
 id: 'e200p_one', name: '九号 E200P One', series: 'E', cls: '电摩', ebike: false, voltage: 74,
 platform: '74V 27Ah×2 锂电 · 高性能电摩', ctrl: '鼹鼠控 X700 / X450',
 bus: 85, phase: 450, phaseEst: false, top: 100, poles: 30, busEst: true,
 aliases: ['E200P ONE', 'E200PONE', 'E200P'],
 src: '九号 E200P One：极速 100 km/h；X450 持续相电流 450 A；母线 85 A 为估算'
 },
 {
 id: 'm3_100', name: '九号 M3100（M3 100）', series: 'M3', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 35Ah 大动力电池 · 额定 3000W / 峰值 4100W · 12 寸', ctrl: '鼹鼠控（母线 85A / 相 288A）',
 bus: 85, phase: 288, phaseEst: false, top: 70, poles: 30, limits: { E: 32, D: 50, S: 70 },
 aliases: ['M3 100', 'M3100', 'M3100 电摩'],
 src: '百科·鼹鼠控：M3 100 母线 85 A、相电流 288 A；九号 2026 发布：额定 3000W / 峰值 4100W、极速 70 km/h、72V35Ah'
 },
 {
 id: 'm95c', name: '九号 M95C', series: 'M', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah 铅酸 · 1500W / 峰值 2600W', ctrl: '高标 zwk072035a（约 35 A 限流）',
 bus: 35, phase: 105, phaseEst: true, top: 55, poles: 30, limits: { E: 26, D: 40, S: 55 },
 aliases: ['M95C', 'M95 C'],
 src: '九号官网 M 系列：三档 55 / 二档 40 / 一档 26 km/h、72V32Ah、1500W；实拆控制器为高标 zwk072035a（约 35 A）；相电流为估算'
 },
 {
 id: 'm85c', name: '九号 M85C', series: 'M', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 23Ah 铅酸 · 约 1200W', ctrl: '原厂控（约 30 A 限流，推算）',
 bus: 30, phase: 90, phaseEst: true, top: 52, poles: 30, limits: { E: 26, D: 38, S: 52 }, busEst: true,
 aliases: ['M85C', 'M85 C'],
 src: '九号官网：三档 52 / 二档 38 / 一档 26 km/h、72V23Ah；母线 30 A、相 90 A 为按同系推算'
 },
 {
 id: 'm80c', name: '九号 M80C', series: 'M', cls: '电摩', ebike: false, voltage: 60,
 platform: '60V 23Ah 铅酸 · 约 1000W', ctrl: '原厂控（约 28 A 限流，推算）',
 bus: 28, phase: 80, phaseEst: true, top: 47, poles: 30, limits: { E: 26, D: 33, S: 47 }, busEst: true,
 aliases: ['M80C', 'M80 C'],
 src: '九号官网：三档 47 / 二档 33 / 一档 26 km/h、60V23Ah；母线 28 A、相 80 A 为按同系推算'
 },
 {
 id: 'mmax_110p', name: '九号 MMAX 110P', series: 'F', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 锂电 · 400W · 新国标电自', ctrl: '鼹鼠控 E180LV（持续相电流 180 A）',
 bus: 45, phase: 180, phaseEst: false, top: 25, poles: 30, busEst: true,
 aliases: ['MMAX110P', 'MMAX 110P', 'MMAX110', 'E180LV'],
 src: '百度百科·鼹鼠控：E180LV 持续相电流 180 A、峰值 5 kW、峰压 60 V，随 MMAX110P 出厂；母线 45 A 为估算；电自设计车速 25 km/h'
 },
 {
 id: 'f90m', name: '九号 F90M', series: 'F', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 锂电 · 400W · 新国标电自', ctrl: 'L50 电控（放流约 20 A）',
 bus: 20, phase: 75, phaseEst: true, top: 25, poles: 30,
 aliases: ['F90M'],
 src: '公开报道：F90M 采用 L50 电控、放流参数 20 A；相电流为估算；电自设计车速 25 km/h'
 },
 {
 id: 'f90', name: '九号 F90', series: 'F', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 锂电 · 400W · 新国标电自', ctrl: '原厂控（峰值放流约 25 A）',
 bus: 25, phase: 75, phaseEst: true, top: 25, poles: 30,
 aliases: ['F90'],
 src: '公开报道：老款 F90 控制器峰值放流 25 A；相电流为估算；电自设计车速 25 km/h'
 },
 {
 id: 'f2z_110', name: '九号 F2z 110', series: 'F', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 30Ah 锂电 · 400W · 新国标电自', ctrl: '原厂控（过流保护 30±1 A）',
 bus: 30, phase: 90, phaseEst: true, top: 25, poles: 30,
 aliases: ['F2Z110', 'F2Z 110', 'F2Z110PRO', 'F2Z 90'],
 src: '九号 F2z 系列说明书：48V 30Ah、400W、控制器过流保护 30±1 A、设计车速 25 km/h；相电流为估算'
 }
,
 {
 id: "m3_95c_max",
 name: "九号 M395C MAX（M3 95c MAX）",
 series: "M3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 32Ah 铅酸 · 额定 2200W / 峰值 3300W · 12 寸电机",
 ctrl: "FOC 矢量控制器 / 鼹鼠控",
 bus: 55,
 phase: 288,
 busEst: true,
 phaseEst: true,
 top: 65,
 poles: 30,
 limits: { E: 30, D: 50, S: 65 },
 aliases: ["M3 95C MAX", "M395CMAX", "M395"],
 src: "九号官网/百度百科：72V32Ah、额定 2200W/峰值 3300W、极速 65 km/h；相 288A 参考同系，母线 55A 估算"
 },
 {
 id: "m3_95c_max_sq",
 name: "九号 M395C MAX 闪骑（M3 95c MAX）",
 series: "M3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 32Ah 铅酸 · 额定 3000W / 峰值 4100W · 12 寸电机",
 ctrl: "鼹鼠控（288A 电流控制）",
 bus: 60,
 phase: 288,
 busEst: true,
 phaseEst: false,
 top: 75,
 poles: 30,
 limits: { E: 35, D: 58, S: 75 },
 aliases: ["M3 95C MAX 闪骑", "M395C MAX 闪骑", "M395CMAX闪骑", "M395CMAXSQ"],
 src: "九号闪骑发布/百度百科：72V32Ah、3000W/4100W、极速 75 km/h、288A 电流控制；母线 60A 估算"
 },
 {
 id: "m3_85c_max_sq",
 name: "九号 M385C MAX 闪骑（M3 85c MAX）",
 series: "M3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 23Ah 铅酸 · 额定 3000W / 峰值 4100W · 12 寸电机",
 ctrl: "鼹鼠控（288A 电流控制）",
 bus: 55,
 phase: 288,
 busEst: true,
 phaseEst: false,
 top: 70,
 poles: 30,
 limits: { E: 28, D: 50, S: 70 },
 aliases: ["M3 85C MAX 闪骑", "M385C MAX 闪骑", "M385CMAX闪骑", "M385CMAXSQ"],
 src: "九号闪骑发布/电摩范：72V23Ah、3000W/4100W、极速 70 km/h（氮气 75）、288A 电流控制；母线 55A 估算"
 },
 {
 id: "m3_100_sq",
 name: "九号 M3100 闪骑（M3 100 闪骑）",
 series: "M3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 平台 · 额定 4000W / 峰值 6500W · 12 寸 45 叠高电机",
 ctrl: "鼹鼠控（350A 相电流）",
 bus: 65,
 phase: 350,
 busEst: true,
 phaseEst: false,
 top: 90,
 poles: 30,
 limits: { E: 40, D: 65, S: 90 },
 aliases: ["M3 100 闪骑", "M3100 闪骑", "M3100闪骑", "M3100SQ"],
 src: "九号 2026 年 7 月 M3 闪骑发布：4000W/6500W、350A 相电流、极速 90 km/h；母线 65A 估算"
 },
 {
 id: "m3_85_sq",
 name: "九号 M3 85 闪骑",
 series: "M3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 平台 · 额定 3000W / 峰值 4100W · 12 寸电机",
 ctrl: "鼹鼠控（288A 电流控制，推算）",
 bus: 60,
 phase: 350,
 busEst: true,
 phaseEst: true,
 top: 85,
 poles: 30,
 limits: { E: 38, D: 62, S: 85 },
 aliases: ["M3 85 闪骑", "M385闪骑", "M385SQ"],
 src: "九号 2026 年 7 月 M3 闪骑发布：额定 3000W / 峰值 4100W、极速 85 km/h；母线 60A、相 288A 按同系推算"
 },
 {
 id: "n3_85c",
 name: "九号 N3 85c",
 series: "N3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 22/24Ah 铅酸 · 额定 1200W / 峰值 2300W · 10 寸电机",
 ctrl: "九号定制控制器 / 全套鼹鼠控",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 52,
 poles: 30,
 limits: { E: 26, D: 38, S: 52 },
 aliases: ["N3 85C", "N385C"],
 src: "九号官网对比/百度百科：72V22-24Ah、1200W/2300W、极速 52 km/h；母线 30A、相 90A 按同系推算"
 },
 {
 id: "n85c",
 name: "九号 N85c",
 series: "N",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 23Ah 铅酸 · 额定 1200W / 峰值 2200W · 10 寸电机",
 ctrl: "九号定制控制器",
 bus: 30,
 phase: 85,
 busEst: true,
 phaseEst: true,
 top: 51,
 poles: 30,
 limits: { E: 26, D: 38, S: 51 },
 aliases: ["N85C"],
 src: "九号官网对比：72V23Ah、1200W/2200W、极速 51 km/h；母线 30A、相 85A 按同系推算"
 },
 {
 id: "nz_mix",
 name: "九号 Nz MIX",
 series: "Nz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 平台（电池仓最大可装 72V32Ah 铅酸）· 标称 400W / 实际 1200W / 峰值 2300W",
 ctrl: "35A 放流控制器",
 bus: 35,
 phase: 90,
 busEst: false,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["NZ MIX", "NZMIX"],
 src: "什么值得买拆解评测：Nz MIX 控制器 35A 放流、电机标称 400W（实际 1200W、峰值 2300W）、平路实测 50-55 km/h；相电流 90A 估算；新国标电自 25 km/h"
 },
 {
 id: "nz_mix_2025",
 name: "九号 Nz MIX 2025",
 series: "Nz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 平台 · 标称 400W / 实际 1200W · 25 款升级前后双碟刹",
 ctrl: "35A 放流控制器（同 Nz MIX）",
 bus: 35,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Nz MIX 2025", "NZMIX2025"],
 src: "电摩之家/评测：25 款 Nz MIX 升级前碟后碟，动力同 1200W 平台；控制器按 35A 参考；相电流 90A 估算"
 },
 {
 id: "mz_mix_2024",
 name: "九号 Mz MIX（2024）",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 13Ah 铅酸 · 400W · L55 电控 · 新国标电自",
 ctrl: "L55 电控",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz MIX 2024", "MZMIX2024", "Mz MIX", "MZMIX"],
 src: "IT之家/九号发布：2024 款 Mz MIX 48V13Ah 铅酸、400W、L55 电控、电自 25 km/h；母线 30A、相 90A 估算"
 },
 {
 id: "mz_mix_2025",
 name: "九号 Mz MIX 2025",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 12Ah 铅酸（可选锂电）· 标称 400W / 平台额定 1500W · 5 寸 TFT",
 ctrl: "RideyFUN 鼹鼠控 / CBS+TCS",
 bus: 30,
 phase: 105,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz MIX 2025", "MZMIX2025"],
 src: "百度百科/什么值得买横测：400W（平台 1500W）、48V12Ah 铅酸、25 km/h；母线 30A、相 105A 估算"
 },
 {
 id: "mz_110",
 name: "九号 Mz 110",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 30Ah 锂电 · 400W · 新国标电自",
 ctrl: "L55 电控（同 Mz MIX）",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz 110", "MZ110"],
 src: "九号/电摩之家：Mz 110 为 Mz MIX 搭配原生 48V30Ah 锂电版本，400W、25 km/h；参数按同平台估算"
 },
 {
 id: "mz_max",
 name: "九号 Mz MAX",
 series: "Mz",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "48/72V 平台（支持 72V32/38Ah 铅酸）· V6 电机 额定 1500-1900W / 峰值 2600-3300W",
 ctrl: "鼹鼠控 / 双通道 ABS + TCS",
 bus: 50,
 phase: 150,
 busEst: true,
 phaseEst: true,
 top: 65,
 poles: 30,
 limits: { E: 30, D: 48, S: 65 },
 aliases: ["Mz MAX", "MZMAX"],
 src: "摩托范/什么值得买 2025 评测：额定 1500W（部分批次 1900W）/峰值 2600W（3300W）、极速 55-65 km/h；母线 50A、相 150A 估算"
 },
 {
 id: "mz_120",
 name: "九号 Mz 120",
 series: "Mz",
 cls: "电轻摩",
 ebike: false,
 voltage: 48,
 platform: "48V 30Ah 锂电（可升 60Ah）· 额定 1500W · 原厂氮气加速",
 ctrl: "鼹鼠控（支持氮气模式）",
 bus: 35,
 phase: 105,
 busEst: true,
 phaseEst: true,
 top: 50,
 poles: 30,
 limits: { E: 25, D: 38, S: 50 },
 aliases: ["Mz 120", "MZ120"],
 src: "什么值得买四车横测：Mz 120 额定 1500W、48V30Ah 锂电（可升 4860）、极速 50 km/h、氮气模式；母线/相电流按 1500W 平台估算"
 },
 {
 id: "mz1_30",
 name: "九号 Mz1 30（2026）",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 12Ah 铅酸 · 400W · L50 控制器 · 新国标电自",
 ctrl: "L50 控制器",
 bus: 25,
 phase: 75,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz1 30", "MZ130"],
 src: "摩托车参数库（58moto）：2026 款 Mz1 30，48V12Ah 铅酸、400W、L50 控制器、25 km/h；母线/相电流估算"
 },
 {
 id: "mz3_30",
 name: "九号 Mz3 30（2026）",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 12Ah 铅酸 · 400W · 新国标电自",
 ctrl: "原厂控（L50 级）",
 bus: 25,
 phase: 75,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz3 30 普通版", "Mz330 普通版", "Mz3 30 标准版"],
 src: "摩托车参数库（58moto）：2026 款 Mz3 30，48V12Ah 铅酸、400W、25 km/h；控制器与电流按同平台估算"
 },
 {
 id: "mz3_30_sq",
 name: "九号 Mz330 闪骑（Mz3 30 闪骑）",
 series: "Mz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 12Ah 铅酸 · 400W · 闪骑系列电自 · 90/90-12 + 110/70-12 轮胎",
 ctrl: "原厂控（L50 级）",
 bus: 25,
 phase: 75,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Mz330", "MZ330", "Mz3 30", "Mz330 闪骑", "Mz3 30 闪骑", "Mz 330 闪骑", "MZ330闪骑", "MZ330SQ"],
 src: "摩托车参数库（58moto）：2026 款 Mz3 30 闪骑，48V12Ah 铅酸、400W、25 km/h；控制器与电流估算"
 },
 {
 id: "fz_mix_2025",
 name: "九号 Fz MIX 2025",
 series: "Fz",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 12Ah 铅酸（最大可装 72V23Ah）· 标称 400W / 平台额定 1200W",
 ctrl: "原厂控（RideyFUN Air）",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["Fz MIX 2025", "FZMIX2025", "Fz MIX", "FZMIX"],
 src: "太平洋/百度百科：400W、48V12Ah 铅酸、25 km/h；什么值得买横测平台额定 1200W、解锁极速约 50 km/h；母线/相电流估算"
 },
 {
 id: "f2z_110_max",
 name: "九号 F2z 110 MAX",
 series: "F",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 30Ah 锂电 · 400W · 鼹鼠控 · 氮气模式 · 单通道 ABS",
 ctrl: "鼹鼠控制器（氮气模式）",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["F2z 110 MAX", "F2Z110MAX", "F2Z110 MAX"],
 src: "摩托范：2025 款 F2z 110 MAX，400W 电机、48V30Ah 锂电、鼹鼠控制器、氮气模式、新国标 25 km/h；电流按同系估算"
 },
 {
 id: "jxs1_mk2",
 name: "九号 机械师 1 MK2",
 series: "机械师",
 cls: "电自",
 ebike: true,
 voltage: 48,
 platform: "48V 锂电平台 · 400W 标称 / 1800W 电机 · 新国标电自",
 ctrl: "鼹鼠控（机械师平台）",
 bus: 40,
 phase: 120,
 busEst: true,
 phaseEst: true,
 top: 25,
 poles: 30,
 aliases: ["机械师1 MK2", "机械师1MK2", "机械师 1 MK2", "JXS1MK2"],
 src: "电摩之家：机械师 1 MK2 搭载 1800W 电机，实测极速约 60 km/h（电自平台，新国标限速 25）；母线 40A、相 120A 估算"
 },
 {
 id: "q3_85c",
 name: "九号 Q3 85c",
 series: "Q3",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 23Ah 铅酸 · 额定 1200W / 峰值 2300W · 10 寸电机",
 ctrl: "九号定制控制器",
 bus: 30,
 phase: 90,
 busEst: true,
 phaseEst: true,
 top: 52,
 poles: 30,
 limits: { E: 26, D: 38, S: 52 },
 aliases: ["Q3 85C", "Q385C"],
 src: "九号官网对比：Q3 85c 72V23Ah、1200W/2300W、极速 52 km/h；母线 30A、相 90A 按同系推算"
 },
 {
 id: "m5_200",
 name: "九号 M5 200",
 series: "M5",
 cls: "电摩",
 ebike: false,
 voltage: 72,
 platform: "72V 90Ah 锂电 · 额定 9000W · 极速 110 km/h · 大踏板电摩",
 ctrl: "鼹鼠控（大功率平台）",
 bus: 100,
 phase: 450,
 busEst: true,
 phaseEst: true,
 top: 110,
 poles: 30,
 limits: { E: 50, D: 80, S: 110 },
 aliases: ["M5 200", "M5200"],
 src: "九号官网产品对比：M5 200 72V90Ah 锂电、额定 9000W、最高 110 km/h；母线 100A、相 450A 估算"
 }
 ];

 var UNLOCK = {
 mmax_110p: { top: 60, topText: '约 60 km/h（72V 电池 65–70）', bus: 45, phase: 180, busEst: false, phaseEst: false, src: 'Mmax 说明书：过流保护 45±2A；E180LV 相电流 180A；解限速实测约 60 km/h' },
 f90m: { top: 50, bus: 25, phase: 75, busEst: true, phaseEst: true, src: 'L50 电控放流 20A，解限速平路约 50 km/h；相电流估算' },
 f90: { top: 48, bus: 25, phase: 75, busEst: true, phaseEst: true, src: '老款 F90 峰值放流 25A，解限速约 45–50 km/h；相电流估算' },
 f2z_110: { top: 55, topText: '55–60 km/h（车主实测 50–60）', bus: 30, phase: 90, busEst: false, phaseEst: true, src: '说明书：48V30Ah、过流保护 30±1A；车主问答解速后 50–60 km/h' },
 f2z_110_max: { top: 55, bus: 30, phase: 90, busEst: true, phaseEst: true, src: '同 F2z 平台 30A 级控制器，解限速约 55 km/h；电流估算' },
 nz_mix: { top: 55, topText: '50–55 km/h（下坡 55–60）', bus: 35, phase: 90, busEst: false, phaseEst: true, src: '什么值得买：35A 放流、实际 1200W/峰值 2300W，平路 50–55、下坡 55–60 km/h；相电流估算' },
 nz_mix_2025: { top: 55, bus: 35, phase: 90, busEst: true, phaseEst: true, src: '同 Nz MIX 平台 35A 放流，解限速约 50–55 km/h（推算）' },
 mz_mix_2024: { top: 73, topText: '48V 约 55；72V20A 锂电 GPS 实测 73 km/h', bus: 40, phase: 120, busEst: true, phaseEst: true, src: '网络实测：2024 款 Mz MIX 解限速 + 72V20A 锂电 GPS 73 km/h；电流估算' },
 mz_mix_2025: { top: 58, topText: '约 54–58 km/h（7232 铅酸实测 54）', bus: 35, phase: 105, busEst: true, phaseEst: true, src: '网络实测：2025 款 7232 铅酸解限速 54 km/h；平台 1500W、35A 级电控' },
 mz_110: { top: 55, bus: 35, phase: 105, busEst: true, phaseEst: true, src: '同 Mz 2025 平台（V6 1500W、L55），解限速约 55 km/h；电流估算' },
 mz1_30: { top: 45, bus: 25, phase: 75, busEst: true, phaseEst: true, src: 'L50 级 400W 平台，解限速普遍约 45 km/h；电流估算' },
 mz3_30: { top: 55, topText: '约 50–55 km/h', bus: 30, phase: 90, busEst: true, phaseEst: true, src: 'Mz3 30 普通版解限速约 50–55 km/h；电流估算' },
 mz3_30_sq: { top: 80, topText: '48V 约 54；72V 大锂电/解速固件 68–80+ km/h', bus: 70, phase: 210, busEst: false, phaseEst: true, src: '车主实测：48V 约 54；72V120Ah 满把 68；社区解速固件 70+（表显 80）；默认 70A 放流、最大 85A，相电流估算' },
 fz_mix_2025: { top: 52, topText: '50–55 km/h', bus: 35, phase: 90, busEst: false, phaseEst: true, src: '什么值得买：L50 电控 35A 放流，3 档解限速后约 50–55 km/h；相电流估算' },
 jxs1_mk2: { top: 60, bus: 40, phase: 120, busEst: true, phaseEst: true, src: '电摩之家：1800W 电机，实测极速约 60 km/h；母线 40A、相 120A 估算' }
 };
 // 电自解除限速后按：原厂控制器 + 原厂电机 + 换高倍率高压锂电（72V，非原厂 48V 电池）测算
 var UNLOCK2 = {
    mmax_110p: { top: 72, topText: '换 72V 高倍率电池约 69–75 km/h（实测/估算）', bus: 50, phase: 180, busEst: false, phaseEst: false, src: 'Mmax 说明书 45±2A、E180LV 相 180A；换 72V 高倍率电池放流 50A，极速约 72 km/h' },
    f90m: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 32, phase: 85, busEst: true, phaseEst: true, src: '400W 平台原厂控；换 72V 高倍率电池约 58 km/h（估算）' },
    f90: { top: 56, topText: '换 72V 高倍率电池约 53–59 km/h（实测/估算）', bus: 32, phase: 85, busEst: true, phaseEst: true, src: '老款 F90 原厂控；换 72V 高倍率电池约 56 km/h（估算）' },
    f2z_110: { top: 62, topText: '换 72V 高倍率电池约 59–65 km/h（实测/估算）', bus: 35, phase: 100, busEst: true, phaseEst: true, src: '过流保护 30±1A；换 72V 高倍率电池放流约 35A，极速约 62 km/h（估算）' },
 f2z_110_max: { top: 62, topText: '换 72V 高倍率电池约 59–65 km/h（估算）', bus: 35, phase: 100, busEst: true, phaseEst: true, src: '同 F2z 平台 30A 级控制器 + 换 72V 高倍率电池（估算）' },
    nz_mix: { top: 55, topText: '落地实测约 55 km/h（72V23Ah 石墨烯）；升级 72V 锂电约 50–55', bus: 35, phase: 100, busEst: false, phaseEst: true, src: '什么值得买实测：Nz MIX 400W 电机（峰值 2300W）、L50 控 35A 放流，72V23Ah 落地极速约 55；升级 72V 锂电约 50–55；母线不超 40A（原车空开 40A）' },
    nz_mix_2025: { top: 55, topText: 'B 站车主实测解速后三档极速约 50；落地约 55', bus: 35, phase: 100, busEst: false, phaseEst: true, src: 'B 站车主：25 款 Nz MIX（4832 铅酸）解速后三档极速约 50；控支持 48/60/72V，母线不超 40A（原车空开 40A）；换 72V 高倍率锂电约 55（估算）' },
    mz_mix_2024: { top: 73, topText: '72V20A 锂电 GPS 实测 73；换 72V 高倍率锂电约 74–78', bus: 40, phase: 110, busEst: true, phaseEst: true, src: '实测：2024 款 Mz MIX（48V13Ah 铅酸 + 400W + L55 电控）72V20A 锂电解限 GPS 73；换 72V 高倍率锂电约 74–78（估算）' },
    mz_mix_2025: { top: 68, topText: '7232 铅酸实测 54；换 72V 高倍率约 65–70 km/h', bus: 40, phase: 110, busEst: true, phaseEst: true, src: '实测：2025 款 7232 铅酸解限速 54；换 72V 高倍率 锂电约 68（估算）' },
    mz_110: { top: 68, topText: '换 72V 高倍率电池约 65–71 km/h（实测/估算）', bus: 40, phase: 110, busEst: true, phaseEst: true, src: '同 Mz 2025 平台（1500W 级），换 72V 高倍率锂电约 68（估算）' },
    mz1_30: { top: 56, topText: '换 72V 高倍率电池约 53–59 km/h（实测/估算）', bus: 30, phase: 80, busEst: true, phaseEst: true, src: 'L50 级 400W 平台，换 72V 高倍率电池（估算）' },
    mz3_30: { top: 68, topText: '换 72V 高倍率电池约 65–71 km/h（实测/估算）', bus: 40, phase: 105, busEst: true, phaseEst: true, src: '车主实测：72V120Ah 大单体满把极速 68（续航 100km）；换 72V 高倍率锂电约 65–70' },
    mz3_30_sq: { top: 65, topText: '视频实测：换 7232 电池解速后 E 档 45、D/S 档极速 65；72V120Ah 大单体满把约 68', bus: 45, phase: 160, busEst: true, phaseEst: true, src: '视频号实测：Mz330 闪骑换 7232 电池魔法后 E 档 45、D 档 65、S 档 65（D/S 极速相同）；72V120Ah 大单体满把约 68；母线 45A、相 160A 估算' },
    fz_mix_2025: { top: 60, topText: '72V52A 铁锂实测 54.5；换高倍率 72V 约 58–62 km/h', bus: 38, phase: 100, busEst: true, phaseEst: true, src: '实测：Fz MIX 换 72V52A 磷酸铁锂平路 54.5、下坡 58.5、夏季约 60；换高倍率 72V 约 60（估算）' },
    jxs1_mk2: { top: 72, topText: '换 72V 高倍率电池约 69–75 km/h（实测/估算）', bus: 45, phase: 140, busEst: true, phaseEst: true, src: '机械师 1 MK2 1800W 电机；48V 约 60，换 72V 高倍率 锂电约 72（估算）' },
    fz_mix: { top: 60, topText: '72V52A 铁锂实测 54.5；换高倍率 72V 约 58–62 km/h', bus: 38, phase: 100, busEst: true, phaseEst: true, src: '实测：Fz MIX 换 72V52A 铁锂平路 54.5、下坡 58.5；换高倍率 72V 约 60（估算）' },
    fz1_60: { top: 55, topText: '换 72V 高倍率电池约 52–58 km/h（实测/估算）', bus: 30, phase: 80, busEst: true, phaseEst: true, src: 'Fz1 60 原厂控 + 换 72V 高倍率电池（估算）' },
    fz2_90: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 32, phase: 85, busEst: true, phaseEst: true, src: 'Fz2 90 原厂控 + 换 72V 高倍率电池（估算）' },
    fz3_110: { top: 62, topText: '换 72V 高倍率电池约 59–65 km/h（实测/估算）', bus: 34, phase: 95, busEst: true, phaseEst: true, src: 'L50 控制器 + 换 72V 高倍率电池（估算）' },
    fz5_110: { top: 65, topText: '换 72V 高倍率电池约 62–68 km/h（实测/估算）', bus: 38, phase: 100, busEst: true, phaseEst: true, src: 'Fz5 110 原厂控 + 换 72V 高倍率锂电（估算）' },
    fz5_130: { top: 68, topText: '换 72V 高倍率电池约 65–71 km/h（实测/估算）', bus: 40, phase: 110, busEst: true, phaseEst: true, src: 'Fz5 130 原厂控 + 换 72V 高倍率锂电约 68（估算）' },
    mmax2_110p: { top: 78, topText: '标准模式实测 70–75；52V60Ah 约 78–80；解电机固件 + 72V 才可到 105', bus: 70, phase: 250, busEst: true, phaseEst: true, src: '实测：MMAX2 110P（10 寸 2700W、72V32Ah 锂电）标准模式 70–75；52V60Ah 约 78–80；解电机固件至 3500W + 72V 可破 100（105）；母线 70A、相 250A 估算' },
    bmax90: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 32, phase: 85, busEst: true, phaseEst: true, src: 'Bmax90 原厂控 + 换 72V 高倍率电池（估算）' },
    c90: { top: 65, topText: '换 72V 高倍率电池约 62–68 km/h（实测/估算）', bus: 35, phase: 100, busEst: true, phaseEst: true, src: 'C90 原厂控 + 换 72V 高倍率电池（估算）' },
    a2z_90: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 30, phase: 80, busEst: true, phaseEst: true, src: 'A2z 90 原厂控 + 换 72V 高倍率电池（估算）' },
    vz_mix: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 30, phase: 80, busEst: true, phaseEst: true, src: 'Vz MIX 原厂控 + 换 72V 高倍率电池（估算）' },
    qz1_60: { top: 55, topText: '换 72V 高倍率电池约 52–58 km/h（实测/估算）', bus: 28, phase: 75, busEst: true, phaseEst: true, src: 'Qz1 60 原厂控 + 换 72V 高倍率 电池（估算）' },
    qz3_30: { top: 58, topText: '换 72V 高倍率电池约 55–61 km/h（实测/估算）', bus: 30, phase: 80, busEst: true, phaseEst: true, src: 'Qz3 30 原厂控 + 换 72V 高倍率电池（估算）' }
 };

 var EXTRA = [
 { id: 'm3_85c_max', name: '九号 M385C MAX（M3 85c MAX）', series: 'M3', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 23Ah 铅酸 · 额定 2200W / 峰值 3300W · 12 寸', ctrl: 'FOC / 鼹鼠控',
 bus: 50, phase: 250, busEst: true, phaseEst: true, top: 65, poles: 30, limits: { E: 28, D: 48, S: 65 },
 aliases: ['M3 85C MAX', 'M385C MAX', 'M385CMAX'], src: '九号官网/摩托范：M3 85c MAX 系列 72V23Ah 铅酸、12 寸电机、极速 65–70；母线 50A、相 250A 估算' },
 { id: 'm3_85c', name: '九号 M385C（M3 85c）', series: 'M3', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 24Ah · 1500W / 2300W · 12 寸', ctrl: 'FOC / 鼹鼠控（相线 160–180A）',
 bus: 40, phase: 180, busEst: false, phaseEst: false, top: 52, poles: 30, limits: { E: 26, D: 38, S: 52 }, capBus: 40,
 aliases: ['M3 85C', 'M385C', 'M385', 'M3 85 C', 'M385 C'], src: '官网 / 摩托范：72V24Ah 1500W/2300W、极速 52；原厂控制器硬件最高支持 40A 放电（实测 0xA6 写完 100 放电仍只有 40A；0x01/0xA6=40、0x02/0x2C=40、F 档起步峰值≈41.5A），0xA6 只能在 40A 内往下调；相线 160–180A（网络资料，预设按上限 180A 封顶）' },
 { id: 'm3_95c', name: '九号 M395C（M3 95c）', series: 'M3', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah · 1500W / 2600W · 12 寸', ctrl: 'FOC / 鼹鼠控',
 bus: 40, phase: 120, busEst: true, phaseEst: true, top: 55, poles: 30, limits: { E: 28, D: 42, S: 55 },
 aliases: ['M3 95C', 'M395C', 'M395', 'M3 95 C', 'M395 C'], src: '官网对比 / 摩托范；电流按同系估算' },
 { id: 'm1_85', name: '九号 M1 85', series: 'M1', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 24Ah · 1500W 级 · 全速续航 67 km', ctrl: '九号定制',
 bus: 35, phase: 105, busEst: true, phaseEst: true, top: 55, topEst: true, poles: 30, limits: { E: 28, D: 42, S: 55 },
 aliases: ['M1 85', 'M185'], src: '搜狐 / 九号上市：72V24Ah；极速与电流为估算' },
 { id: 'm1_100', name: '九号 M1 100', series: 'M1', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 35Ah · 2000W / 3900W · 续航 100 km', ctrl: '九号定制',
 bus: 45, phase: 150, busEst: true, phaseEst: true, top: 60, poles: 30, limits: { E: 32, D: 46, S: 60 },
 aliases: ['M1 100', 'M1100'], src: '搜狐 / 九号上市：2000W/3900W、60 km/h；电流估算' },
 { id: 'm1_sq', name: '九号 M1 闪骑', series: 'M1', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 35Ah · 峰值 4300W · 续航 55 km', ctrl: '鼹鼠控',
 bus: 55, phase: 180, busEst: true, phaseEst: true, top: 75, poles: 30, limits: { E: 35, D: 55, S: 75 },
 aliases: ['M1 闪骑', 'M1 100 闪骑', 'M1SQ'], src: '百科·九号M系列：4300W、75 km/h；电流估算' },
 { id: 'm5_100', name: '九号 M5 100', series: 'M5', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah 铅酸 · 额定 2700W · 极速 68 km/h', ctrl: '鼹鼠控',
 bus: 50, phase: 200, busEst: false, phaseEst: true, top: 68, poles: 30, limits: { E: 35, D: 52, S: 68 },
 unlock: { top: 90, topText: '90–101 km/h（官方 OTA 80A 后）', bus: 80, phase: 300, busEst: false, phaseEst: true, src: '官方 M5 动力 OTA：放流 50A 升 80A，极速 68 升 90，GPS 实测 99–101；相电流估算' },
 aliases: ['M5 100', 'M5100'], src: '什么值得买：原厂 50A 放流、极速 68 km/h；OTA 后 80A、极速 90 km/h' },
 { id: 'm5_125', name: '九号 M5 125', series: 'M5', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 30Ah×2 锂电 · 双电版', ctrl: '鼹鼠控',
 bus: 65, phase: 250, busEst: true, phaseEst: true, top: 90, topEst: true, poles: 30, limits: { E: 40, D: 65, S: 90 },
 aliases: ['M5 125', 'M5125'], src: '百科·九号M5：双电版 72V30Ah×2、续航约 120 km；极速与电流按同系估算' },
 { id: 'm5_150', name: '九号 M5 150 / MK2', series: 'M5', cls: '电摩', ebike: false, voltage: 72,
 platform: '额定 4000W · 2026-12 官宣新品', ctrl: '鼹鼠控',
 bus: 60, phase: 250, busEst: true, phaseEst: true, top: 75, topEst: true, poles: 30, limits: { E: 35, D: 55, S: 75 },
 aliases: ['M5 150', 'M5 MK2', 'M5150', 'M5MK2'], src: '网易/官宣：12 月 27 日发布，4kW、75 km/h；参数以官方为准' },
 { id: 'm95c_plus_mk2', name: '九号 M95C+ MK2', series: 'M', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah · 1500W / 2600W · 10 寸', ctrl: '九号定制',
 bus: 35, phase: 105, busEst: true, phaseEst: true, top: 55, poles: 30, limits: { E: 26, D: 40, S: 55 },
 aliases: ['M95C+ MK2', 'M95C+MK2', 'M95CPLUS'], src: '百科·九号M系列：极速 55 km/h；电流估算' },
 { id: 'n70c', name: '九号 N70C', series: 'N', cls: '电轻摩', ebike: false, voltage: 60,
 platform: '60V 20Ah · 800W · 10 寸', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 45, topEst: true, poles: 30, limits: { E: 22, D: 32, S: 45 },
 aliases: ['N70C', 'N70 C'], src: '官网 / 门店：60V20Ah、800W 轻摩；极速与电流估算' },
 { id: 'n90c', name: '九号 N90C', series: 'N', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah · 1200W / 2200W · 10 寸', ctrl: '九号定制',
 bus: 30, phase: 90, busEst: true, phaseEst: true, top: 52, topEst: true, poles: 30, limits: { E: 26, D: 38, S: 52 },
 aliases: ['N90C', 'N90 C'], src: '官网 / 门店：72V32Ah；极速与电流按 N 系估算' },
 { id: 'n3_70', name: '九号 N3 70（2026）', series: 'N3', cls: '电轻摩', ebike: false, voltage: 60,
 platform: '60V 20Ah · 800W / 1900W · 轻摩', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 45, topEst: true, poles: 30, limits: { E: 22, D: 32, S: 45 },
 aliases: ['N3 70', 'N370', 'N3 70 2026'], src: '官网 / ZOL：N3 70 为 2026 轻摩，最高 45 km/h；电流估算' },
 { id: 'n3_110', name: '九号 N3 110 远征版', series: 'N3', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 50Ah 锂电 · 额定 2300W · 2027 款', ctrl: '鼹鼠控',
 bus: 40, phase: 120, busEst: true, phaseEst: true, top: 65, poles: 30, limits: { E: 30, D: 48, S: 65 },
 aliases: ['N3 110', 'N3110', 'N3 110 远征版', 'N390闪骑'], src: '网易 / 官宣：12 月 27 日发布，2.3kW、65 km/h、72V50Ah；电流估算' },
 { id: 'n1_70', name: '九号 N1 70', series: 'N', cls: '电轻摩', ebike: false, voltage: 60,
 platform: '60V 20Ah · 800W · 轻摩', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 45, topEst: true, poles: 30, limits: { E: 22, D: 32, S: 45 },
 aliases: ['N1 70', 'N170'], src: '官网：3799 元轻摩；极速与电流估算' },
 { id: 'n1_85', name: '九号 N1 85', series: 'N', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 平台 · 1200W 级 · 鼹鼠控体验', ctrl: '鼹鼠控',
 bus: 35, phase: 105, busEst: true, phaseEst: true, top: 55, topEst: true, poles: 30, limits: { E: 28, D: 42, S: 55 },
 aliases: ['N1 85', 'N185'], src: '百科·鼹鼠控：2026 年 N1 85 带电控体验；其余估算' },
 { id: 'q70c', name: '九号 Q70c', series: 'Q', cls: '电轻摩', ebike: false, voltage: 60,
 platform: '60V 20Ah · 800W · 轻摩', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 45, topEst: true, poles: 30, limits: { E: 22, D: 32, S: 45 },
 aliases: ['Q70C', 'Q70 C'], src: '官网：2999 元轻摩；极速与电流估算' },
 { id: 'q3_70', name: '九号 Q3 70', series: 'Q3', cls: '电轻摩', ebike: false, voltage: 60,
 platform: '60V 20Ah · 800W / 1900W · 轻摩', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 45, poles: 30, limits: { E: 22, D: 32, S: 45 },
 aliases: ['Q3 70', 'Q370'], src: 'IT之家 / 百科：Q3 70 60V20Ah、800W/1900W、45 km/h；电流估算' },
 { id: 'q5_85c', name: '九号 Q5 85c', series: 'Q5', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah · 1500W / 2600W · 10 寸', ctrl: '九号定制',
 bus: 35, phase: 105, busEst: true, phaseEst: true, top: 55, poles: 30, limits: { E: 26, D: 40, S: 55 },
 aliases: ['Q5 85C', 'Q585C'], src: '官网对比：Q5 85c 72V32Ah、1500W/2600W、55 km/h；电流估算' },
 { id: 'q5_95c', name: '九号 Q5 95c', series: 'Q5', cls: '电摩', ebike: false, voltage: 72,
 platform: '72V 32Ah · 1500W / 2600W · 10 寸', ctrl: '九号定制',
 bus: 40, phase: 120, busEst: true, phaseEst: true, top: 55, poles: 30, limits: { E: 28, D: 42, S: 55 },
 aliases: ['Q5 95C', 'Q595C'], src: '官网对比：Q5 95c 72V32Ah、1500W/2600W、55 km/h；电流估算' },
 { id: 'fz_mix', name: '九号 Fz MIX（老款）', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 13Ah · 400W / 1200W · L50 35A', ctrl: 'L50 电控',
 bus: 35, phase: 90, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 55, topText: '50–55 km/h', bus: 35, phase: 90, phaseEst: true },
 aliases: ['Fz MIX 2024', 'FZMIX2024'], src: '什么值得买：35A 控制器，解限速 50–55 km/h；相电流估算' },
 { id: 'fz1_60', name: '九号 Fz1 60', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 20Ah · 400W · 10 寸', ctrl: 'RideyFUN AIR',
 bus: 20, phase: 60, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 45, bus: 25, phase: 70, busEst: true, phaseEst: true },
 aliases: ['Fz1 60', 'FZ160'], src: '官网：Fz1 60 48V20Ah、400W；解限速与电流为同平台估算' },
 { id: 'fz2_90', name: '九号 Fz2 90', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 24Ah · 400W · 10 寸', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 48, bus: 28, phase: 80, busEst: true, phaseEst: true },
 aliases: ['Fz2 90', 'FZ290'], src: '官网：Fz2 90 新国标电自；解限速与电流为同平台估算' },
 { id: 'fz3_110', name: '九号 Fz3 110', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 30Ah · 400W · 10 寸', ctrl: 'RideyFUN',
 bus: 30, phase: 90, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 50, topText: '约 50 km/h（L50 控制器解码实测）', bus: 32, phase: 90, busEst: true, phaseEst: true },
 aliases: ['Fz3 110', 'FZ3110'], src: '官网：Fz3 110 48V30Ah、400W；解限速与电流估算' },
 { id: 'fz5_110', name: '九号 Fz5 110', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 30Ah · 400W · 12 寸 · L55', ctrl: 'L55 电控',
 bus: 30, phase: 90, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 58, topText: '约 55–58 km/h', bus: 35, phase: 105, busEst: true, phaseEst: true },
 aliases: ['Fz5 110', 'FZ5110'], src: '百科·九号Fz5：48V30Ah、400W、L55、25 km/h；解限速与电流估算' },
 { id: 'fz5_130', name: '九号 Fz5 130', series: 'Fz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 30Ah · 400W · 围栏式车架', ctrl: 'L55 级电控',
 bus: 30, phase: 90, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 60, topText: '约 58–62 km/h（48V44Ah，双电并联更高）', bus: 35, phase: 105, busEst: true, phaseEst: true },
 aliases: ['Fz5 130', 'FZ5130'], src: '百科·九号Fz5：Fz5 130 围栏式车架、25 km/h；解限速与电流估算' },
 { id: 'mmax2_110p', name: '九号 机械师 MMAX2 110P', series: '机械师', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 30Ah · 400W / 峰值 2800W · 12 寸', ctrl: '鼹鼠控（放流 40A）',
 bus: 40, phase: 180, top: 25, poles: 30,
 unlock: { top: 80, topText: '48V54Ah 约 74；52V60Ah 实测 78–80；5280 锂电约 84', bus: 80, phase: 240, busEst: true, phaseEst: true, src: '实测：48V54Ah 平路 74；52V60Ah 原厂电机原厂控软解 78–80 km/h（峰值约 6.4kW）；相电流估算' },
 aliases: ['MMAX2 110P', 'MMAX2110P', '机械师二代', '机械师2'], src: '什么值得买/摩托范：额定放流 40A、实测解限速约 70 km/h；相电流按 E180 级估算' },
 { id: 'bmax90', name: '九号 Bmax90', series: 'B', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 24Ah · 400W', ctrl: '九号定制',
 bus: 30, phase: 75, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 47, bus: 30, phase: 75, busEst: true, phaseEst: true },
 aliases: ['Bmax90', 'BMAX 90', 'BMAX90'], src: '什么值得买车主：素车解限速极速 47 km/h；电流按 30A 级估算' },
 { id: 'c90', name: '九号 C90', series: 'C', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 25Ah · 400W', ctrl: '九号定制',
 bus: 30, phase: 90, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 55, bus: 30, phase: 90, busEst: true, phaseEst: true },
 aliases: ['C90'], src: '公开资料：48V25Ah；解限速约 55 km/h；估算' },
 { id: 'a2z_90', name: '九号 A2z 90', series: 'A', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 24Ah · 400W', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 45, bus: 28, phase: 75, busEst: true, phaseEst: true },
 aliases: ['A2z 90', 'A2Z90'], src: '九号电自 A2z 系列；解限速与电流估算' },
 { id: 'vz_mix', name: '九号 Vz MIX', series: 'V', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 平台 · 400W', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 45, bus: 25, phase: 70, busEst: true, phaseEst: true },
 aliases: ['Vz MIX', 'VZMIX'], src: '九号电自 V 系；解限速与电流估算' },
 { id: 'qz1_60', name: '九号 Qz1 60', series: 'Qz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 20Ah · 400W · 10 寸', ctrl: '九号定制',
 bus: 20, phase: 60, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 45, bus: 25, phase: 70, busEst: true, phaseEst: true },
 aliases: ['Qz1 60', 'QZ160'], src: 'IT之家：Qz1 60 48V20Ah、400W、25 km/h；解限速与电流估算' },
 { id: 'qz3_30', name: '九号 Qz3 30', series: 'Qz', cls: '电自', ebike: true, voltage: 48,
 platform: '48V 12Ah · 400W', ctrl: '九号定制',
 bus: 25, phase: 75, busEst: true, phaseEst: true, top: 25, poles: 30,
 unlock: { top: 45, bus: 25, phase: 75, busEst: true, phaseEst: true },
 aliases: ['Qz3 30', 'QZ330'], src: '九号 Qz3 电自；解限速与电流估算' }
 ];
 RAW = RAW.concat(EXTRA);

 var MODELS = RAW.map(function (m) {
 var o = {};
 for (var k in m) { if (Object.prototype.hasOwnProperty.call(m, k)) { o[k] = m[k]; } }
 if (o.ebike && UNLOCK2[o.id]) { o.unlock = UNLOCK2[o.id]; }
 if (!o.unlock && UNLOCK[o.id]) { o.unlock = UNLOCK[o.id]; }
 o.topEst = !!o.topEst;
 o.busEst = !!o.busEst;
 o.phaseEst = !!o.phaseEst;
 o.poles = o.poles || 30;
 o._normAliases = (o.aliases || []).map(norm).filter(function (a) { return a.length >= 3; });
 // 电自必须有「解除限速后」参考值；缺失时按同平台 48V 电自常见水平给保守估算（标估算）
 if (o.ebike && !o.unlock) {
 o.unlock = {
 top: 62, topText: '换 72V 高倍率电池约 60–65 km/h（同平台估算）', bus: r5(o.bus * 1.5), phase: r5(o.phase * 1.4),
 busEst: true, phaseEst: true,
 src: '同平台 400W 电自 + 换 72V 高倍率锂电估算（约 60–65 km/h，放流按原厂控上限 +50%），非实测'
 };
 }
 // 控制器最高放电（母线/相线封顶）：实车确认的控制器铭牌/硬上限写 capBus/capPhase；
 // 未单独标注的车型按「原厂与解限参考中较大值」作为控制器最高放电（不再凭空 +30% 给超规格预设）
 var bBus = Math.max(o.bus, (o.unlock && o.unlock.bus) || 0);
 var bPh = Math.max(o.phase, (o.unlock && o.unlock.phase) || 0);
 o.capBus = (typeof o.capBus === 'number' && o.capBus > 0) ? o.capBus : bBus;
 o.capPhase = (typeof o.capPhase === 'number' && o.capPhase > 0) ? o.capPhase : bPh;
 o.hard = { bus: Math.min(r5(bBus * 1.3), o.capBus), phase: Math.min(r5(bPh * 1.3), o.capPhase) };
 return o;
 });

 // 别名按长度倒序匹配，保证「E300P MK2」优先于「E300P」、「F90M」优先于「F90」
 var ALIAS_CANDS = [];
 MODELS.forEach(function (m) {
 m._normAliases.forEach(function (a) { ALIAS_CANDS.push({ model: m, alias: a, raw: m.aliases[0] || a }); });
 });
 ALIAS_CANDS.sort(function (a, b) { return b.alias.length - a.alias.length; });

 // 从 BLE 广播名 / SN 里尝试识别车型
 function identify(sn, name) {
 var hay = norm(String(name || '') + ' ' + String(sn || ''));
 if (!hay) { return null; }
 for (var j = 0; j < ALIAS_CANDS.length; j++) {
 if (hay === ALIAS_CANDS[j].alias) {
 return { model: ALIAS_CANDS[j].model, basis: '完全匹配「' + ALIAS_CANDS[j].raw + '」' };
 }
 }
 for (var i = 0; i < ALIAS_CANDS.length; i++) {
 var c = ALIAS_CANDS[i];
 if (hay.indexOf(c.alias) >= 0) {
 var where = norm(name || '').indexOf(c.alias) >= 0 ? '广播名/设备名' : 'SN';
 return { model: c.model, basis: where + '含「' + c.raw + '」' };
 }
 }
 return null;
 }

 // ---------------------------------------------------------------
 // 档位分配（参考）：按原厂总限流/极速推算 E/D/S
 // ---------------------------------------------------------------
 function stockOf(m) {
 var bus = m.bus, ph = m.phase, top = m.top;
 var lE, lD, lS;
 if (m.ebike) { lE = lD = lS = 25; }
 else if (m.limits) { lE = m.limits.E; lD = m.limits.D; lS = m.limits.S; }
 else { lE = r1(top * 0.48); lD = r1(top * 0.74); lS = top; }

 var out = {};
 var gearTable = [['E', 0.55, 0.65], ['D', 0.75, 0.82], ['S', 1.0, 1.0]];
 gearTable.forEach(function (t) {
 var g = t[0];
 out['maxPhase_' + g] = r5(ph * t[2]);
 out['busCont_' + g] = r5(bus * t[1]);
 out['ebrake_' + g] = r5(ph * (g === 'E' ? 0.08 : (g === 'D' ? 0.20 : 0.15)));
 out['coast_' + g] = g === 'D' ? 0 : r5(ph * (g === 'E' ? 0.15 : 0.12));
 out['regenLimit_' + g] = r5(bus * (g === 'E' ? 0.30 : (g === 'D' ? 0.35 : 0.50)));
 });
 out.nitro = r5(bus * 1.1);
 // 实车限流寄存器 DIS 0x01/0xA6：原厂 = 该车型原厂总限流；解限后按对应总流走
 out.disLimit = r5(bus);
 out.fwBase = r5(ph * 0.22);
 out.fwLow = r5(ph * 0.32);
 out.poles = m.poles || 30;
 out.limitE = lE; out.limitD = lD; out.limitS = lS;
 return out;
 }

 var LEVELS = [
 { id: 'stock', label: '原厂电流', desc: '按该车型原厂限流换算的档位分配（电自 25 km/h）' },
 { id: 'unlocked', label: '解除限速后', desc: '前提：原厂控制器 + 原厂电机 + 换高倍率/高压锂电（非原厂 48V 电池）。电自：按换电池后网络实测极速与放流；电摩：放开档位限速' },
 { id: 'balanced', label: '均衡电流', desc: '解除限速后基准上：母线/相电流 +12%，弱磁 +20%，限速 +6%' },
 { id: 'aggressive', label: '激励电流', desc: '解除限速后基准上：母线/相电流 +25%，弱磁 +40%，限速 +12%，封顶 +30%' }
 ];
 var LEVEL_MAP = { stock: LEVELS[0], unlocked: LEVELS[1], balanced: LEVELS[2], aggressive: LEVELS[3] };

 function clampToParam(id, v) {
 var XP = global.XCParams;
 var p = XP && XP.byId ? XP.byId[id] : null;
 if (!p) { return v; }
 v = clamp(v, p.min, p.max);
 var m = Math.pow(10, p.dec);
 return Math.round(v * m) / m;
 }

 // 生成某车型某档预设的「建议值表」（只包含档位电流、限速、弱磁、氮气、极对数）
 function baseStock(m, level) {
 var u = m.unlock || {};
 var unlocked = level !== 'stock';
 return stockOf({
 bus: unlocked ? (u.bus || m.bus) : m.bus,
 phase: unlocked ? (u.phase || m.phase) : m.phase,
 top: unlocked ? (u.top || m.top) : m.top,
 poles: m.poles,
 ebike: !unlocked && m.ebike,
 limits: unlocked ? null : m.limits
 });
 }

 function buildPreset(m, level) {
 var lv = LEVEL_MAP[level] || LEVEL_MAP.stock;
 var unlocked = level !== 'stock';
 var u = m.unlock || {};
 var baseBus = unlocked ? (u.bus || m.bus) : m.bus;
 var basePhase = unlocked ? (u.phase || m.phase) : m.phase;
 var baseTop = unlocked ? (u.top || m.top) : m.top;
 var s = baseStock(m, level);
 var out = {};
 var id;
 for (id in s) { if (Object.prototype.hasOwnProperty.call(s, id)) { out[id] = s[id]; } }
 if (unlocked) { out.limitE = out.limitD = out.limitS = baseTop; }
 if (level === 'balanced' || level === 'aggressive') {
 var sb = level === 'balanced' ? 1.12 : 1.25;
 var sl = level === 'balanced' ? 1.06 : 1.12;
 var fwB = level === 'balanced' ? 1.20 : 1.40;
 var fwL = level === 'balanced' ? 1.15 : 1.30;
 var nt = level === 'balanced' ? 1.22 : 1.35;
 ['E', 'D', 'S'].forEach(function (g) {
 out['busCont_' + g] = Math.min(m.hard.bus, r5(s['busCont_' + g] * sb));
 out['maxPhase_' + g] = Math.min(m.hard.phase, r5(s['maxPhase_' + g] * sb));
 out['limit' + g] = Math.min(170, r1(baseTop * sl));
 });
 out.fwBase = r5(s.fwBase * fwB);
 out.fwLow = r5(s.fwLow * fwL);
 out.nitro = Math.min(r5(baseBus * 1.4), r5(baseBus * nt));
 out.disLimit = Math.min(m.hard.bus, r5(s.disLimit * sb));
 }
 for (id in out) { if (Object.prototype.hasOwnProperty.call(out, id)) { out[id] = clampToParam(id, out[id]); } }
 // 控制器最高放电封顶：母线/回收类 ≤ hard.bus，相线/电刹类 ≤ hard.phase（原厂控规格不可超）
 for (id in out) {
 if (!Object.prototype.hasOwnProperty.call(out, id)) { continue; }
 if (/^busCont_|^regenLimit_|^disLimit$|^nitro$/.test(id)) { out[id] = Math.min(out[id], m.hard.bus); }
 else if (/^maxPhase_|^ebrake_|^coast_/.test(id)) { out[id] = Math.min(out[id], m.hard.phase); }
 }
 return {
 model: m, level: lv.id, label: lv.label, desc: lv.desc,
 values: out, hard: m.hard
 };
 }

 var byId = {};
 MODELS.forEach(function (m) { byId[m.id] = m; });

 global.XCModels = {
 list: MODELS,
 byId: byId,
 identify: identify,
 stockOf: stockOf,
 buildPreset: buildPreset,
 LEVELS: LEVELS,
 LEVEL_MAP: LEVEL_MAP,
 LEVEL_KEYS: ['stock', 'unlocked', 'balanced', 'aggressive']
 };
})(typeof window !== 'undefined' ? window : this);
