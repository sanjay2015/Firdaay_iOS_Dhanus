//
//  Device.swift
//  Pulse


import UIKit

extension UIDevice {
    static var isIphoneX: Bool {
        var isIphoneX = false
        if #available(iOS 11.0, *) {
            if ((UIWindow.key?.safeAreaInsets.top)! > CGFloat(0.0)) {
                isIphoneX = true
            }
        }
        return isIphoneX
    }
    static var isSimulator: Bool {
        return TARGET_OS_SIMULATOR != 0
    }
}
extension UIWindow {
    static var key: UIWindow? {
        if #available(iOS 13, *) {
            return UIApplication.shared.windows.first { $0.isKeyWindow }
        } else {
            return UIApplication.shared.keyWindow
        }
    }
}
