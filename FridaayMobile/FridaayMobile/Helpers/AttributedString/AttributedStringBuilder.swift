import Foundation
import UIKit

public final class AttributedStringBuilder {
    private var attrString = NSMutableAttributedString()
    private var reversedOrder: Bool = false
    private var attributes: TextAttributes?

    public init() { }

    public func reset() {
        attrString = NSMutableAttributedString()
    }

    public func append(_ text: String) -> AttributedStringBuilder {
        let postfix = NSAttributedString(string: text, attributes: attributes?.dictionary)
        reversedOrder ? attrString.insert(postfix, at: 0) : attrString.append(postfix)
        return self
    }

    public func append(_ text: String, with url: URL?) -> AttributedStringBuilder {
        guard let url = url else {
            return append(text)
        }
        var attributesDict = attributes?.dictionary ?? [NSAttributedString.Key: Any]()
        attributesDict[.link] = url
        let postfix = NSAttributedString(string: text, attributes: attributesDict)
        reversedOrder ? attrString.insert(postfix, at: 0) : attrString.append(postfix)
        return self
    }

    public func append(_ text: String, with url: String) -> AttributedStringBuilder {
        var attributesDict = attributes?.dictionary ?? [NSAttributedString.Key: Any]()
        attributesDict[.link] = url
        attributesDict[.underlineStyle] = NSUnderlineStyle.single.rawValue
        let postfix = NSAttributedString(string: text, attributes: attributesDict)
        reversedOrder ? attrString.insert(postfix, at: 0) : attrString.append(postfix)
        return self
    }

    public func startWithDirectionLiteral(for enabledRTL: Bool) -> AttributedStringBuilder {
        let prefix = String(enabledRTL ? UnicodeLiteral.rightToLeftMark.rawValue : UnicodeLiteral.leftToRightMark.rawValue)
        attrString.insert(NSAttributedString(string: prefix), at: 0)
        return self
    }

    public func set(reversedOrder: Bool) -> AttributedStringBuilder {
        self.reversedOrder = reversedOrder
        return self
    }

    public func set(textAttributes: TextAttributes) -> AttributedStringBuilder {
        attributes = textAttributes
        return self
    }

    public func result() -> NSAttributedString {
        NSAttributedString(attributedString: attrString)
    }

    public func appendEmbedded(_ text: String) -> AttributedStringBuilder {
        var attributesDict = attributes?.dictionary ?? [NSAttributedString.Key: Any]()
        let writingDirection = NSNumber(value: NSWritingDirectionFormatType.embedding.rawValue)
        attributesDict[.writingDirection] = [writingDirection]
        let postfix = NSAttributedString(string: text, attributes: attributesDict)
        reversedOrder ? attrString.insert(postfix, at: 0) : attrString.append(postfix)
        return self
    }
}
