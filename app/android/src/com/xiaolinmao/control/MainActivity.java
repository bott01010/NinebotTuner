package com.xiaolinmao.control;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DownloadManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.graphics.Color;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.view.View;
import android.view.Window;
import android.webkit.ConsoleMessage;
import android.webkit.JavascriptInterface;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;

/**
 * 原厂控蓝牙调参 · Android 壳
 * WebView 加载 assets/www 下的网页版，并通过 BleBridge 注入 Web Bluetooth 兼容层。
 */
public class MainActivity extends Activity {
    public static final int REQ_PERM = 1001;
    public static final int REQ_ENABLE = 1002;
    private static final String TAG = "XC.Main";
    private static final String START_URL = "file:///android_asset/www/index.html";

    private WebView webView;
    private BleBridge bridge;
    private String shimJs;
    private DownloadManager downloadManager;
    private long pendingInstallId = -1;
    private final Handler uiHandler = new Handler(Looper.getMainLooper());

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Window w = getWindow();
        w.setStatusBarColor(Color.parseColor("#0d0d0a"));
        w.setNavigationBarColor(Color.parseColor("#0e0e0a"));

        if (Build.VERSION.SDK_INT >= 19) {
            WebView.setWebContentsDebuggingEnabled(true);
        }

        webView = new WebView(this);
        webView.setBackgroundColor(Color.parseColor("#0d0d0a"));
        webView.setLayoutParams(new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        WebSettings s = webView.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setDatabaseEnabled(true);
        s.setAllowFileAccess(true);
        s.setAllowContentAccess(true);
        s.setLoadsImagesAutomatically(true);
        s.setMediaPlaybackRequiresUserGesture(false);
        s.setTextZoom(100);
        s.setSupportZoom(false);
        s.setBuiltInZoomControls(false);
        s.setDisplayZoomControls(false);
        s.setCacheMode(WebSettings.LOAD_DEFAULT);
        try {
            s.setAllowFileAccessFromFileURLs(true);
            s.setAllowUniversalAccessFromFileURLs(true);
        } catch (Throwable ignored) { }
        if (Build.VERSION.SDK_INT >= 21) {
            s.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        }
        if (Build.VERSION.SDK_INT >= 26) {
            webView.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS);
        }
        webView.setVerticalScrollBarEnabled(false);
        webView.setHorizontalScrollBarEnabled(false);
        webView.setOverScrollMode(View.OVER_SCROLL_NEVER);

        bridge = new BleBridge(this, webView);
        webView.addJavascriptInterface(bridge, "NB");
        // 供原生侧（扫描提示等）向页面日志追加信息
        webView.addJavascriptInterface(new LogBridge(), "__xcNativeLog");
        // 应用内下载桥：更新包进度下载 + 完成后询问安装
        downloadManager = (DownloadManager) getSystemService(Context.DOWNLOAD_SERVICE);
        webView.addJavascriptInterface(new DownloadBridge(), "XCDownload");

        shimJs = readAsset("www/ble_shim.js");

