//import SwiftUI
//import WebKit
//
//struct WebViewTest: UIViewRepresentable {
//    let url: URL
//    @Binding var navigateToNextScreen: Bool
//
//    class Coordinator: NSObject, WKNavigationDelegate {
//        var parent: WebViewTest
//
//        init(parent: WebViewTest) {
//            self.parent = parent
//        }
//
//        // Handle page navigation response
//        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
//            // Check for the success condition
////            if /* your success condition */ {
//                // Set the navigateToNextScreen state to true to trigger navigation
//                self.parent.navigateToNextScreen = true
////            }
//        }
//    }
//
//    func makeCoordinator() -> Coordinator {
//        Coordinator(parent: self)
//    }
//
//    func makeUIView(context: Context) -> WKWebView {
//        let webView = WKWebView()
//        webView.navigationDelegate = context.coordinator
//        webView.load(URLRequest(url: url))
//        return webView
//    }
//
//    func updateUIView(_ uiView: WKWebView, context: Context) {
//        // Update the view if needed
//    }
//}
//
//struct ContentViewTest: View {
//    @State private var navigateToNextScreen: Bool = false
//
//    var body: some View {
//        NavigationView {
//            // Use NavigationLink with isActive to control navigation
//            NavigationLink(
//                destination: Text("Next Screen"),
//                isActive: $navigateToNextScreen,
//                label: { EmptyView() }
//            )
//            .hidden() // Hide the NavigationLink
//
//            WebViewTest(url: URL(string: "https://example.com")!, navigateToNextScreen: $navigateToNextScreen)
//                .navigationBarTitle("Web View Example")
//        }
//    }
//}
//
//struct ContentViewTest_Previews: PreviewProvider {
//    static var previews: some View {
//        ContentViewTest()
//    }
//}
//

import SwiftUI

struct ContentViewTest: View {
    @State private var secondsInput: String = ""
    @State private var millisecondsOutput: Double = 0

    var body: some View {
        VStack {
            TextField("Enter time in seconds", text: $secondsInput)
                .keyboardType(.decimalPad)
                .padding()
                .border(Color.gray, width: 1)
                .padding()
            
            Button(action: convertToMilliseconds) {
                Text("Convert to Milliseconds")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            .padding()
            
            Text("Milliseconds: \(millisecondsOutput, specifier: "%.0f")")
                .padding()
        }
        .padding()
    }

    func convertToMilliseconds() {
        if let secondsValue = Double(secondsInput) {
            millisecondsOutput = secondsToMilliseconds(secondsValue)
        } else {
            millisecondsOutput = 0
        }
    }
}

func secondsToMilliseconds(_ seconds: Double) -> Double {
    return seconds * 1000
}

struct ContentViewTest_Previews: PreviewProvider {
    static var previews: some View {
        ContentViewTest()
    }
}
