package com.xiaolinmao.control;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothGatt;
import android.bluetooth.BluetoothGattCallback;
import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattDescriptor;
import android.bluetooth.BluetoothGattService;
import android.bluetooth.BluetoothManager;
import android.bluetooth.BluetoothStatusCodes;
import android.bluetooth.le.BluetoothLeScanner;
import android.bluetooth.le.ScanCallback;
import android.bluetooth.le.ScanRecord;
import android.bluetooth.le.ScanResult;
import android.bluetooth.le.ScanSettings;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Base64;
import android.util.Log;
import android.webkit.JavascriptInterface;
import android.webkit.WebView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * 原生 BLE 桥：把 Web Bluetooth 接口（ble_shim.js）映射到 Android BluetoothGatt。
 * JS → 原生：window.NB.call(id, method, argsJson)
 * 原生 → JS：window.__nb.resolve / reject / notify / disconnected
 */
public class BleBridge {
    private static final String TAG = "XC.Ble";
    private static final String CCCD_UUID = "00002902-0000-1000-8000-00805f9b34fb";

    private final Activity act;
    private final WebView web;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final BluetoothAdapter adapter;
    private final Map<String, BluetoothGatt> gatts = new HashMap<>();
    private final Map<String, ScanResult> found = new LinkedHashMap<>();
    private final Map<String, Op> ops = new HashMap<>();

    private BluetoothLeScanner scanner;
    private ScanCallback scanCb;
    private String scanReqId;
    private Runnable scanTimeout;

    private String afterPermReqId;
    private String pendingScanId;
    private boolean afterPermGranted;

    private static class Op {
        final String id;
        final String handle;
        final String kind; // write | read | desc
        Runnable timeout;

        Op(String id, String handle, String kind) {
            this.id = id; this.handle = handle; this.kind = kind;
        }
    }

    public BleBridge(Activity act, WebView web) {
        this.act = act;
        this.web = web;
        BluetoothManager bm = (BluetoothManager) act.getSystemService(Context.BLUETOOTH_SERVICE);
        this.adapter = bm != null ? bm.getAdapter() : null;
    }

    // ------------------------------------------------------------
    // JS 入口
    // ------------------------------------------------------------
    @JavascriptInterface
    public void call(final String id, final String method, final String argsJson) {
        JSONObject a;
        try {
            a = new JSONObject(argsJson == null || argsJson.isEmpty() ? "{}" : argsJson);
        } catch (Exception e) {
            a = new JSONObject();
        }
        final JSONObject args = a;
        main.post(new Runnable() {
            @Override public void run() {
                try {
                    dispatch(id, method, args);
                } catch (Throwable t) {
                    Log.w(TAG, "dispatch " + method + " failed", t);
                    reject(id, "Error", String.valueOf(t.getMessage()));
                }
            }
        });
    }

    private void dispatch(String id, String method, JSONObject args) {
        Log.d(TAG, "call " + method + " id=" + id);
        if ("requestDevice".equals(method)) { doRequestDevice(id); }
        else if ("getDevices".equals(method)) { resolve(id, "[]"); }
        else if ("connect".equals(method)) { doConnect(id, args.optString("d")); }
        else if ("disconnect".equals(method)) { doDisconnect(id, args.optString("d")); }
        else if ("getService".equals(method)) { doGetService(id, args.optString("d"), args.optString("s")); }
        else if ("getCharacteristic".equals(method)) { doGetCharacteristic(id, args.optString("d"), args.optString("s"), args.optString("c")); }
        else if ("write".equals(method)) { doWrite(id, args.optString("h"), args.optString("data"), args.optBoolean("resp", true)); }
        else if ("read".equals(method)) { doRead(id, args.optString("h")); }
        else if ("startNotifications".equals(method)) { doNotify(id, args.optString("h"), true); }
        else if ("stopNotifications".equals(method)) { doNotify(id, args.optString("h"), false); }
        else { reject(id, "NotSupportedError", "未知方法 " + method); }
    }

    // ------------------------------------------------------------
    // 权限 / 蓝牙开关
    // ------------------------------------------------------------
    private String[] neededPerms() {
        if (Build.VERSION.SDK_INT >= 31) {
            return new String[]{ Manifest.permission.BLUETOOTH_SCAN, Manifest.permission.BLUETOOTH_CONNECT };
        }
        return new String[]{ Manifest.permission.ACCESS_FINE_LOCATION };
    }
    private boolean hasPerms() {
        for (String p : neededPerms()) {
            if (act.checkSelfPermission(p) != PackageManager.PERMISSION_GRANTED) { return false; }
        }
        return true;
    }

