import UIKit

/**
 * UIKit placeholder view.
 *
 * This is where you would embed the real Yandex BannerAdView:
 *   let ad = YMABannerAdView()
 *   ad.adUnitID = "your-unit-id"
 *   ad.delegate = self
 *   ad.load(YMAAdRequest())
 *   addSubview(ad)
 *   ad.translatesAutoresizingMaskIntoConstraints = false
 *   NSLayoutConstraint.activate([...fill self...])
 */
public class PlaceholderUIKitView: UIView {

    private let label = UILabel()

    public override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        backgroundColor = UIColor(red: 1.0, green: 0.4, blue: 0.0, alpha: 1.0)

        label.text = "Yandex Ads\n[UIKit]"
        label.textColor = .white
        label.numberOfLines = 2
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 13, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false
        addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: centerXAnchor),
            label.centerYAnchor.constraint(equalTo: centerYAnchor),
        ])
    }
}
