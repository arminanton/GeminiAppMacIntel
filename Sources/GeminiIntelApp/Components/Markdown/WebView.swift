
import SwiftUI
import WebKit

struct WebView: NSViewRepresentable {
    @Binding var route: AppRoute
    var onHeightMessage: (CGFloat) -> Void

    init(route: Binding<AppRoute>, onHeightMessage: @escaping (CGFloat) -> Void = { _ in }) {
        _route = route
        self.onHeightMessage = onHeightMessage
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(onHeightMessage: onHeightMessage)
    }

    func makeNSView(context: Context) -> WKWebView {
        let userContentController = WKUserContentController()
        userContentController.add(context.coordinator, name: "heightHandler")

        let configuration = WKWebViewConfiguration()
        configuration.userContentController = userContentController

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.load(URLRequest(url: route.url))
        return webView
    }

    func updateNSView(_ nsView: WKWebView, context: Context) {
        if nsView.url != route.url {
            nsView.load(URLRequest(url: route.url))
        }
    }

    final class Coordinator: NSObject, WKNavigationDelegate, WKScriptMessageHandler {
        private let onHeightMessage: (CGFloat) -> Void

        init(onHeightMessage: @escaping (CGFloat) -> Void) {
            self.onHeightMessage = onHeightMessage
        }

        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            guard message.name == "heightHandler" else { return }

            if let number = message.body as? NSNumber {
                onHeightMessage(CGFloat(truncating: number))
            } else if let string = message.body as? String, let value = Double(string) {
                onHeightMessage(CGFloat(value))
            }
        }
    }
}