    public void onPermissionsResult(boolean granted) {
        if (afterPermReqId == null) { return; }
        String id = afterPermReqId;
        afterPermReqId = null;
        afterPermGranted = granted;
        if (!granted) {
            permRetry = null;
            reject(id, "NotAllowedError", "未授予蓝牙权限，无法扫描/连接车辆");
        } else if (permRetry != null) {
            Runnable r = permRetry;
            permRetry = null;
            r.run();
        } else if (pendingScanId != null) {
            // 等 onActivityResult（蓝牙开启）再继续
        } else {
            startScan(id);
        }
    }

    public void onActivityResult(int requestCode, int resultCode) {
        if (pendingScanId == null) { return; }
        String id = pendingScanId;
        pendingScanId = null;
        if (resultCode == Activity.RESULT_OK) {
            if (hasPerms()) { startScan(id); }
            else { afterPermReqId = id; act.requestPermissions(neededPerms(), MainActivity.REQ_PERM); }
        } else {
            reject(id, "NotAllowedError", "蓝牙未开启，请打开蓝牙后重试");
        }
    }

    // ------------------------------------------------------------
    // 扫描
    // ------------------------------------------------------------
    private void doRequestDevice(final String id) {
        if (adapter == null) { reject(id, "NotSupportedError", "本机不支持蓝牙 BLE"); return; }
        if (!adapter.isEnabled()) {
            pendingScanId = id;
            try {
                act.startActivityForResult(new Intent(BluetoothAdapter.ACTION_REQUEST_ENABLE), MainActivity.REQ_ENABLE);
            } catch (Exception e) {
                pendingScanId = null;
                reject(id, "NotAllowedError", "请先在系统设置中打开蓝牙");
            }
            return;
        }
        if (!hasPerms()) {
            afterPermReqId = id;
            permRetry = null;
            act.requestPermissions(neededPerms(), MainActivity.REQ_PERM);
            return;
        }
        startScan(id);
    }

    private void startScan(final String id) {
        found.clear();
        scanReqId = id;
        try {
            scanner = adapter.getBluetoothLeScanner();
        } catch (Exception e) {
            scanner = null;
        }
        if (scanner == null) { scanReqId = null; reject(id, "NotFoundError", "蓝牙扫描不可用，请确认蓝牙已开启"); return; }
        scanCb = new ScanCallback() {
            @Override public void onScanResult(int callbackType, ScanResult result) {
                try {
                    BluetoothDevice dev = result.getDevice();
                    String addr = dev.getAddress();
                    String name = null;
                    ScanRecord rec = result.getScanRecord();
                    if (rec != null) { name = rec.getDeviceName(); }
                    if (name == null || name.trim().isEmpty()) {
                        try { name = dev.getName(); } catch (Exception e) { }
                    }
                    if (name == null || name.trim().isEmpty()) { return; } // 只列出有名字的设备
                    ScanResult old = found.get(addr);
                    if (old == null || result.getRssi() > old.getRssi()) { found.put(addr, result); }
                } catch (Throwable t) {
                    Log.w(TAG, "onScanResult", t);
                }
            }
            @Override public void onScanFailed(final int errorCode) {
                Log.w(TAG, "onScanFailed " + errorCode);
                final String rid = scanReqId;
                stopScanInternal();
                if (rid != null) { reject(rid, "NetworkError", "蓝牙扫描失败（错误码 " + errorCode + "），请关闭再打开蓝牙后重试"); }
            }
        };
        ScanSettings settings = new ScanSettings.Builder()
                .setScanMode(ScanSettings.SCAN_MODE_LOW_LATENCY)
                .build();
        try {
            scanner.startScan(null, settings, scanCb);
        } catch (SecurityException se) {
            scanCb = null; scanReqId = null;
            reject(id, "NotAllowedError", "缺少蓝牙扫描权限（请在系统设置中允许「附近的设备」权限）");
            return;
        } catch (Throwable t) {
            scanCb = null; scanReqId = null;
            reject(id, "NetworkError", "启动扫描失败：" + t.getMessage());
            return;
        }
        js("window.__xcLog && window.__xcLog(" + JSONObject.quote("正在扫描附近蓝牙设备，请稍候…") + ")");
        scanTimeout = new Runnable() {
            @Override public void run() { chooseDevice(); }
        };
        main.postDelayed(scanTimeout, 9000);
    }

