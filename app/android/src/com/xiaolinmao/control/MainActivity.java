package com.xiaolinmao.control;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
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

import java.io.ByteArrayOutputStream;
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
        try {
            if (webView != null) {
                webView.removeJavascriptInterface("NB");
                webView.destroy();
            }
        } catch (Throwable ignored) { }
        super.onDestroy();
    }

    /** 页面日志桥（原生可补充提示，目前仅保留接口） */
    public class LogBridge {
        @JavascriptInterface
        public void log(String msg) {
            Log.i("XCWeb", "[native] " + msg);
        }
    }
}
