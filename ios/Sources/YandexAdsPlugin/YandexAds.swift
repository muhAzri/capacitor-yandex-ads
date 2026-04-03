import Capacitor
import Foundation
import UIKit

@objc public class YandexAds: NSObject {

    private var bannerContainerView: UIView?

    @objc public func echo(_ value: String) -> String {
        print(value)
        return value
    }

    @objc public func showBannerView(
        bridge: CAPBridgeProtocol,
        x: CGFloat,
        y: CGFloat,
        width: CGFloat,
        height: CGFloat,
        viewType: String
    ) {
        guard let webView = bridge.webView,
              let superview = webView.superview
        else { return }

        hideBannerView(bridge: bridge)

        let frame = CGRect(x: x, y: y, width: width, height: height)
        let container = UIView(frame: frame)
        bannerContainerView = container

        switch viewType {
        case "swiftui":
            let placeholder = PlaceholderSwiftUIView(frame: container.bounds)
            if let vc = bridge.viewController {
                placeholder.embed(in: vc)
            }
            container.addSubview(placeholder)

        default: // "uikit"
            let placeholder = PlaceholderUIKitView(frame: container.bounds)
            container.addSubview(placeholder)
        }

        superview.addSubview(container)
        superview.bringSubviewToFront(container)
    }

    @objc public func hideBannerView(bridge: CAPBridgeProtocol) {
        bannerContainerView?.removeFromSuperview()
        bannerContainerView = nil
    }
}
