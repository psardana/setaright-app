// Saves a full-page PNG of one URL using macOS's own web view.
// usage: swift snap.swift URL OUT.png WIDTH [dark]
import Cocoa
import WebKit

let args = CommandLine.arguments
let url = URL(string: args[1])!
let out = URL(fileURLWithPath: args[2])
let width = CGFloat(Double(args[3]) ?? 1100)
let dark = args.count > 4 && args[4] == "dark"

let app = NSApplication.shared
app.setActivationPolicy(.prohibited)
let window = NSWindow(contentRect: NSRect(x: -10000, y: -10000, width: width, height: 300),
                      styleMask: [.borderless], backing: .buffered, defer: false)
window.appearance = NSAppearance(named: dark ? .darkAqua : .aqua)
let web = WKWebView(frame: NSRect(x: 0, y: 0, width: width, height: 300), configuration: WKWebViewConfiguration())
web.appearance = window.appearance
window.contentView = web

final class Done: NSObject, WKNavigationDelegate {
    func webView(_ w: WKWebView, didFinish navigation: WKNavigation!) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
        w.evaluateJavaScript("document.documentElement.scrollHeight", in: nil, in: .defaultClient) { result in
            var height: CGFloat = 900
            if case .success(let value) = result, let h = value as? Double { height = CGFloat(h) }
            window.setContentSize(NSSize(width: width, height: height))
            w.frame = NSRect(x: 0, y: 0, width: width, height: height)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                let config = WKSnapshotConfiguration()
                config.rect = NSRect(x: 0, y: 0, width: width, height: height)
                w.takeSnapshot(with: config) { image, error in
                    guard let image, let tiff = image.tiffRepresentation,
                          let rep = NSBitmapImageRep(data: tiff),
                          let png = rep.representation(using: .png, properties: [:]) else {
                        print("snapshot failed: \(String(describing: error))"); exit(1)
                    }
                    try! png.write(to: out)
                    exit(0)
                }
            }
        }
        }
    }
    func webView(_ w: WKWebView, didFail navigation: WKNavigation!, withError error: Error) { print(error); exit(1) }
    func webView(_ w: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) { print(error); exit(1) }
}
let done = Done()
web.navigationDelegate = done
web.load(URLRequest(url: url))
DispatchQueue.main.asyncAfter(deadline: .now() + 30) { print("timeout"); exit(1) }
app.run()
