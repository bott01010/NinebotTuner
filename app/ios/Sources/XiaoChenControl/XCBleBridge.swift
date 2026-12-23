import Foundation
import CoreBluetooth
import WebKit
import UIKit

/// 原生 BLE 桥（iOS / CoreBluetooth）：把 ble_shim.js 的 Web Bluetooth 调用映射到 CoreBluetooth。
/// JS → 原生：window.NB.call(id, method, argsJson) → webkit.messageHandlers.xcBle
/// 原生 → JS：window.__nb.resolve / reject / notify / disconnected
final class XCBleBridge: NSObject, CBCentralManagerDelegate, CBPeripheralDelegate, WKScriptMessageHandler {
    private weak var host: UIViewController?
    weak var webView: WKWebView?
    private var central: CBCentralManager!
    private var peripherals: [String: CBPeripheral] = [:]
    private var ops: [String: Op] = [:]
    private var pendingCharCount = 0
    private var connectOp: (id: String, timer: DispatchWorkItem)?
    private var scan: ScanSession?
    private var pendingScanId: String?

    private final class Op {
        let id: String
        let kind: String // write | read | notifyOn | notifyOff
        var timer: DispatchWorkItem?
        init(id: String, kind: String) { self.id = id; self.kind = kind }
    }
    private struct ScanItem {
        let id: String
        let name: String
        let rssi: Int
        let peripheral: CBPeripheral
    }
    private final class ScanSession {
        let id: String
        var items: [String: ScanItem] = [:]
        var timer: DispatchWorkItem?
        var chooserShown = false
        init(id: String) { self.id = id }
    }

    init(host: UIViewController?) {
        self.host = host
        super.init()
        self.central = CBCentralManager(delegate: self, queue: .main, options: [CBCentralManagerOptionShowPowerAlertKey: true])
    }

