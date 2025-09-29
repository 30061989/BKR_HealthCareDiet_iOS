//
//  CommonWebView.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 10/9/25.
//
import SwiftUI
import WebKit

struct CommonWebView: UIViewRepresentable {
    @ObservedObject var viewModel: WebViewModel
    let url: URL?
    
    func makeCoordinator() -> Coordinator { Coordinator(viewModel) }
    
    func makeUIView(context: Context) -> WKWebView {
        let contentController = WKUserContentController()
        contentController.add(context.coordinator, name: "callbackHandler")
        
        let config = WKWebViewConfiguration()
        config.userContentController = contentController
        
        let webView = WKWebView(frame: .zero, configuration: config)
        self.viewModel.webView = webView
        
        if let url = url {
            let request = URLRequest(url: url)
            webView.load(request)
        }
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {}
    
    class Coordinator: NSObject, WKScriptMessageHandler {
        var viewModel: WebViewModel
        init(_ viewModel: WebViewModel) { self.viewModel = viewModel }
        
        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            guard message.name == "callbackHandler", let body = message.body as? [String: Any] else { return }
            do {
                let data = try JSONSerialization.data(withJSONObject: body, options: [])
                let webMessage = try JSONDecoder().decode(WebMessage.self, from: data)
                viewModel.webMessageSubject.send(webMessage)
            } catch {
                print("Decode error: \(error)")
            }
        }
    }
}
