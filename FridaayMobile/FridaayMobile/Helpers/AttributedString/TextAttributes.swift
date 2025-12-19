//  TextAttributes.swift
//  //  MissionOTT
//
//  Created by Ishika Gupta on 02/03/2023.
//

import UIKit
import Foundation

//https://developer.apple.com/library/archive/documentation/MacOSX/Conceptual/BPInternational/SupportingRight-To-LeftLanguages/SupportingRight-To-LeftLanguages.html#//apple_ref/doc/uid/10000171i-CH17-SW8 //swiftlint:disable:this line_length
public enum UnicodeLiteral: Character {
    case rightToLeftMark = "\u{200F}"
    case leftToRightMark = "\u{200E}"

    case leftToRightEmbedding = "\u{202A}"
    case rightToLeftEmbedding = "\u{202B}"
    case popDirectionalFormatting = "\u{200C}"
}

public struct TextAttributes {
    let font: UIFont
    let foregroundColor: UIColor
    let paragraphStyle: NSParagraphStyle
    let baselineOffset: Int

    public init(
        font: UIFont,
        foregroundColor: UIColor,
        baselineOffset: Int = 0,
        paragraphStyle: NSParagraphStyle = NSParagraphStyle()
    ) {
        self.font = font
        self.foregroundColor = foregroundColor
        self.paragraphStyle = paragraphStyle
        self.baselineOffset = baselineOffset
    }
}

extension TextAttributes {
    public var dictionary: [NSAttributedString.Key: Any] {
        [
            .font: font,
            .foregroundColor: foregroundColor,
            .paragraphStyle: paragraphStyle,
            .baselineOffset: baselineOffset
        ]
    }
}

extension TextAttributes {
    /// Thist style is only for testing purpose. You should define your own TextAttributes for specified task.
    public static var `default`: Self {
        TextAttributes(
            font: .appFont(fSize: 12),
            foregroundColor: .black
        )
    }
}