    // MARK: - JS 消息入口

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard message.name == "xcBle", let body = message.body as? [String: Any] else { return }
        var id = ""
        if let s = body["id"] as? String { id = s } else if let n = body["id"] as? NSNumber { id = n.stringValue }
        let method = (body["method"] as? String) ?? ""
        var args: [String: Any] = [:]
        if let a = body["args"] as? String, let d = a.data(using: .utf8),
           let o = try? JSONSerialization.jsonObject(with: d) as? [String: Any] {
            args = o
        }
        DispatchQueue.main.async { [weak self] in self?.dispatch(id: id, method: method, args: args) }
    }

    private func str(_ v: Any?) -> String {
        if let s = v as? String { return s }
        return ""
    }

    private func dispatch(id: String, method: String, args: [String: Any]) {
        switch method {
        case "requestDevice": doRequestDevice(id)
        case "getDevices": resolve(id, "[]")
        case "connect": doConnect(id, str(args["d"]))
        case "disconnect": doDisconnect(id, str(args["d"]))
        case "getService": doGetService(id, str(args["d"]), str(args["s"]))
        case "getCharacteristic": doGetCharacteristic(id, str(args["d"]), str(args["s"]), str(args["c"]))
        case "write": doWrite(id, str(args["h"]), str(args["data"]), (args["resp"] as? Bool) ?? true)
        case "read": doRead(id, str(args["h"]))
        case "startNotifications": doNotify(id, str(args["h"]), true)
        case "stopNotifications": doNotify(id, str(args["h"]), false)
        default: reject(id, "NotSupportedError", "未知方法 \(method)")
        }
    }

    // MARK: - 扫描 / 选择设备

    private func doRequestDevice(_ id: String) {
        scan?.timer?.cancel()
        scan = nil
        switch central.state {
        case .poweredOn:
            startScan(id)
        case .unknown, .resetting:
            pendingScanId = id
        case .poweredOff:
            reject(id, "NotAllowedError", "蓝牙未开启，请在系统设置（或控制中心）打开蓝牙后重试")
        case .unauthorized:
            reject(id, "NotAllowedError", "未授权使用蓝牙，请前往 设置 → 隐私与安全性 → 蓝牙 允许本应用")
        case .unsupported:
            reject(id, "NotSupportedError", "本机不支持蓝牙 BLE")
        @unknown default:
            reject(id, "NotAllowedError", "蓝牙当前不可用，请稍后重试")
        }
    }

    private func startScan(_ id: String) {
        let s = ScanSession(id: id)
        scan = s
        central.scanForPeripherals(withServices: nil, options: [CBCentralManagerScanOptionAllowDuplicatesKey: true])
        logToPage("正在扫描附近蓝牙设备，请稍候…")
        let item = DispatchWorkItem { [weak self] in self?.finishScanAndChoose() }
        s.timer = item
        DispatchQueue.main.asyncAfter(deadline: .now() + 6.0, execute: item)
    }

    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral, advertisementData: [String: Any], rssi RSSI: NSNumber) {
        guard let s = scan, !s.chooserShown else { return }
        let rssi = RSSI.intValue
        if rssi == 127 || rssi == 0 { return }
        let advName = ((advertisementData[CBAdvertisementDataLocalNameKey] as? String) ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        let name = !advName.isEmpty ? advName : ((peripheral.name ?? "").trimmingCharacters(in: .whitespacesAndNewlines))
        if name.isEmpty { return }
        let devId = peripheral.identifier.uuidString
        peripherals[devId] = peripheral
        if let old = s.items[devId], old.rssi >= rssi { return }
        s.items[devId] = ScanItem(id: devId, name: name, rssi: rssi, peripheral: peripheral)
    }

    private func finishScanAndChoose() {
        guard let s = scan, !s.chooserShown else { return }
        s.chooserShown = true
        central.stopScan()
        let list = s.items.values.sorted { $0.rssi > $1.rssi }
        if list.isEmpty {
            scan = nil
            reject(s.id, "NotFoundError", "未发现车辆蓝牙：请确认车辆已上电、手机蓝牙已开，且车辆未被其他手机占用")
            return
        }
        let alert = UIAlertController(title: "选择要连接的蓝牙设备（\(list.count) 个）", message: "按信号强度排序，选择你的车辆", preferredStyle: .actionSheet)
        for it in list.prefix(16) {
            alert.addAction(UIAlertAction(title: "\(it.name)  ·  \(it.rssi)dBm", style: .default) { [weak self] _ in
                guard let self = self else { return }
                self.scan = nil
                self.resolve(s.id, self.json(["id": it.id, "name": it.name]))
            })
        }
        alert.addAction(UIAlertAction(title: "重新扫描", style: .default) { [weak self] _ in
            guard let self = self else { return }
            self.scan = nil
            if self.central.state == .poweredOn { self.startScan(s.id) } else { self.doRequestDevice(s.id) }
        })
        alert.addAction(UIAlertAction(title: "取消", style: .cancel) { [weak self] _ in
            guard let self = self else { return }
            self.scan = nil
            self.reject(s.id, "NotFoundError", "已取消选择设备")
        })
        if let pop = alert.popoverPresentationController {
            pop.sourceView = host?.view ?? UIView()
            let b = host?.view.bounds ?? CGRect(x: 0, y: 0, width: 320, height: 480)
            pop.sourceRect = CGRect(x: b.midX, y: b.maxY - 40, width: 1, height: 1)
            pop.permittedArrowDirections = []
        }
        if let host = host {
            host.present(alert, animated: true, completion: nil)
        } else {
            scan = nil
            reject(s.id, "Error", "无法显示设备选择列表")
        }
    }

    // MARK: - 连接

    private func peripheral(_ devId: String) -> CBPeripheral? {
        if let p = peripherals[devId] { return p }
        let up = devId.uppercased()
        if let hit = peripherals.first(where: { $0.key.uppercased() == up }) { return hit.value }
        if let u = UUID(uuidString: devId), let p = central.retrievePeripherals(withIdentifiers: [u]).first {
            peripherals[devId] = p
            return p
        }
        return nil
    }

    private func doConnect(_ id: String, _ devId: String) {
        guard central.state == .poweredOn else {
            reject(id, "NotAllowedError", "蓝牙未开启或不可用，请打开蓝牙后重试")
            return
        }
        guard let p = peripheral(devId) else {
            reject(id, "NotFoundError", "未找到该设备，请重新扫描并选择车辆")
            return
        }
        if let old = connectOp {
            connectOp = nil
            old.timer.cancel()
            reject(old.id, "AbortError", "连接请求已被新的连接取消")
        }
        p.delegate = self
        pendingCharCount = 0
        let timer = DispatchWorkItem { [weak self] in
            guard let self = self, let op = self.connectOp, op.id == id else { return }
            self.connectOp = nil
            self.central.cancelPeripheralConnection(p)
            self.reject(id, "NetworkError", "连接超时：请靠近车辆并确认车辆已上电")
        }
        connectOp = (id, timer)
        DispatchQueue.main.asyncAfter(deadline: .now() + 14.0, execute: timer)
        central.connect(p, options: nil)
    }

    private func doDisconnect(_ id: String, _ devId: String) {
        if let p = peripheral(devId) {
            central.cancelPeripheralConnection(p)
        }
        resolve(id, "{}")
    }

    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        switch central.state {
        case .poweredOn:
            if let id = pendingScanId {
                pendingScanId = nil
                startScan(id)
            }
        case .poweredOff:
            if let s = scan { scan = nil; s.timer?.cancel(); reject(s.id, "NotAllowedError", "蓝牙已关闭，请打开蓝牙后重试") }
            if let id = pendingScanId { pendingScanId = nil; reject(id, "NotAllowedError", "蓝牙未开启，请打开蓝牙后重试") }
        case .unauthorized:
            if let s = scan { scan = nil; s.timer?.cancel(); reject(s.id, "NotAllowedError", "未授权使用蓝牙，请前往 设置 → 隐私与安全性 → 蓝牙 允许本应用") }
            if let id = pendingScanId { pendingScanId = nil; reject(id, "NotAllowedError", "未授权使用蓝牙，请前往 设置 → 隐私与安全性 → 蓝牙 允许本应用") }
        case .unsupported:
            if let s = scan { scan = nil; s.timer?.cancel(); reject(s.id, "NotSupportedError", "本机不支持蓝牙 BLE") }
            if let id = pendingScanId { pendingScanId = nil; reject(id, "NotSupportedError", "本机不支持蓝牙 BLE") }
        default:
            break
        }
    }

    func centralManager(_ central: CBCentralManager, didConnect peripheral: CBPeripheral) {
        logToPage("已连接，正在发现 GATT 服务…")
        peripheral.discoverServices(nil)
    }

    func centralManager(_ central: CBCentralManager, didFailToConnect peripheral: CBPeripheral, error: Error?) {
        guard let op = connectOp else { return }
        connectOp = nil
        op.timer.cancel()
        reject(op.id, "NetworkError", "连接失败：\(error?.localizedDescription ?? "未知错误")，请靠近车辆重试")
    }

    func centralManager(_ central: CBCentralManager, didDisconnectPeripheral peripheral: CBPeripheral, error: Error?) {
        let devId = peripheral.identifier.uuidString
        if let op = connectOp {
            connectOp = nil
            op.timer.cancel()
            reject(op.id, "NetworkError", "连接已断开：\(error?.localizedDescription ?? "请靠近车辆重试")")
        }
        failOps(devId)
        js("window.__nb&&window.__nb.disconnected(\(quote(devId)))")
    }

    // MARK: - 服务 / 特征

    func peripheral(_ peripheral: CBPeripheral, didDiscoverServices error: Error?) {
        guard let op = connectOp else { return }
        if let error = error {
            finishConnect(op, "发现 GATT 服务失败：\(error.localizedDescription)")
            return
        }
        let svcs = peripheral.services ?? []
        if svcs.isEmpty {
            finishConnect(op, "该设备没有任何 GATT 服务")
            return
        }
        pendingCharCount = svcs.count
        for s in svcs {
            peripheral.discoverCharacteristics(nil, for: s)
        }
    }

    func peripheral(_ peripheral: CBPeripheral, didDiscoverCharacteristicsFor service: CBService, error: Error?) {
        pendingCharCount -= 1
        if pendingCharCount <= 0, let op = connectOp {
            connectOp = nil
            op.timer.cancel()
            resolve(op.id, "{}")
        }
    }

    private func finishConnect(_ op: (id: String, timer: DispatchWorkItem), _ msg: String) {
        connectOp = nil
        op.timer.cancel()
        reject(op.id, "NetworkError", msg)
    }

    private func findChar(_ p: CBPeripheral, _ svcUuid: String, _ charUuid: String) -> CBCharacteristic? {
        let su = CBUUID(string: svcUuid)
        let cu = CBUUID(string: charUuid)
        guard let s = p.services?.first(where: { $0.uuid == su }) else { return nil }
        return s.characteristics?.first(where: { $0.uuid == cu })
    }

    private func handleKey(_ p: CBPeripheral, _ ch: CBCharacteristic) -> String {
        let su = ch.service?.uuid.uuidString ?? ""
        return "\(p.identifier.uuidString)|\(su)|\(ch.uuid.uuidString)".uppercased()
    }

    private func resolveChar(_ handle: String) -> (CBPeripheral, CBCharacteristic)? {
        let parts = handle.uppercased().components(separatedBy: "|")
        guard parts.count == 3 else { return nil }
        guard let p = peripheral(parts[0]) else { return nil }
        guard let ch = findChar(p, parts[1], parts[2]) else { return nil }
        return (p, ch)
    }

    private func doGetService(_ id: String, _ devId: String, _ svcUuid: String) {
        guard let p = peripheral(devId) else { reject(id, "NetworkError", "设备未连接"); return }
        let target = CBUUID(string: svcUuid)
        if p.services?.first(where: { $0.uuid == target }) != nil {
            resolve(id, "{}")
        } else {
            reject(id, "NotFoundError", "设备上没有找到服务 \(svcUuid)（可能不是九号车辆或尚未完成服务发现）")
        }
    }

    private func doGetCharacteristic(_ id: String, _ devId: String, _ svcUuid: String, _ charUuid: String) {
        guard let p = peripheral(devId) else { reject(id, "NetworkError", "设备未连接"); return }
        guard let ch = findChar(p, svcUuid, charUuid) else {
            reject(id, "NotFoundError", "未找到特征 \(charUuid)")
            return
        }
        let pr = ch.properties
        var props: [String: Bool] = [:]
        props["writeWithoutResponse"] = pr.contains(.writeWithoutResponse)
        props["write"] = pr.contains(.write)
        props["read"] = pr.contains(.read)
        props["notify"] = pr.contains(.notify) || pr.contains(.indicate)
        resolve(id, json(["properties": props]))
    }

    // MARK: - 写 / 读 / 通知

    private func doWrite(_ id: String, _ handle: String, _ b64: String, _ resp: Bool) {
        guard let (p, ch) = resolveChar(handle) else {
            reject(id, "NotFoundError", "特征不存在或设备未连接")
            return
        }
        guard let data = Data(base64Encoded: b64) else {
            reject(id, "Error", "数据解码失败")
            return
        }
        let key = handle.uppercased()
        if !resp {
            // 无应答写：交给系统队列即返回（下一帧由 JS 等待车辆通知后再发）
            if p.canSendWriteWithoutResponse {
                p.writeValue(data, for: ch, type: .withoutResponse)
                resolve(id, "{}")
            } else {
                // 发送队列暂时满了：退回带应答写，借回调节流
                let op = Op(id: id, kind: "write")
                ops[key] = op
                scheduleTimeout(op, key, 3.0, "蓝牙写入超时（车端未应答）")
                p.writeValue(data, for: ch, type: .withResponse)
            }
            return
        }
        let op = Op(id: id, kind: "write")
        ops[key] = op
        scheduleTimeout(op, key, 3.0, "蓝牙写入超时（车端未应答）")
        p.writeValue(data, for: ch, type: .withResponse)
    }

    private func doRead(_ id: String, _ handle: String) {
        guard let (p, ch) = resolveChar(handle) else {
            reject(id, "NotFoundError", "特征不存在或设备未连接")
            return
        }
        let key = handle.uppercased()
        let op = Op(id: id, kind: "read")
        ops[key] = op
        scheduleTimeout(op, key, 3.0, "蓝牙读取超时")
        p.readValue(for: ch)
    }

    private func doNotify(_ id: String, _ handle: String, _ enable: Bool) {
        guard let (p, ch) = resolveChar(handle) else {
            reject(id, "NotFoundError", "特征不存在或设备未连接")
            return
        }
        let key = handle.uppercased()
        let op = Op(id: id, kind: enable ? "notifyOn" : "notifyOff")
        ops[key] = op
        scheduleTimeout(op, key, 3.0, enable ? "开启通知超时" : "关闭通知超时")
        p.setNotifyValue(enable, for: ch)
    }

    private func scheduleTimeout(_ op: Op, _ key: String, _ seconds: Double, _ msg: String) {
        let item = DispatchWorkItem { [weak self] in
            guard let self = self, let o = self.ops.removeValue(forKey: key), o === op else { return }
            self.reject(o.id, "GattError", msg)
        }
        op.timer = item
        DispatchQueue.main.asyncAfter(deadline: .now() + seconds, execute: item)
    }

    private func failOps(_ devPrefix: String) {
        let prefix = devPrefix.uppercased() + "|"
        let keys = ops.keys.filter { $0.hasPrefix(prefix) }
        for k in keys {
            guard let op = ops.removeValue(forKey: k) else { continue }
            op.timer?.cancel()
            reject(op.id, "NetworkError", "蓝牙连接已断开")
        }
    }

    // MARK: - CBPeripheralDelegate

    func peripheral(_ peripheral: CBPeripheral, didWriteValueFor characteristic: CBCharacteristic, error: Error?) {
        let key = handleKey(peripheral, characteristic)
        guard let op = ops.removeValue(forKey: key), op.kind == "write" else { return }
        op.timer?.cancel()
        if let error = error {
            reject(op.id, "GattError", "写入失败：\(error.localizedDescription)")
        } else {
            resolve(op.id, "{}")
        }
    }

    func peripheral(_ peripheral: CBPeripheral, didUpdateValueFor characteristic: CBCharacteristic, error: Error?) {
        let key = handleKey(peripheral, characteristic)
        if let error = error {
            if let op = ops[key], op.kind == "read" {
                ops.removeValue(forKey: key)
                op.timer?.cancel()
                reject(op.id, "GattError", "读取失败：\(error.localizedDescription)")
            }
            return
        }
        guard let v = characteristic.value else { return }
        let b64 = v.base64EncodedString()
        if let op = ops[key], op.kind == "read" {
            ops.removeValue(forKey: key)
            op.timer?.cancel()
            resolve(op.id, json(["data": b64]))
        }
        js("window.__nb&&window.__nb.notify(\(quote(key)),\(quote(b64)))")
    }

    func peripheral(_ peripheral: CBPeripheral, didUpdateNotificationStateFor characteristic: CBCharacteristic, error: Error?) {
        let key = handleKey(peripheral, characteristic)
        guard let op = ops.removeValue(forKey: key), op.kind == "notifyOn" || op.kind == "notifyOff" else { return }
        op.timer?.cancel()
        if let error = error {
            reject(op.id, "GattError", "通知配置失败：\(error.localizedDescription)")
            return
        }
        let want = (op.kind == "notifyOn")
        if characteristic.isNotifying == want {
            resolve(op.id, "{}")
        } else {
            reject(op.id, "GattError", "通知状态异常（期望 \(want ? "开启" : "关闭")）")
        }
    }

    // MARK: - 回调 JS

    private func js(_ script: String) {
        DispatchQueue.main.async { [weak self] in
            self?.webView?.evaluateJavaScript(script, completionHandler: nil)
        }
    }
    private func logToPage(_ msg: String) {
        js("window.__xcLog&&window.__xcLog(\(quote(msg)))")
    }
    private func resolve(_ id: String, _ jsonStr: String) {
        js("window.__nb&&window.__nb.resolve(\(quote(id)),\(quote(jsonStr)))")
    }
    private func reject(_ id: String, _ code: String, _ msg: String) {
        js("window.__nb&&window.__nb.reject(\(quote(id)),\(quote(code)),\(quote(msg)))")
    }

    private func json(_ obj: [String: Any]) -> String {
        if let d = try? JSONSerialization.data(withJSONObject: obj), let s = String(data: d, encoding: .utf8) {
            return s
        }
        return "{}"
    }

    /// 把任意字符串转成合法的 JS 字符串字面量（含引号）
    private func quote(_ s: String) -> String {
        if let d = try? JSONSerialization.data(withJSONObject: [s]), let arr = String(data: d, encoding: .utf8), arr.count >= 2 {
            return String(arr.dropFirst().dropLast())
        }
        return "\"\""
    }
}
