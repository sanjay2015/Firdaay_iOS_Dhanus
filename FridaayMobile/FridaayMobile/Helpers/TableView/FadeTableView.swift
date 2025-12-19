import UIKit
class FadeTableView: UITableView, UIScrollViewDelegate, UITableViewDelegate {
    private var gradient: CAGradientLayer!
    let transparentColor = UIColor.clear.cgColor
    let opaqueColor = UIColor.black.cgColor
    
    override func layoutSubviews() {
        super.layoutSubviews()
//        self.delegate = self
        gradient = CAGradientLayer()
        gradient.frame = self.bounds
        gradient.colors = [transparentColor, opaqueColor, opaqueColor, transparentColor]
        gradient.locations = [0, 0.1, 0.9, 1]
        layer.mask = gradient
        
        self.backgroundColor = .clear
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        gradient.colors = [transparentColor, opaqueColor, opaqueColor, transparentColor]
    }
}

extension UITableViewCell: NibLoadable { }
extension UITableViewHeaderFooterView: NibLoadable { }

public extension UITableView {
    func register<T: UITableViewCell>(type: T.Type, bundle: Bundle? = .main) {
        register(T.nib(bundle: bundle), forCellReuseIdentifier: T.identifier)
    }

    func registerClass<T: UITableViewCell>(type: T.Type) {
        register(T.self, forCellReuseIdentifier: T.identifier)
    }

    func register<T: UITableViewHeaderFooterView>(type: T.Type, bundle: Bundle? = .main) {
        register(T.nib(bundle: bundle), forHeaderFooterViewReuseIdentifier: T.identifier)
    }
}

public extension UITableView {
    func dequeueReusableCell<T: UITableViewCell>(for indexPath: IndexPath) -> T {
        // swiftlint:disable force_cast
        dequeueReusableCell(withIdentifier: T.identifier, for: indexPath) as! T
        // swiftlint:enable force_cast
    }

    func dequeueReusableHeaderFooterView<T: UITableViewHeaderFooterView>(for indexPath: IndexPath) -> T {
        // swiftlint:disable force_cast
        dequeueReusableHeaderFooterView(withIdentifier: T.identifier) as! T
        // swiftlint:enable force_cast
    }

}


extension UITableView {
    func removeSectionHeaderTopPadding() {
        if #available(iOS 15, *) {
            sectionHeaderTopPadding = .zero
        }
    }
}
