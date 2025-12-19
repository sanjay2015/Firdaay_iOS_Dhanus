import UIKit

final class SizeDependable<Value> {
    let mobile: Value
    let tablet: Value
    let atv: Value

    init(_ mobile: Value, _ tablet: Value, _ atv: Value) {
        self.mobile = mobile
        self.tablet = tablet
        self.atv = atv
    }

    init(_ block: (SizeType) -> Value) {
        self.mobile = block(.mobile)
        self.tablet = block(.tablet)
        self.atv = block(.atv)
    }

    #if os(iOS)

    /// Initialiser can be used for mobile & tablet platform. If you want define value for tvOS as well please use other initialiser.
    /// This initialiser is pointing that tvOS value should be given explicite
    init(_ mobile: Value, _ tablet: Value) {
        self.mobile = mobile
        self.tablet = tablet
        self.atv = tablet
    }

    #endif

    func callAsFunction(for sizeType: SizeType =
                            UIScreen.main.sizeType) -> Value {
        switch sizeType {
        case .mobile:
            return mobile
        case .tablet:
            return tablet
        case .atv:
            return atv
        }
    }

    func callAsFunction(for view: UIView) -> Value {
        callAsFunction(for: view.sizeType)
    }
}

@propertyWrapper
struct SizeDependableValue<Value> {
    private let value: SizeDependable<Value>

    var wrappedValue: Value { value() }

    init(_ mobile: Value, _ tablet: Value, _ atv: Value) {
        value = .init(mobile, tablet, atv)
    }

    #if os(iOS)

    /// Initialiser can be used for mobile & tablet platform. If you want define value for tvOS as well please use other initialiser.
    /// This initialiser is pointing that tvOS value should be given explicite
    init(_ mobile: Value, _ tablet: Value) {
        value = .init(mobile, tablet, tablet)
    }
    #endif
}