        webView.setWebChromeClient(new WebChromeClient() {
            @Override
            public boolean onConsoleMessage(ConsoleMessage cm) {
                Log.i("XCWeb", cm.message() + " @" + cm.sourceId() + ":" + cm.lineNumber());
                return true;
            }
        });
        webView.setWebViewClient(new WebViewClient() {
            @Override
            public void onPageStarted(WebView view, String url, android.graphics.Bitmap favicon) {
                injectShim(view);
            }
            @Override
            public void onPageFinished(WebView view, String url) {
                injectShim(view);
            }
            @Override
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                String url = request.getUrl().toString();
                return openExternal(view, url);
            }
            @Override
            public boolean shouldOverrideUrlLoading(WebView view, String url) {
                return openExternal(view, url);
            }
        });

        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(Color.parseColor("#0d0d0a"));
        root.addView(webView);
        setContentView(root);

        webView.loadUrl(START_URL);
    }

    private void injectShim(WebView view) {
        if (shimJs == null || shimJs.isEmpty()) { return; }
        try {
            view.evaluateJavascript(shimJs, null);
        } catch (Throwable t) {
            Log.w(TAG, "injectShim: " + t);
        }
    }

    // 外部链接（http/https）跳系统浏览器打开，用于"检查更新→下载安装包"
    private boolean openExternal(WebView view, String url) {
        if (url == null) { return false; }
        if (url.startsWith("file://") || url.startsWith("about:")) { return false; }
        if (url.startsWith("http://") || url.startsWith("https://")) {
            try {
                Intent i = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
                startActivity(i);
                return true;
            } catch (Exception e) {
                Log.w(TAG, "openExternal: " + e);
                return false;
            }
        }
        return false;
    }

    private String readAsset(String name) {
        InputStream in = null;
        try {
            in = getAssets().open(name);
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) { bo.write(buf, 0, n); }
            return new String(bo.toByteArray(), "UTF-8");
        } catch (Exception e) {
            Log.w(TAG, "readAsset " + name + ": " + e);
            return null;
        } finally {
            try { if (in != null) { in.close(); } } catch (Exception ignored) { }
        }
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode != REQ_PERM) { return; }
        boolean granted = grantResults != null && grantResults.length > 0;
        if (granted) {
            for (int r : grantResults) { if (r != PackageManager.PERMISSION_GRANTED) { granted = false; break; } }
        }
        if (bridge != null) { bridge.onPermissionsResult(granted); }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, android.content.Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_ENABLE && bridge != null) { bridge.onActivityResult(requestCode, resultCode); }
    }

    @Override
    protected void onResume() {
        super.onResume();
        // 从「安装未知应用」设置页返回后，若已授权则继续安装
        if (pendingInstallId != -1) {
            if (Build.VERSION.SDK_INT < 26 || getPackageManager().canRequestPackageInstalls()) {
                long id = pendingInstallId;
                pendingInstallId = -1;
                installApkNow(id);
            }
        }
    }

    @Override
    public void onBackPressed() {
        if (webView == null) { super.onBackPressed(); return; }
        // 有弹层先关弹层，否则退出
        webView.evaluateJavascript(
                "(function(){var s=document.getElementById('scrim');if(s&&s.classList.contains('show')){s.click();return '1';}return '0';})()",
                new android.webkit.ValueCallback<String>() {
                    @Override public void onReceiveValue(String value) {
                        if (!"\"1\"".equals(value)) {
                            if (webView.canGoBack()) { webView.goBack(); } else { finish(); }
                        }
                    }
                });
    }

    @Override
    protected void onDestroy() {
        uiHandler.removeCallbacksAndMessages(null);
        try {
            if (webView != null) {
                webView.removeJavascriptInterface("NB");
                webView.destroy();
            }
        } catch (Throwable ignored) { }
        super.onDestroy();
    }

    // ============================================================
    // 应用内下载更新包（DownloadManager）+ 进度回调 + 完成询问安装
    // ============================================================
    private void jsDownloadEvent(String type, long pct, long got, long total, String msg) {
        if (webView == null) { return; }
        String m = msg == null ? "null" : JSONObject.quote(msg);
        String t = JSONObject.quote(type == null ? "" : type);
        String js = "window.__xcDownloadEvent && window.__xcDownloadEvent(" + t + "," + pct + "," + got + "," + total + "," + m + ");";
        webView.evaluateJavascript(js, null);
    }

    private String pickFileName(String url) {
        String last = Uri.parse(url).getLastPathSegment();
        if (last == null || last.isEmpty()) { last = "NinebotTuner-update.apk"; }
        last = last.replaceAll("[^A-Za-z0-9._-]", "_");
        if (!last.toLowerCase().endsWith(".apk") && !last.toLowerCase().endsWith(".ipa")) { last = last + ".apk"; }
        return last;
    }

    private void startUpdateDownload(String url) {
        if (url == null || !(url.startsWith("https://") || url.startsWith("http://"))) {
            jsDownloadEvent("error", 0, 0, 0, "下载地址无效");
            return;
        }
        if (downloadManager == null) {
            jsDownloadEvent("error", 0, 0, 0, "系统下载服务不可用，请用浏览器打开下载链接");
            return;
        }
        String fileName = pickFileName(url);
        String ext = fileName.toLowerCase().endsWith(".ipa") ? ".ipa" : ".apk";
        String destName = "update-" + System.currentTimeMillis() + ext;
        try {
            File dir = getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
            if (dir != null && !dir.exists()) { dir.mkdirs(); }
            DownloadManager.Request req = new DownloadManager.Request(Uri.parse(url));
            req.setTitle(fileName);
            req.setDescription("正在下载 " + fileName);
            req.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
            req.setDestinationInExternalFilesDir(this, Environment.DIRECTORY_DOWNLOADS, destName);
            if (ext.equals(".apk")) { req.setMimeType("application/vnd.android.package-archive"); }
            req.addRequestHeader("User-Agent", "NinebotTuner/1.7.5");
            final long id = downloadManager.enqueue(req);
            jsDownloadEvent("progress", 0, 0, 0, null);
            uiHandler.postDelayed(new Runnable() {
                @Override public void run() { pollUpdateDownload(id, fileName); }
            }, 300);
        } catch (Exception e) {
            Log.w(TAG, "startUpdateDownload: " + e);
            jsDownloadEvent("error", 0, 0, 0, "无法开始下载：" + e.getMessage());
        }
    }

    private void pollUpdateDownload(final long id, final String fileName) {
        if (downloadManager == null) { return; }
        Cursor c = null;
        try {
            c = downloadManager.query(new DownloadManager.Query().setFilterById(id));
            if (c == null || !c.moveToFirst()) { return; }
            int status = c.getInt(c.getColumnIndex(DownloadManager.COLUMN_STATUS));
            long got = c.getLong(c.getColumnIndex(DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR));
            long total = c.getLong(c.getColumnIndex(DownloadManager.COLUMN_TOTAL_SIZE_BYTES));
            if (status == DownloadManager.STATUS_SUCCESSFUL) {
                jsDownloadEvent("progress", 100, got, total, null);
                jsDownloadEvent("done", 100, got, total, fileName);
                if (fileName.toLowerCase().endsWith(".apk")) {
                    askInstall(id);
                } else {
                    Toast.makeText(MainActivity.this, "下载完成：" + fileName, Toast.LENGTH_LONG).show();
                }
                return;
            }
            if (status == DownloadManager.STATUS_FAILED) {
                int reason = c.getInt(c.getColumnIndex(DownloadManager.COLUMN_REASON));
                jsDownloadEvent("error", 0, got, total, "下载失败（原因码 " + reason + "）");
                return;
            }
            long pct = total > 0 ? (got * 100 / total) : 0;
            jsDownloadEvent("progress", pct, got, total, null);
            uiHandler.postDelayed(new Runnable() {
                @Override public void run() { pollUpdateDownload(id, fileName); }
            }, 250);
        } catch (Exception e) {
            Log.w(TAG, "pollUpdateDownload: " + e);
            jsDownloadEvent("error", 0, 0, 0, "读取下载进度失败");
        } finally {
            try { if (c != null) { c.close(); } } catch (Exception ignored) { }
        }
    }

    private void askInstall(final long id) {
        new AlertDialog.Builder(this)
                .setTitle("下载完成")
                .setMessage("安装包已下载完成，是否立即安装？")
                .setPositiveButton("立即安装", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface dialog, int which) { installApk(id); }
                })
                .setNegativeButton("暂不安装", null)
                .show();
    }

    private void installApk(long id) {
        if (Build.VERSION.SDK_INT >= 26 && !getPackageManager().canRequestPackageInstalls()) {
            pendingInstallId = id;
            Toast.makeText(this, "请允许本应用安装未知应用，返回后自动继续", Toast.LENGTH_LONG).show();
            try {
                startActivity(new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:" + getPackageName())));
            } catch (Exception e) {
                Log.w(TAG, "install permission page: " + e);
                Toast.makeText(this, "请在系统设置中允许本应用安装未知应用", Toast.LENGTH_LONG).show();
            }
            return;
        }
        installApkNow(id);
    }

    private void installApkNow(long id) {
        try {
            if (downloadManager == null) { return; }
            Uri uri = downloadManager.getUriForDownloadedFile(id);
            if (uri == null) {
                Toast.makeText(this, "请下拉通知栏，点击已下载的安装包进行安装", Toast.LENGTH_LONG).show();
                return;
            }
            Intent i = new Intent(Intent.ACTION_VIEW);
            i.setDataAndType(uri, "application/vnd.android.package-archive");
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_ACTIVITY_NEW_TASK);
            startActivity(i);
        } catch (Exception e) {
            Log.w(TAG, "installApkNow: " + e);
            Toast.makeText(this, "无法自动拉起安装，请下拉通知栏点击安装包", Toast.LENGTH_LONG).show();
        }
    }

    /** JS 下载桥：页面点击下载按钮时调用 */
    public class DownloadBridge {
        @JavascriptInterface
        public void startDownload(final String url) {
            runOnUiThread(new Runnable() {
                @Override public void run() { startUpdateDownload(url); }
            });
        }
    }

    /** 页面日志桥（原生可补充提示，目前仅保留接口） */
    public class LogBridge {
        @JavascriptInterface
        public void log(String msg) {
            Log.i("XCWeb", "[native] " + msg);
        }
    }
}
