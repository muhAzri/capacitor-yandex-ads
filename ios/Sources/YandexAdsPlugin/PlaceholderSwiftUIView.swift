import SwiftUI
import UIKit

/**
 * SwiftUI placeholder wrapped in a UIHostingController.
 *
 * This is where you would replace YandexAdsSwiftUIPlaceholder with a real
 * Yandex Ads SwiftUI component or an AndroidView-style UIViewRepresentable
 * wrapping YMABannerAdView.
 */

// MARK: - SwiftUI content

struct YandexAdsSwiftUIPlaceholder: View {
    var body: some View {
        ZStack {
            Color(red: 0.0, green: 0.53, blue: 1.0)
            Text("Yandex Ads\n[SwiftUI]")
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .font(.system(size: 13, weight: .semibold))
        }
    }
}

// MARK: - UIView wrapper

public class PlaceholderSwiftUIView: UIView {

    private var hostingController: UIHostingController<YandexAdsSwiftUIPlaceholder>?

    /// Call this once after adding the view to a hierarchy so the hosting
    /// controller is properly parented (avoids layout warnings).
    public func embed(in parentViewController: UIViewController) {
        let hosting = UIHostingController(rootView: YandexAdsSwiftUIPlaceholder())
        hosting.view.frame = bounds
        hosting.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        hosting.view.backgroundColor = .clear
        parentViewController.addChild(hosting)
        addSubview(hosting.view)
        hosting.didMove(toParent: parentViewController)
        hostingController = hosting
    }
}