    private void stopScanInternal() {
        if (scanTimeout != null) { main.removeCallbacks(scanTimeout); scanTimeout = null; }
        if (scanCb != null && scanner != null) {
            try { scanner.stopScan(scanCb); } catch (Throwable ignored) { }
        }
        scanCb = null;
    }

    private void chooseDevice() {
        stopScanInternal();
        final String rid = scanReqId;
        scanReqId = null;
        if (rid == null) { return; }
        final List<ScanResult> list = new ArrayList<>(found.values());
        if (list.isEmpty()) {
            reject(rid, "NotFoundError", "未发现车辆蓝牙：请确认车辆已上电、手机蓝牙已开，且车辆未被其他手机占用");
            return;
        }
        Collections.sort(list, new Comparator<ScanResult>() {
            @Override public int compare(ScanResult a, ScanResult b) {
                return Integer.compare(b.getRssi(), a.getRssi());
            }
        });
        int n = Math.min(list.size(), 24);
        final String[] labels = new String[n];
        for (int i = 0; i < n; i++) {
            ScanResult r = list.get(i);
            String name = r.getScanRecord() != null ? r.getScanRecord().getDeviceName() : null;
            if (name == null || name.isEmpty()) { try { name = r.getDevice().getName(); } catch (Exception e) { } }
            labels[i] = (name == null ? "(未命名)" : name) + "  ·  " + r.getDevice().getAddress() + "  ·  " + r.getRssi() + "dBm";
        }
        try {
            new AlertDialog.Builder(act)
                    .setTitle("选择要连接的蓝牙设备（" + found.size() + " 个）")
                    .setItems(labels, new android.content.DialogInterface.OnClickListener() {
                        @Override public void onClick(android.content.DialogInterface d, int which) {
                            ScanResult r = list.get(which);
                            String name = r.getScanRecord() != null ? r.getScanRecord().getDeviceName() : null;
                            if (name == null || name.isEmpty()) { try { name = r.getDevice().getName(); } catch (Exception e) { } }
                            if (name == null) { name = ""; }
                            try {
                                JSONObject o = new JSONObject();
                                o.put("id", r.getDevice().getAddress());
                                o.put("name", name);
                                resolve(rid, o.toString());
                            } catch (Exception e) { reject(rid, "Error", String.valueOf(e.getMessage())); }
                        }
                    })
                    .setNegativeButton("取消", new android.content.DialogInterface.OnClickListener() {
                        @Override public void onClick(android.content.DialogInterface d, int which) {
                            reject(rid, "NotFoundError", "已取消选择设备");
                        }
                    })
                    .setOnCancelListener(new android.content.DialogInterface.OnCancelListener() {
                        @Override public void onCancel(android.content.DialogInterface d) {
                            reject(rid, "NotFoundError", "已取消选择设备");
                        }
                    })
                    .show();
        } catch (Throwable t) {
            reject(rid, "Error", "无法显示设备列表：" + t.getMessage());
        }
    }

    // ------------------------------------------------------------
    // 连接 / GATT
    // ------------------------------------------------------------
    private void doConnect(final String id, String mac) {
        if (adapter == null) { reject(id, "NotSupportedError", "本机不支持蓝牙 BLE"); return; }
        if (mac == null || mac.isEmpty()) { reject(id, "NotFoundError", "设备地址为空"); return; }
        if (!hasPerms()) {
            afterPermReqId = id;
            pendingScanId = null;
            afterPermGranted = false;
            // 连接同样需要权限；授权后直接重试连接
            final String m = mac;
            act.requestPermissions(neededPerms(), MainActivity.REQ_PERM);
            permRetry = new Runnable() { @Override public void run() { doConnect(id, m); } };
            return;
        }
        final BluetoothDevice dev;
        try { dev = adapter.getRemoteDevice(mac); } catch (Exception e) { reject(id, "NotFoundError", "无效的设备地址"); return; }
        BluetoothGatt old = gatts.remove(mac);
        if (old != null) { try { old.disconnect(); old.close(); } catch (Throwable ignored) { } }
        final GattCb cb = new GattCb(mac, id);
        BluetoothGatt g;
        try {
            g = dev.connectGatt(act, false, cb, BluetoothDevice.TRANSPORT_LE);
        } catch (Throwable t) {
            reject(id, "NetworkError", "发起连接失败：" + t.getMessage());
            return;
        }
        if (g == null) { reject(id, "NetworkError", "发起连接失败"); return; }
        gatts.put(mac, g);
        cb.gatt = g;
        cb.failTimer = new Runnable() {
            @Override public void run() {
                if (cb.resolved) { return; }
                cb.resolved = true;
                try { g.disconnect(); g.close(); } catch (Throwable ignored) { }
                gatts.remove(mac);
                reject(cb.connectId, "NetworkError", "连接超时：请靠近车辆并确认车辆已上电");
            }
        };
        main.postDelayed(cb.failTimer, 14000);
    }

