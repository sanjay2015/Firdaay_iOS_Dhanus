// UI

import UIKit

public extension UICollectionView {
    func dequeueReusableCell<T: UICollectionViewCell>(for indexPath: IndexPath) -> T {
        dequeueReusableCell(withReuseIdentifier: T.identifier, for: indexPath)
    }

    func dequeueReusableCell<T: UICollectionViewCell>(withReuseIdentifier reuseIdentifier: String, for indexPath: IndexPath) -> T {
        // swiftlint:disable force_cast
        dequeueReusableCell(withReuseIdentifier: reuseIdentifier, for: indexPath) as! T
        // swiftlint:enable force_cast
    }

    func dequeueReusableSupplementaryView<T: UICollectionReusableView>(
        ofKind: String,
        for indexPath: IndexPath
    ) -> T {
        // swiftlint:disable force_cast
        dequeueReusableSupplementaryView(
            ofKind: ofKind,
            withReuseIdentifier: T.identifier,
            for: indexPath
        ) as! T
        // swiftlint:enable force_cast
    }
}
