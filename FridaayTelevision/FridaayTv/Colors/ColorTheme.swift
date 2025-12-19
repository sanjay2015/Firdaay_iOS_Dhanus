//
//  ColorTheme.swift
//  FridaayTv
//
//  Created by Inovatrik on 14/11/23.
//

import Foundation
import UIKit

struct ColorTheme {
    // MARK: Generic Controls
    static var titleLabelText: UIColor { return ColorPalette.black }
    static var valueLabelText: UIColor { return ColorPalette.black }
    static var shadow: UIColor { ColorPalette.lightPale }

    static var viewBorder: UIColor { return ColorPalette.lightBlue }
    static var viewBackground: UIColor { return ColorPalette.intenseGrey }
    static var darkGrayBackground: UIColor { return ColorPalette.darkGrey }
    static var infoLabelText: UIColor { return ColorPalette.grey2 }
    static var buttonColor: UIColor { return ColorPalette.orange }
    static var buttonDisabled: UIColor { return ColorPalette.grey3 }
    static var swipeActionColor = buttonColor
    
    static var calendarTitleColor: UIColor { return ColorPalette.black }
    static var calendarWeekTitleColor: UIColor { return ColorPalette.grey2 }
    static var calendarWeekDayColor: UIColor { return ColorPalette.grey2 }
    static var calendarTodayColor: UIColor { return ColorPalette.orange }
    
    static var tagNormal: UIColor { ColorPalette.grey2 }
    static var tagSelected: UIColor { ColorPalette.Olive}
    
    //Mark : OTT - FRIDAAY
    
    static var buttonGettingStart: UIColor { ColorPalette.ottOceanBlue}
    static var whiteLabel: UIColor { ColorPalette.white}
}

