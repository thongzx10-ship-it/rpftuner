import SwiftUI
import WebKit

@main
struct RPFTunerApp: App {
    var body: some Scene {
        WindowGroup {
            WebView().ignoresSafeArea()
        }
    }
}

struct WebView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let cfg = WKWebViewConfiguration()
        cfg.userContentController.add(context.coordinator, name: "save")
        cfg.userContentController.add(context.coordinator, name: "theme")
        let wv = WKWebView(frame: .zero, configuration: cfg)
        wv.scrollView.contentInsetAdjustmentBehavior = .never
        // Match the page background so there is no white flash or white edge while scrolling.
        // Dark violet is the app's default theme; the page tells us if the user picks another one.
        let bg = Coordinator.color("#07060c") ?? UIColor.black
        wv.isOpaque = false
        wv.backgroundColor = bg
        wv.scrollView.backgroundColor = bg
        if #available(iOS 15.0, *) { wv.underPageBackgroundColor = bg }
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            wv.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return wv
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKScriptMessageHandler {
        static func color(_ hex: String) -> UIColor? {
            var s = hex.trimmingCharacters(in: .whitespaces)
            if s.hasPrefix("#") { s.removeFirst() }
            guard s.count == 6, let v = UInt32(s, radix: 16) else { return nil }
            return UIColor(red: CGFloat((v >> 16) & 255) / 255.0,
                           green: CGFloat((v >> 8) & 255) / 255.0,
                           blue: CGFloat(v & 255) / 255.0,
                           alpha: 1)
        }

        func userContentController(_ c: WKUserContentController, didReceive m: WKScriptMessage) {
            if m.name == "theme" {
                if let hex = m.body as? String, let col = Coordinator.color(hex), let wv = m.webView {
                    wv.backgroundColor = col
                    wv.scrollView.backgroundColor = col
                    if #available(iOS 15.0, *) { wv.underPageBackgroundColor = col }
                }
                return
            }
            guard let d = m.body as? [String: String],
                  let name = d["name"], let b64 = d["b64"],
                  let data = Data(base64Encoded: b64) else { return }
            let url = FileManager.default.temporaryDirectory
                .appendingPathComponent((name as NSString).lastPathComponent)
            do { try data.write(to: url) } catch { return }
            DispatchQueue.main.async {
                guard let root = UIApplication.shared.connectedScenes
                    .compactMap({ ($0 as? UIWindowScene)?.keyWindow }).first?.rootViewController else { return }
                var top = root
                while let p = top.presentedViewController { top = p }
                let vc = UIActivityViewController(activityItems: [url], applicationActivities: nil)
                vc.popoverPresentationController?.sourceView = top.view
                vc.popoverPresentationController?.sourceRect = CGRect(x: top.view.bounds.midX, y: top.view.bounds.midY, width: 1, height: 1)
                top.present(vc, animated: true)
            }
        }
    }
}
