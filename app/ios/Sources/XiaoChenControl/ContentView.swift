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
final class XCWebViewController: UIViewController, WKScriptMessageHandler {
    private let theme: ThemeModel
    private var webView: WKWebView!
    private var bridge: XCBleBridge!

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
    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard message.name == "xcUi", let body = message.body as? [String: Any] else { return }
        // 更新弹窗点击下载：交给系统 Safari 打开下载链接（IPA/APK 由系统下载管理）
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
