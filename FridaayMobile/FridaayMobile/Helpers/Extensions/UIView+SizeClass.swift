import UIKit

public protocol DescribedWithTraitCollection {
    var traitCollection: UITraitCollection { get }
}

public extension DescribedWithTraitCollection {
    var currentTraitCollection: UITraitCollection {
        if traitCollection.anyDimensionUnspecified {
            if #available(iOS 13.0, *) {
                return UITraitCollection.current
            } else {
                return UIScreen.main.traitCollection
            }
        } else {
            return traitCollection
        }
    }

    var isAnySizeClassCompact: Bool {
        currentTraitCollection.anyDimensionCompact
    }

    var sizeType: SizeType {
        #if os(tvOS)
        return .atv
        #elseif os(iOS)
        if isAnySizeClassCompact {
            return .mobile
        } else {
            return .tablet
        }
        #endif
    }
}

public extension UITraitCollection {
    var anyDimensionCompact: Bool {
        horizontalSizeClass == .compact || verticalSizeClass == .compact
    }

    var anyDimensionRegular: Bool {
        horizontalSizeClass == .regular || verticalSizeClass == .regular
    }

    var anyDimensionUnspecified: Bool {
        horizontalSizeClass == .unspecified || verticalSizeClass == .unspecified
    }
}

extension UIViewController: DescribedWithTraitCollection { }

extension UIView: DescribedWithTraitCollection { }

extension UIScreen: DescribedWithTraitCollection { }

extension CGRect {
    var centerPoint: CGPoint { CGPoint(x: midX, y: midY) }
}

enum ViewTags: Int {
    case hairlineTag = 0xFFFFF0
    case activityIndicatorTag = 0xFFFFF1
    case activityIndicatorSplashTag = 0xFFFFF2
    case errorViewTag = 0xFFFFF3
    case backgroundTag = 0xFFFFF4
}
