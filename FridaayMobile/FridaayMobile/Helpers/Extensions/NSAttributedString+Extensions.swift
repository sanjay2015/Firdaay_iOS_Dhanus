import CoreGraphics
import CoreText
import Foundation
import UIKit

public extension NSAttributedString {
    convenience init(string: String, attributes: TextAttributes) {
        self.init(string: string, attributes: attributes.dictionary)
    }

    func lines(for width: CGFloat) -> [CTLine] {
        let rect = CGRect(
            origin: .zero,
            size: CGSize(width: width, height: .greatestFiniteMagnitude)
        )
        let path = UIBezierPath(rect: rect)
        let frameSetterRef: CTFramesetter = CTFramesetterCreateWithAttributedString(self as CFAttributedString)
        let frameRef: CTFrame = CTFramesetterCreateFrame(
            frameSetterRef,
            CFRange(location: .zero, length: length),
            path.cgPath,
            nil
        )

        guard let lines: [CTLine] = CTFrameGetLines(frameRef) as? [CTLine] else {
            fatalError("Expected array of 'CTLine'")
        }
        return lines
    }

    func boundingRect(for width: CGFloat) -> CGRect {
        boundingRect(
            with: CGSize(
                width: width,
                height: .greatestFiniteMagnitude
            ),
            options: [.usesLineFragmentOrigin],
            context: nil
        )
    }

    func attributedString(for lineRef: CTLine) -> NSAttributedString {
        let lineRangeRef: CFRange = CTLineGetStringRange(lineRef)
        let range: NSRange = NSRange(location: lineRangeRef.location, length: lineRangeRef.length)
        return attributedSubstring(from: range)
    }

    func attributedStringReplacingMarkers(_ marker: StringMarkers, with attrs: TextAttributes) -> NSAttributedString {
        guard let ranges = self.string.rangesToMark(with: marker) else {
            return self
        }

        let mutableAttributedString = NSMutableAttributedString(attributedString: self)

        ranges.forEach { range in
            let nsRange = NSRange(range, in: self.string)
            mutableAttributedString.addAttributes(attrs.dictionary, range: nsRange)
        }

        mutableAttributedString.mutableString.replaceOccurrences(of: marker.rawValue,
                                                                 with: "",
                                                                 options: .literal,
                                                                 range: NSRange(location: 0, length: mutableAttributedString.length))

        return NSAttributedString(attributedString: mutableAttributedString)
    }

    func attributedStringReplacingOccurrences(of marker: String, with attrString: NSAttributedString) -> NSAttributedString {
        guard let range = self.string.range(of: marker) else { return self }

        let mutableAttributedString = NSMutableAttributedString(attributedString: self)
        let nsRange = NSRange(range, in: self.string)
        mutableAttributedString.replaceCharacters(in: nsRange, with: attrString)

        return mutableAttributedString
    }
}