    private Runnable permRetry;

    private void doDisconnect(String id, String mac) {
        BluetoothGatt g = mac != null ? gatts.remove(mac) : null;
        if (g != null) {
            try { g.disconnect(); } catch (Throwable ignored) { }
            try { g.close(); } catch (Throwable ignored) { }
        }
        failOps(mac);
        resolve(id, "{}");
    }

    private void doGetService(String id, String mac, String svcUuid) {
        BluetoothGatt g = gatts.get(mac);
        if (g == null) { reject(id, "NetworkError", "设备未连接"); return; }
        BluetoothGattService svc = g.getService(UUID.fromString(svcUuid));
        if (svc == null) { reject(id, "NotFoundError", "设备上没有找到服务 " + svcUuid + "（可能不是九号车辆或尚未完成服务发现）"); return; }
        resolve(id, "{}");
    }

    private void doGetCharacteristic(String id, String mac, String svcUuid, String charUuid) {
        BluetoothGatt g = gatts.get(mac);
        if (g == null) { reject(id, "NetworkError", "设备未连接"); return; }
        BluetoothGattCharacteristic ch = findChar(g, svcUuid, charUuid);
        if (ch == null) { reject(id, "NotFoundError", "未找到特征 " + charUuid); return; }
        int p = ch.getProperties();
        try {
            JSONObject props = new JSONObject();
            props.put("writeWithoutResponse", (p & BluetoothGattCharacteristic.PROPERTY_WRITE_NO_RESPONSE) != 0);
            props.put("write", (p & BluetoothGattCharacteristic.PROPERTY_WRITE) != 0);
            props.put("read", (p & BluetoothGattCharacteristic.PROPERTY_READ) != 0);
            props.put("notify", (p & BluetoothGattCharacteristic.PROPERTY_NOTIFY) != 0 || (p & BluetoothGattCharacteristic.PROPERTY_INDICATE) != 0);
            JSONObject o = new JSONObject();
            o.put("properties", props);
            resolve(id, o.toString());
        } catch (Exception e) { reject(id, "Error", String.valueOf(e.getMessage())); }
    }

    private static BluetoothGattCharacteristic findChar(BluetoothGatt g, String svcUuid, String charUuid) {
        BluetoothGattService svc = g.getService(UUID.fromString(svcUuid));
        if (svc == null) { return null; }
        return svc.getCharacteristic(UUID.fromString(charUuid));
    }

    private static String handleOf(String mac, BluetoothGattCharacteristic ch) {
        // 与 JS 侧（ble_shim.js）保持一致：统一大写
        return (mac + "|" + ch.getService().getUuid().toString() + "|" + ch.getUuid().toString()).toUpperCase(java.util.Locale.ROOT);
    }

    private void failOps(String macPrefix) {
        if (macPrefix == null) { return; }
        List<String> keys = new ArrayList<>();
        for (String k : ops.keySet()) { if (k.startsWith(macPrefix + "|")) { keys.add(k); } }
        for (String k : keys) {
            Op o = ops.remove(k);
            if (o != null) {
                if (o.timeout != null) { main.removeCallbacks(o.timeout); }
                reject(o.id, "NetworkError", "蓝牙连接已断开");
            }
        }
    }

