import SwiftUI
import WebKit

/// 用 WKWebView 加载打包在 App 内的 Web/index.html，
/// 与原 Android 应用（WebView + assets/index.html）行为一致。
struct WebContainerView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()          // localStorage 持久化
        config.allowsInlineMediaPlayback = true

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.isOpaque = true
        webView.backgroundColor = .white
        webView.scrollView.backgroundColor = .white
        webView.scrollView.bounces = false
        webView.scrollView.contentInsetAdjustmentBehavior = .never  // 页面自己处理 safe-area
        webView.allowsLinkPreview = false

        if let dir = Bundle.main.url(forResource: "Web", withExtension: nil) {
            let index = dir.appendingPathComponent("index.html")
            webView.loadFileURL(index, allowingReadAccessTo: dir)
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
