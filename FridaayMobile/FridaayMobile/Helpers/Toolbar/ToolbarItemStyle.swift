//  ToolbarItemStyle.swift
//  //  MissionOTT
//
//  Created by Ishika Gupta on 02/03/2023.
//

import Foundation
import UIKit

public struct ToolbarItemStyle {
    public struct Label {
        let font: LanguageDependable<UIFont>
        let textColor: UIColor
        let paragraphStyle: LanguageDependable<NSParagraphStyle>

        var textAttributes: TextAttributes {
            TextAttributes(font: font(), foregroundColor: textColor, paragraphStyle: paragraphStyle())
        }

        init(
            font: LanguageDependable<UIFont> = LanguageDependable(UIFont.appBoldFont(fSize: 12), UIFont.appBoldFont(fSize: 12)),
            textColor: UIColor = UIColor.white,
            paragraphStyle: LanguageDependable<NSParagraphStyle> = LanguageDependable(NSParagraphStyle(), NSParagraphStyle())
        ) {
            self.font = font
            self.textColor = textColor
            self.paragraphStyle = paragraphStyle
        }
    }

    public static var compactStyle: ToolbarItemStyle { ToolbarItemStyle() }
    public static var compactSelectionProfileStyle: ToolbarItemStyle {
        let textColor: UIColor
        let focusedTextColor: UIColor
        if UIScreen.main.sizeType == .atv {
            textColor = UIColor.white.withAlphaComponent(0.5)
            focusedTextColor = UIColor.white
        } else {
            textColor = UIColor.white
            focusedTextColor = .white
        }
        return ToolbarItemStyle(imageToTitleSpacing: SizeDependable<CGFloat>(6, 6, 28)(),
                                imageRadius: SizeDependable<CGFloat>(50, 50, 24)(),
                                imageSize: SizeDependable<CGSize>(CGSize(width: 100, height: 100),
                                                                  CGSize(width: 100, height: 100),
                                                                  CGSize(width: 180, height: 180))(),
                                unfocused: Label(
                                    font: LanguageDependable(.appFont(fSize: 16), .appFont(fSize: 16)),
                                    textColor: textColor
                                ),
                                focused: Label(
                                    font: LanguageDependable(.appFont(fSize: 16), .appFont(fSize: 16)),
                                    textColor: focusedTextColor
                                ),
                                borderWidth: SizeDependable<CGFloat>(2, 2, 4)(),
                                inactiveOpacity: 1,
                                imageIndicatorRadius: 32,
                                indicatorSize: CGSize(width: 196, height: 196),
                                topImageDistance: SizeDependable<CGFloat>(0, 0, 16)())
    }
    public static var regularProfileStyle: ToolbarItemStyle {
        let textColor: UIColor
        let focusedTextColor: UIColor
        if UIScreen.main.sizeType == .atv {
            textColor = UIColor.white.withAlphaComponent(0.5)
            focusedTextColor = UIColor.white
        } else {
            textColor = .gray
            focusedTextColor = .white
        }
        return ToolbarItemStyle(imageToTitleSpacing: SizeDependable<CGFloat>(6, 10, 10)(),
                                imageRadius: 16,
                                imageSize: SizeDependable<CGSize>(CGSize(width: 59, height: 59),
                                                                  CGSize(width: 76, height: 76),
                                                                  CGSize(width: 180, height: 180))(),
                                unfocused: Label(
                                    font: LanguageDependable(.appFont(fSize: 16), .appFont(fSize: 16)),
                                    textColor: textColor
                                ),
                                focused: Label(
                                    font: LanguageDependable(.appFont(fSize: 16), .appFont(fSize: 12)),
                                    textColor: focusedTextColor
                                ),
                                borderWidth: SizeDependable<CGFloat>(2, 2.8, 4)(),
                                inactiveOpacity: SizeDependable<CGFloat>(0.5, 0.5, 1)())
    }

    let unfocused: Label
    let focused: Label?
    let tintColor: UIColor?
    let imageToTitleSpacing: CGFloat
    let imageRadius: CGFloat
    let imageSize: CGSize?
    let verticalAlignment: UIControl.ContentVerticalAlignment?
    let horizontalAlignment: UIControl.ContentHorizontalAlignment?
    let borderWidth: CGFloat
    let borderColor: UIColor
    let inactiveOpacity: CGFloat
    let imageIndicatorRadius: CGFloat
    let indicatorSize: CGSize
    let topImageDistance: CGFloat

    init(
        imageToTitleSpacing: CGFloat = 6,
        imageRadius: CGFloat = 0,
        imageSize: CGSize? = nil,
        unfocused: Label = Label(),
        focused: Label? = nil,
        tintColor: UIColor? = UIColor.white,
        verticalAlignment: UIControl.ContentVerticalAlignment? = nil,
        horizontalAlignment: UIControl.ContentHorizontalAlignment? = nil,
        borderWidth: CGFloat = 0,
        borderColor: UIColor = .white,
        inactiveOpacity: CGFloat = 1,
        imageIndicatorRadius: CGFloat = 0,
        indicatorSize: CGSize = .zero,
        topImageDistance: CGFloat = 0
    ) {
        self.unfocused = unfocused
        self.focused = focused
        self.tintColor = tintColor
        self.imageToTitleSpacing = imageToTitleSpacing
        self.imageRadius = imageRadius
        self.imageSize = imageSize
        self.verticalAlignment = verticalAlignment
        self.horizontalAlignment = horizontalAlignment
        self.borderWidth = borderWidth
        self.borderColor = borderColor
        self.inactiveOpacity = inactiveOpacity
        self.imageIndicatorRadius = imageIndicatorRadius
        self.indicatorSize = indicatorSize
        self.topImageDistance = topImageDistance
    }

    func font(_ isFocused: Bool) -> LanguageDependable<UIFont> {
        isFocused ? focused?.font ?? unfocused.font : unfocused.font
    }

    func textColor(_ isFocused: Bool) -> UIColor {
        isFocused ? focused?.textColor ?? unfocused.textColor : unfocused.textColor
    }

    func paragraphStyle(_ isFocused: Bool) -> LanguageDependable<NSParagraphStyle> {
        isFocused ? focused?.paragraphStyle ?? unfocused.paragraphStyle : unfocused.paragraphStyle
    }

    func labelAttributes(_ isFocused: Bool, rtl: Bool) -> [NSAttributedString.Key: Any] {
        [
            .font: font(isFocused)(for: rtl),
            .foregroundColor: textColor(isFocused),
            .paragraphStyle: paragraphStyle(isFocused)(for: rtl)
        ]
    }

    func attributedLabelString(for string: String, focused isFocused: Bool) -> NSAttributedString {
        let isRTL = string.containsArabicCharacters()
        return NSAttributedString(string: string, attributes: labelAttributes(isFocused, rtl: isRTL))
    }
}