    // ------------------------------------------------------------
    // 写 / 读 / 通知
    // ------------------------------------------------------------
    private void doWrite(final String id, final String handleRaw, String b64, final boolean resp) {
        final String handle = handleRaw == null ? "" : handleRaw.toUpperCase(java.util.Locale.ROOT);
        String[] p = handle.split("\\|", 3);
        if (p.length < 3) { reject(id, "NotFoundError", "无效的句柄"); return; }
        final BluetoothGatt g = gatts.get(p[0]);
        if (g == null) { reject(id, "NetworkError", "设备未连接"); return; }
        final BluetoothGattCharacteristic ch = findChar(g, p[1], p[2]);
        if (ch == null) { reject(id, "NotFoundError", "特征不存在"); return; }
        final byte[] data;
        try { data = Base64.decode(b64, Base64.DEFAULT); } catch (Exception e) { reject(id, "Error", "数据解码失败"); return; }
        if (!resp) {
            // 无应答写：入队成功即返回（下一帧由 JS 侧等待车辆通知后再发，天然限速）
            boolean ok = writeOnce(g, ch, data, false);
            if (ok) { resolve(id, "{}"); }
            else { reject(id, "GattError", "写入被蓝牙栈拒绝（忙）"); }
            return;
        }
        final Op op = new Op(id, handle, "write");
        ops.put(handle, op);
        writeWithRetry(g, ch, data, true, op, 0);
    }

    private boolean writeOnce(BluetoothGatt g, BluetoothGattCharacteristic ch, byte[] data, boolean resp) {
        int wt = resp ? BluetoothGattCharacteristic.WRITE_TYPE_DEFAULT : BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE;
        if (Build.VERSION.SDK_INT >= 33) {
            int rc = g.writeCharacteristic(ch, data, wt);
            return rc == BluetoothStatusCodes.SUCCESS;
        }
        ch.setWriteType(wt);
        ch.setValue(data);
        return g.writeCharacteristic(ch);
    }

    private void writeWithRetry(final BluetoothGatt g, final BluetoothGattCharacteristic ch, final byte[] data,
                                final boolean resp, final Op op, final int tries) {
        if (!ops.containsKey(op.handle)) { return; }
        boolean ok = false;
        try { ok = writeOnce(g, ch, data, resp); } catch (Throwable t) { Log.w(TAG, "writeOnce", t); }
        if (ok) {
            op.timeout = new Runnable() {
                @Override public void run() {
                    Op o = ops.remove(op.handle);
                    if (o != null) { reject(o.id, "GattError", "蓝牙写入超时（车端未应答）"); }
                }
            };
            main.postDelayed(op.timeout, 2500);
        } else if (tries < 10) {
            main.postDelayed(new Runnable() {
                @Override public void run() { writeWithRetry(g, ch, data, resp, op, tries + 1); }
            }, 60);
        } else {
            ops.remove(op.handle);
            reject(op.id, "GattError", "蓝牙栈忙，写入失败");
        }
    }

    private void doRead(final String id, final String handleRaw) {
        final String handle = handleRaw == null ? "" : handleRaw.toUpperCase(java.util.Locale.ROOT);
        final String[] p = handle.split("\\|", 3);
        if (p.length < 3) { reject(id, "NotFoundError", "无效的句柄"); return; }
        final BluetoothGatt g = gatts.get(p[0]);
        if (g == null) { reject(id, "NetworkError", "设备未连接"); return; }
        final BluetoothGattCharacteristic ch = findChar(g, p[1], p[2]);
        if (ch == null) { reject(id, "NotFoundError", "特征不存在"); return; }
        final Op op = new Op(id, handle, "read");
        ops.put(handle, op);
        op.timeout = new Runnable() {
            @Override public void run() {
                Op o = ops.remove(handle);
                if (o != null) { reject(o.id, "GattError", "蓝牙读取超时"); }
            }
        };
        main.postDelayed(op.timeout, 2500);
        boolean ok = false;
        try { ok = g.readCharacteristic(ch); } catch (Throwable t) { Log.w(TAG, "read", t); }
        if (!ok) {
            ops.remove(handle); main.removeCallbacks(op.timeout);
            reject(id, "GattError", "发起读取失败");
        }
    }

