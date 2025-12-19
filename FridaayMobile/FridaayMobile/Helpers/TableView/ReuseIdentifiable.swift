import UIKit

public protocol ReuseIdentifiable {
    static var identifier: String { get }
}

public extension ReuseIdentifiable {
    static var identifier: String {
        String(describing: self)
    }
}

extension UICollectionReusableView: ReuseIdentifiable {}
extension UITableViewHeaderFooterView: ReuseIdentifiable { }
extension UITableViewCell: ReuseIdentifiable { }

extension UICollectionReusableView: NibLoadable {
#if os(iOS)
    @objc public class var nibName: String {
        String(describing: self)
    }
#endif
}
