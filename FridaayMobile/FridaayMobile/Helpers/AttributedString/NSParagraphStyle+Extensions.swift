import UIKit

extension NSParagraphStyle {
    static func languageDepend() -> NSParagraphStyle {
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = .left
        return paragraphStyle
    }

    static func languageDependWith(lineHeight: CGFloat) -> NSParagraphStyle {
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = .left
        paragraphStyle.maximumLineHeight = lineHeight
        return paragraphStyle
    }

    static func lineHeight(maximum height: CGFloat) -> NSParagraphStyle {
        let pStyle = NSMutableParagraphStyle()
        pStyle.maximumLineHeight = height
        return pStyle
    }

    static func applying (modifier: (NSMutableParagraphStyle) -> Void) -> NSParagraphStyle {
        let pStyle = NSMutableParagraphStyle()
        modifier(pStyle)
        return pStyle
    }

    func applying (modifier: (NSMutableParagraphStyle) -> Void) -> NSParagraphStyle {
        let pStyle = NSMutableParagraphStyle()
        pStyle.setParagraphStyle(self)
        modifier(pStyle)
        return pStyle
    }
}