    private void doNotify(final String id, final String handleRaw, boolean enable) {
        final String handle = handleRaw == null ? "" : handleRaw.toUpperCase(java.util.Locale.ROOT);
        String[] p = handle.split("\\|", 3);
        if (p.length < 3) { reject(id, "NotFoundError", "无效的句柄"); return; }
        final BluetoothGatt g = gatts.get(p[0]);
        if (g == null) { reject(id, "NetworkError", "设备未连接"); return; }
        final BluetoothGattCharacteristic ch = findChar(g, p[1], p[2]);
        if (ch == null) { reject(id, "NotFoundError", "特征不存在"); return; }
        BluetoothGattDescriptor desc = ch.getDescriptor(UUID.fromString(CCCD_UUID));
        if (desc == null) { reject(id, "NotFoundError", "该特征没有通知描述符（CCCD）"); return; }
        try {
            g.setCharacteristicNotification(ch, enable);
            final String key = handle + "#d";
            final Op op = new Op(id, key, "desc");
            ops.put(key, op);
            op.timeout = new Runnable() {
                @Override public void run() {
                    Op o = ops.remove(key);
                    if (o != null) { reject(o.id, "GattError", (enable ? "开启通知" : "关闭通知") + "超时"); }
                }
            };
            main.postDelayed(op.timeout, 2500);
            byte[] val = enable ? BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE : BluetoothGattDescriptor.DISABLE_NOTIFICATION_VALUE;
            boolean ok;
            if (Build.VERSION.SDK_INT >= 33) {
                ok = g.writeDescriptor(desc, val) == BluetoothStatusCodes.SUCCESS;
            } else {
                desc.setValue(val);
                ok = g.writeDescriptor(desc);
            }
            if (!ok) {
                ops.remove(key); main.removeCallbacks(op.timeout);
                reject(id, "GattError", "写入通知配置失败（蓝牙栈忙）");
            }
        } catch (Throwable t) {
            ops.remove(handle + "#d");
            reject(id, "GattError", "开启通知失败：" + t.getMessage());
        }
    }

    // ------------------------------------------------------------
    // GATT 回调
    // ------------------------------------------------------------
    private class GattCb extends BluetoothGattCallback {
        final String mac;
        final String connectId;
        BluetoothGatt gatt;
        boolean resolved = false;
        boolean discoverStarted = false;
        boolean mtuRequested = false;
        Runnable failTimer;
        Runnable discoverDelay;

        GattCb(String mac, String connectId) { this.mac = mac; this.connectId = connectId; }

        private void maybeDiscover() {
            if (discoverStarted || resolved || gatt == null) { return; }
            discoverStarted = true;
            try {
                if (!gatt.discoverServices() && !resolved) {
                    resolved = true;
                    if (failTimer != null) { main.removeCallbacks(failTimer); }
                    reject(connectId, "NetworkError", "发现 GATT 服务失败");
                }
            } catch (Throwable t) {
                resolved = true;
                reject(connectId, "NetworkError", "发现 GATT 服务失败：" + t.getMessage());
            }
        }

        @Override public void onConnectionStateChange(BluetoothGatt g, int status, int newState) {
            Log.d(TAG, "conn state mac=" + mac + " status=" + status + " new=" + newState);
            if (newState == BluetoothGatt.STATE_CONNECTED) {
                gatt = g;
                try {
                    mtuRequested = g.requestMtu(247);
                } catch (Throwable t) { mtuRequested = false; }
                discoverDelay = new Runnable() { @Override public void run() { maybeDiscover(); } };
                main.postDelayed(discoverDelay, mtuRequested ? 400 : 0);
            } else if (newState == BluetoothGatt.STATE_DISCONNECTED || newState == BluetoothGatt.STATE_DISCONNECTING) {
                if (resolved) {
                    // 已建立的连接断开
                    if (gatts.get(mac) == g) { gatts.remove(mac); }
                    try { g.close(); } catch (Throwable ignored) { }
                    failOps(mac);
                    js("window.__nb&&window.__nb.disconnected(" + JSONObject.quote(mac) + ")");
                } else {
                    resolved = true;
                    if (failTimer != null) { main.removeCallbacks(failTimer); }
                    if (discoverDelay != null) { main.removeCallbacks(discoverDelay); }
                    if (gatts.get(mac) == g) { gatts.remove(mac); }
                    try { g.close(); } catch (Throwable ignored) { }
                    reject(connectId, "NetworkError", "连接失败（status=" + status + "）：请靠近车辆重试");
                }
            }
        }

        @Override public void onMtuChanged(BluetoothGatt g, int mtu, int status) {
            Log.d(TAG, "mtu=" + mtu + " status=" + status);
            if (discoverDelay != null) { main.removeCallbacks(discoverDelay); discoverDelay = null; }
            maybeDiscover();
        }

