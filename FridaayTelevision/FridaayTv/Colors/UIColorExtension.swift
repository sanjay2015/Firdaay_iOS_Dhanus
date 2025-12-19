//
//  UIColorExtension.swift
//  FridaayTv
//
//  Created by Uthiramoorthy Manickam on 19/10/23.
//

import Foundation
import UIKit

extension UIColor {

    convenience init(hexDecimalString: String, withAlpha: CGFloat = 1.0) {
        let hexint = UIColor.initFrom(hexDecimalString: hexDecimalString)
        self.init(red: CGFloat((hexint & 0xFF0000) >> 16) / 255.0,
                  green: CGFloat((hexint & 0x00FF00) >> 8) / 255.0,
                  blue: CGFloat(hexint & 0x0000FF) / 255.0,
                  alpha: withAlpha)
    }

    convenience  init(rgbValue: UInt, alphaValue: CGFloat = 1.0) {
        self.init(red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
                  green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
                  blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
                  alpha: alphaValue)
    }

    fileprivate class func initFrom(hexDecimalString: String) -> UInt {
        var hexInt: UInt64 = 0
        let scanner: Scanner = Scanner(string: hexDecimalString)
        scanner.charactersToBeSkipped = CharacterSet(charactersIn: "#")
        scanner.scanHexInt64(&hexInt)
        return UInt(hexInt)
    }
}

