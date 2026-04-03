import Capacitor
import Foundation

@objc(YandexAdsPlugin)
public class YandexAdsPlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "YandexAdsPlugin"
    public let jsName = "YandexAds"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "echo", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "showBannerView", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "hideBannerView", returnType: CAPPluginReturnPromise),
    ]

    private let implementation = YandexAds()

    @objc func echo(_ call: CAPPluginCall) {
        let value = call.getString("value") ?? ""
        call.resolve(["value": implementation.echo(value)])
    }

    @objc func showBannerView(_ call: CAPPluginCall) {
        let x = CGFloat(call.getFloat("x") ?? 0)
        let y = CGFloat(call.getFloat("y") ?? 0)
        let width = CGFloat(call.getFloat("width") ?? 320)
        let height = CGFloat(call.getFloat("height") ?? 50)
        let viewType = call.getString("viewType") ?? "uikit"

        guard let bridge = self.bridge else {
            call.reject("Bridge not available")
            return
        }

        DispatchQueue.main.async {
            self.implementation.showBannerView(
                bridge: bridge,
                x: x, y: y,
                width: width, height: height,
                viewType: viewType
            )
            call.resolve()
        }
    }

    @objc func hideBannerView(_ call: CAPPluginCall) {
        guard let bridge = self.bridge else {
            call.reject("Bridge not available")
            return
        }

        DispatchQueue.main.async {
            self.implementation.hideBannerView(bridge: bridge)
            call.resolve()
        }
    }
}