        @Override public void onServicesDiscovered(BluetoothGatt g, int status) {
            Log.d(TAG, "services discovered status=" + status);
            if (discoverDelay != null) { main.removeCallbacks(discoverDelay); discoverDelay = null; }
            if (resolved) { return; }
            resolved = true;
            if (failTimer != null) { main.removeCallbacks(failTimer); }
            if (status == BluetoothGatt.GATT_SUCCESS) {
                resolve(connectId, "{}");
            } else {
                try { g.disconnect(); } catch (Throwable ignored) { }
                reject(connectId, "NetworkError", "发现 GATT 服务失败（status=" + status + "）");
            }
        }

        @Override public void onCharacteristicWrite(BluetoothGatt g, BluetoothGattCharacteristic ch, int status) {
            final String handle = handleOf(mac, ch);
            final Op op = ops.remove(handle);
            Log.d(TAG, "onCharWrite status=" + status + " hasOp=" + (op != null));
            if (op == null) { return; }
            if (op.timeout != null) { main.removeCallbacks(op.timeout); }
            if (status == BluetoothGatt.GATT_SUCCESS) { resolve(op.id, "{}"); }
            else { reject(op.id, "GattError", "写入失败（GATT status=" + status + "）"); }
        }

        @Override public void onCharacteristicRead(BluetoothGatt g, BluetoothGattCharacteristic ch, int status) {
            byte[] value = ch.getValue();
            handleRead(mac, ch, status, value);
        }

        @Override public void onCharacteristicRead(BluetoothGatt g, BluetoothGattCharacteristic ch, byte[] value, int status) {
            handleRead(mac, ch, status, value);
        }

        private void handleRead(String mac, BluetoothGattCharacteristic ch, int status, byte[] value) {
            String handle = handleOf(mac, ch);
            Op op = ops.remove(handle);
            if (op == null) { return; }
            if (op.timeout != null) { main.removeCallbacks(op.timeout); }
            if (status != BluetoothGatt.GATT_SUCCESS || value == null) {
                reject(op.id, "GattError", "读取失败（status=" + status + "）");
                return;
            }
            try {
                JSONObject o = new JSONObject();
                o.put("data", Base64.encodeToString(value, Base64.NO_WRAP));
                resolve(op.id, o.toString());
            } catch (Exception e) { reject(op.id, "Error", String.valueOf(e.getMessage())); }
        }

        @Override public void onDescriptorWrite(BluetoothGatt g, BluetoothGattDescriptor desc, int status) {
            String handle = handleOf(mac, desc.getCharacteristic()) + "#d";
            Op op = ops.remove(handle);
            Log.d(TAG, "onDescWrite status=" + status + " hasOp=" + (op != null));
            if (op == null) { return; }
            if (op.timeout != null) { main.removeCallbacks(op.timeout); }
            if (status == BluetoothGatt.GATT_SUCCESS) { resolve(op.id, "{}"); }
            else { reject(op.id, "GattError", "通知配置写入失败（status=" + status + "）"); }
        }

        @Override public void onCharacteristicChanged(BluetoothGatt g, BluetoothGattCharacteristic ch) {
            emitNotify(mac, ch, ch.getValue());
        }

        @Override public void onCharacteristicChanged(BluetoothGatt g, BluetoothGattCharacteristic ch, byte[] value) {
            emitNotify(mac, ch, value);
        }
    }

    private void emitNotify(String mac, BluetoothGattCharacteristic ch, byte[] value) {
        if (value == null) { return; }
        String handle = handleOf(mac, ch);
        String b64 = Base64.encodeToString(value, Base64.NO_WRAP);
        js("window.__nb&&window.__nb.notify(" + JSONObject.quote(handle) + "," + JSONObject.quote(b64) + ")");
    }

    // ------------------------------------------------------------
    // 回调 JS
    // ------------------------------------------------------------
    private void js(final String script) {
        main.post(new Runnable() {
            @Override public void run() {
                try { web.evaluateJavascript(script, null); } catch (Throwable t) { Log.w(TAG, "evaluateJavascript: " + t); }
            }
        });
    }
    private void resolve(String id, String json) {
        js("window.__nb&&window.__nb.resolve(" + JSONObject.quote(id) + "," + JSONObject.quote(json) + ")");
    }
    private void reject(String id, String code, String msg) {
        Log.w(TAG, "reject id=" + id + " " + code + ": " + msg);
        js("window.__nb&&window.__nb.reject(" + JSONObject.quote(id) + "," + JSONObject.quote(code) + "," + JSONObject.quote(msg) + ")");
    }
}
