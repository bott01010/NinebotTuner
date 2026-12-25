import SwiftUI
import WebKit
import UIKit

/// 页面主题 → 原生外观（状态栏文字颜色随之切换）
final class ThemeModel: ObservableObject {
    @Published var scheme: ColorScheme? = nil
}

struct ContentView: View {
    @StateObject private var theme = ThemeModel()

    var body: some View {
        ZStack {
            Color(red: 0.051, green: 0.051, blue: 0.039).ignoresSafeArea()
            WebContainer(theme: theme)
                .ignoresSafeArea()
        }
        .preferredColorScheme(theme.scheme)
    }
}

struct WebContainer: UIViewControllerRepresentable {
    let theme: ThemeModel

    func makeUIViewController(context: Context) -> XCWebViewController {
        XCWebViewController(theme: theme)
    }
    func updateUIViewController(_ uiViewController: XCWebViewController, context: Context) {}
}

/// 内嵌网页版的容器：把 WebAssets 写入应用目录 → WKWebView 加载 → 注入原生 BLE 桥
final class XCWebViewController: UIViewController, WKScriptMessageHandler, URLSessionDownloadDelegate {
    private let theme: ThemeModel
    private var webView: WKWebView!
    private var bridge: XCBleBridge!
    private var downloadSession: URLSession?
    private var downloadFileName = ""

    init(theme: ThemeModel) {
        self.theme = theme
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.051, green: 0.051, blue: 0.039, alpha: 1)

