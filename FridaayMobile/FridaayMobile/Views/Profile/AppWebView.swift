//
//  AppWebView.swift
//  FridaayMobile
//
//  Created by Inovatrik on 09/05/24.
//

import Foundation
import SwiftUI
import WebKit

struct AppWebView: UIViewRepresentable {
    var url:String
   // var webView:WKWebView?
    //@Binding var loadedURL: URL?
   
    func makeUIView(context: UIViewRepresentableContext<AppWebView>) -> WKWebView  {
        print("  makeUIview called in testveiw ")
        
        
        let preferences = WKPreferences()
        preferences.javaScriptEnabled = true
        
        let configuration = WKWebViewConfiguration()
        configuration.userContentController.add(self.makeCoordinator(), name: "iOSNative")
        configuration.preferences = preferences

        // Here "iOSNative" is our delegate name that we pushed to the website that is being loaded
//        configuration.userContentController.add(self.makeCoordinator() as! WKScriptMessageHandler, name: "iOSNative")
        configuration.preferences = preferences
        
        let webView = WKWebView(frame: CGRect.zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.allowsBackForwardNavigationGestures = true
        webView.scrollView.isScrollEnabled = true
       // webView.load(URLRequest(url: URL(string:url)!,timeoutInterval: 30))
          return webView
      }
      
      func updateUIView(_ uiView: WKWebView, context: UIViewRepresentableContext<AppWebView>) {
          print("  updateUIView called in testveiw \(url) \(url.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed))")
          var urlRequest = URLRequest(url: URL(string:url)!)
          urlRequest.timeoutInterval = 600
          uiView.load(urlRequest)
//          let js = "document.body.style.backgroundColor = #FF0000;"
//                uiView.evaluateJavaScript(js, completionHandler: nil)
      }
      
      func makeCoordinator() -> Coordinator {
          Coordinator(self)
      }

    class Coordinator: NSObject, WKNavigationDelegate,WKScriptMessageHandler {
        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            
        }
        
    var parent: AppWebView

          init(_ parent: AppWebView) {
              self.parent = parent
          }
       func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
           // Handle error
           print("WebView error: \(error.localizedDescription)")
       }
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
               print("didFailProvisionalNavigation WKWebView loading error: \(error)")
              
           }
    func webView(_ webView: WKWebView, didFailProvisional navigation: WKNavigation!, withError error: Error) {
        // Handle error
        print("didFailProvisionalNavigation WebView error: \(error.localizedDescription)")
    }
    func webView(_ webView: WKWebView, didStartProvisional navigation: WKNavigation!) {
        
        print("didStartProvisionalNavigation WebView error: ")

    }
    func webView(_ webView: WKWebView, didReceiveServerRedirectForProvisional navigation: WKNavigation!) {
        
        print("didReceiveServerRedirectForProvisional WebView error: ")

    }
    
    
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        print("didFinishNavigation WebView: \( webView.url)")
     //parent.loadedURL = webView.url
        
    }
    
   }
    
   }