        let dir = Self.prepareWebDirectory()
        let cfg = WKWebViewConfiguration()
        let ucc = WKUserContentController()
        cfg.userContentController = ucc
        cfg.allowsInlineMediaPlayback = true
        if #available(iOS 14.0, *) {
            cfg.defaultWebpagePreferences.allowsContentJavaScript = true
        }

        bridge = XCBleBridge(host: self)
        ucc.add(bridge, name: "xcBle")
        ucc.add(self, name: "xcUi")
        // 1) 引导脚本：定义 window.NB（JS → 原生消息桥）
        ucc.addUserScript(WKUserScript(source: Self.bootstrapJs, injectionTime: .atDocumentStart, forMainFrameOnly: true))
        // 2) Web Bluetooth 兼容层：把 navigator.bluetooth 映射到 window.NB
        ucc.addUserScript(WKUserScript(source: WebAssets.shimJs, injectionTime: .atDocumentStart, forMainFrameOnly: true))

        let wv = WKWebView(frame: .zero, configuration: cfg)
        wv.translatesAutoresizingMaskIntoConstraints = false
        wv.isOpaque = false
        wv.backgroundColor = .clear
        wv.scrollView.backgroundColor = .clear
        wv.scrollView.bounces = false
        wv.scrollView.contentInsetAdjustmentBehavior = .never
        wv.scrollView.showsVerticalScrollIndicator = false
        wv.scrollView.showsHorizontalScrollIndicator = false
        if #available(iOS 16.4, *) {
            wv.isInspectable = false
        }
        view.addSubview(wv)
        NSLayoutConstraint.activate([
            wv.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            wv.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            wv.topAnchor.constraint(equalTo: view.topAnchor),
            wv.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        webView = wv
        bridge.webView = wv

        let index = dir.appendingPathComponent("index.html")
        wv.loadFileURL(index, allowingReadAccessTo: dir)
    }

    /// 把内嵌的网页资源写入 Application Support/www（保证相对路径脚本与 localStorage 可用）
    private static func prepareWebDirectory() -> URL {
        let fm = FileManager.default
        let base = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let dir = base.appendingPathComponent("www", isDirectory: true)
        try? fm.createDirectory(at: dir, withIntermediateDirectories: true)
        let items: [(String, String)] = [
            ("index.html", WebAssets.indexHtml),
            ("styles.css", WebAssets.stylesCss),
            ("params.js", WebAssets.paramsJs),
            ("models.js", WebAssets.modelsJs),
            ("protocol.js", WebAssets.protocolJs),
            ("app.js", WebAssets.appJs),
            ("ble_shim.js", WebAssets.shimJs)
        ]
        for (name, text) in items {
            try? text.write(to: dir.appendingPathComponent(name), atomically: true, encoding: .utf8)
        }
        return dir
    }

    private static let bootstrapJs = """
    (function () {
      try {
        if (window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.xcBle) {
          window.NB = {
            call: function (id, method, args) {
              window.webkit.messageHandlers.xcBle.postMessage({
                id: String(id), method: String(method), args: String(args || '{}')
              });
              return '';
            }
          };
        }
      } catch (e) {}
    })();
    """

    // 页面（app.js）通过 xcUi 通道告知当前主题，用于切换状态栏文字颜色
    // MARK: - 应用内更新包下载（URLSession + 进度条 + 完成询问）
    private func startIosDownload(_ url: URL, name: String) {
        downloadSession?.invalidateAndCancel()
        let fallback = url.lastPathComponent.isEmpty ? "NinebotTuner-update.bin" : url.lastPathComponent
        downloadFileName = name.isEmpty ? fallback : name
        let cfg = URLSessionConfiguration.default
        cfg.requestCachePolicy = .reloadIgnoringLocalCacheData
        cfg.timeoutIntervalForRequest = 30
        cfg.timeoutIntervalForResource = 300
        let sess = URLSession(configuration: cfg, delegate: self, delegateQueue: OperationQueue.main)
        downloadSession = sess
        sess.downloadTask(with: url).resume()
        jsDownloadEvent("progress", 0, 0, 0, nil)
    }

    private static func jsQuote(_ s: String) -> String {
        if let data = try? JSONSerialization.data(withJSONObject: [s], options: []),
           let arr = String(data: data, encoding: .utf8), arr.count >= 2 {
            return String(arr.dropFirst().dropLast())
        }
        return "\"\""
    }

    private func jsDownloadEvent(_ type: String, _ pct: Int, _ got: Int64, _ total: Int64, _ msg: String?) {
        let m = msg == nil ? "null" : Self.jsQuote(msg!)
        let js = "window.__xcDownloadEvent && window.__xcDownloadEvent(\(Self.jsQuote(type)),\(max(0, pct)),\(max(0, got)),\(max(0, total)),\(m));"
        DispatchQueue.main.async { [weak self] in
            self?.webView?.evaluateJavaScript(js, completionHandler: nil)
        }
    }

    func urlSession(_ session: URLSession, downloadTask: URLSessionDownloadTask, didWriteData bytesWritten: Int64, totalBytesWritten: Int64, totalBytesExpectedToWrite: Int64) {
        if session !== downloadSession { return }
        let pct = totalBytesExpectedToWrite > 0 ? Int(Double(totalBytesWritten) * 100.0 / Double(totalBytesExpectedToWrite)) : 0
        jsDownloadEvent("progress", min(99, max(0, pct)), totalBytesWritten, totalBytesExpectedToWrite > 0 ? totalBytesExpectedToWrite : 0, nil)
    }

    func urlSession(_ session: URLSession, downloadTask: URLSessionDownloadTask, didFinishDownloadingTo location: URL) {
        if session !== downloadSession { return }
        let fm = FileManager.default
        let docs = fm.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("Downloads", isDirectory: true)
        try? fm.createDirectory(at: docs, withIntermediateDirectories: true)
        var name = downloadFileName.isEmpty ? "NinebotTuner-update.bin" : downloadFileName
        name = name.replacingOccurrences(of: "/", with: "_").replacingOccurrences(of: ":", with: "_")
        let dest = docs.appendingPathComponent(name)
        try? fm.removeItem(at: dest)
        do {
            try fm.moveItem(at: location, to: dest)
            let size = ((try? fm.attributesOfItem(atPath: dest.path))?[.size] as? Int64) ?? 0
            DispatchQueue.main.async { [weak self] in
                guard let self = self else { return }
                self.jsDownloadEvent("done", 100, size, size, dest.lastPathComponent)
                self.finishIosDownload(dest)
            }
        } catch {
            jsDownloadEvent("error", 0, 0, 0, "保存文件失败：\(error.localizedDescription)")
        }
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
        if session !== downloadSession { return }
        guard let e = error else { return }
        let ns = e as NSError
        if ns.domain == NSURLErrorDomain && ns.code == NSURLErrorCancelled { return }
        jsDownloadEvent("error", 0, 0, 0, e.localizedDescription)
    }

    private func finishIosDownload(_ file: URL) {
        let ext = file.pathExtension.lowercased()
        let msg: String
        if ext == "ipa" {
            msg = "安装包已保存到本机：\n\(file.lastPathComponent)\n\niOS 版本未签名，不能直接安装。点「存储/分享」保存到「文件」，再用电脑自签工具（爱思助手 / Sideloadly）安装。"
        } else if ext == "apk" {
            msg = "安装包已保存到本机：\n\(file.lastPathComponent)\n\niOS 无法安装 APK。点「存储/分享」可传到安卓设备安装。"
        } else {
            msg = "下载完成：\(file.lastPathComponent)"
        }
        let alert = UIAlertController(title: "下载完成", message: msg, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "存储/分享", style: .default) { [weak self] _ in self?.presentShareSheet(file) })
        alert.addAction(UIAlertAction(title: "关闭", style: .cancel, handler: nil))
        present(alert, animated: true)
    }

    private func presentShareSheet(_ file: URL) {
        let vc = UIActivityViewController(activityItems: [file], applicationActivities: nil)
        if let pop = vc.popoverPresentationController {
            pop.sourceView = self.view
            pop.sourceRect = CGRect(x: self.view.bounds.midX, y: self.view.bounds.midY, width: 1, height: 1)
        }
        present(vc, animated: true)
    }

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard message.name == "xcUi", let body = message.body as? [String: Any] else { return }
        // 更新弹窗点击下载：原生 URLSession 在应用内下载并显示进度
        if let action = body["action"] as? String, action == "download", let s = body["url"] as? String, let u = URL(string: s) {
            let name = (body["name"] as? String) ?? ""
            DispatchQueue.main.async { [weak self] in self?.startIosDownload(u, name: name) }
            return
        }
        // 其他外部链接交给系统打开
        if let action = body["action"] as? String, action == "openUrl", let s = body["url"] as? String, let u = URL(string: s) {
            DispatchQueue.main.async { UIApplication.shared.open(u, options: [:], completionHandler: nil) }
            return
        }
        let t = (body["theme"] as? String) ?? "dark"
        DispatchQueue.main.async { [weak self] in
            self?.theme.scheme = (t == "light") ? .light : .dark
        }
    }
}
