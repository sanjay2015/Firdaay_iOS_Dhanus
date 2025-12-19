import UIKit

class Label: UILabel{
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.noAutoConst()
        self.lineBreakMode = .byWordWrapping
        self.numberOfLines = 0
    }
    
    init(title: String, _ color: UIColor = .black,_ font: UIFont = .appFont(fSize: 16)) {
        super.init(frame: CGRect.zero)
        self.noAutoConst()
        self.lineBreakMode = .byWordWrapping
        self.numberOfLines = 0
        self.text = title
        self.font = font
        self.textColor = color
        self.textAlignment = .center
        
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}
public extension UILabel {
    func check(touch: UITouch, isInRange targetRange: NSRange) -> Bool {
        let touchPoint = touch.location(in: self)
        let index = characterIndex(at: touchPoint)
        return NSLocationInRange(index, targetRange)
    }

    private func characterIndex(at touchPoint: CGPoint) -> Int {
        guard let attributedString = attributedText,
              bounds.contains(touchPoint) else { return NSNotFound }

        let textRect = self.textRect(forBounds: bounds, limitedToNumberOfLines: numberOfLines)
        let centeredTextRect = textRect.offsetBy(dx: .zero, dy: (bounds.height - textRect.height) / 2.0)
        guard centeredTextRect.contains(touchPoint) else { return NSNotFound }

        var point = touchPoint
        // Offset tap coordinates by textRect origin to make them relative to the origin of frame
        point = CGPoint(x: point.x - centeredTextRect.origin.x, y: point.y - centeredTextRect.origin.y)
        // Convert tap coordinates (start at top left) to CT coordinates (start at bottom left)
        point = CGPoint(x: point.x, y: centeredTextRect.size.height - point.y)

        let framesetter = CTFramesetterCreateWithAttributedString(attributedString)
        let suggestedSize = CTFramesetterSuggestFrameSizeWithConstraints(
            framesetter,
            CFRangeMake(0, attributedString.length),
            nil,
            CGSize(width: centeredTextRect.width, height: CGFloat.greatestFiniteMagnitude),
            nil
        )

        let path = CGPath(rect: CGRect(x: 0, y: 0, width: suggestedSize.width, height: CGFloat(suggestedSize.height)), transform: nil)

        let frame = CTFramesetterCreateFrame(
            framesetter,
            CFRangeMake(0, attributedString.length),
            path,
            nil
        )
        let lines = CTFrameGetLines(frame)
        let linesCount = numberOfLines > 0 ? min(numberOfLines, CFArrayGetCount(lines)) : CFArrayGetCount(lines)
        guard linesCount > 0 else { return NSNotFound }

        var lineOrigins = [CGPoint](repeating: .zero, count: linesCount)
        CTFrameGetLineOrigins(frame, CFRangeMake(0, linesCount), &lineOrigins)

        for (idx, lineOrigin) in lineOrigins.enumerated() {
            var lineOrigin = lineOrigin
            let lineIndex = CFIndex(idx)
            let line = unsafeBitCast(CFArrayGetValueAtIndex(lines, lineIndex), to: CTLine.self)

            // Get bounding information of line
            var ascent: CGFloat = 0.0
            var descent: CGFloat = 0.0
            var leading: CGFloat = 0.0
            let width = CGFloat(CTLineGetTypographicBounds(line, &ascent, &descent, &leading))
            let yMin = CGFloat(floor(lineOrigin.y - descent))
            let yMax = CGFloat(ceil(lineOrigin.y + ascent))

            // Apply penOffset using flushFactor for horizontal alignment to set lineOrigin since this is the horizontal offset from drawFramesetter
            let flushFactor = flushFactorForTextAlignment(textAlignment: textAlignment)
            let penOffset = CGFloat(CTLineGetPenOffsetForFlush(line, flushFactor, Double(centeredTextRect.size.width)))
            lineOrigin.x = penOffset

            if point.y > yMax {
                return NSNotFound
            }

            if point.y >= yMin {
                if (lineOrigin.x...lineOrigin.x + width) ~= point.x {
                    // Convert CT coordinates to line-relative coordinates
                    let relativePoint = CGPoint(x: point.x - lineOrigin.x, y: point.y - lineOrigin.y)
                    return Int(CTLineGetStringIndexForPosition(line, relativePoint))
                }
            }
        }

        return NSNotFound
    }

    //swiftlint:disable switch_default_case
    private func flushFactorForTextAlignment(textAlignment: NSTextAlignment) -> CGFloat {
        switch textAlignment {
        case .center:
            return 0.5
        case .right:
            return 1.0
        case .left, .justified:
            return 0.0
        case .natural:
            switch effectiveUserInterfaceLayoutDirection {
            case .leftToRight:
                return 0.0
            case .rightToLeft:
                return 1.0
            @unknown default:
                assertionFailure("Unsupported effectiveUserInterfaceLayoutDirection")
                return 0.0
            }
        @unknown default:
            assertionFailure("Unsupported textAlignment type")
            return 0.0
        }
    }
    //swiftlint:enable switch_default_case
    func apply(_ textAttributes: TextAttributes) {
        textColor = textAttributes.foregroundColor
        font = textAttributes.font
    }
    func applyShaddow() {
        layer.shadowOffset = CGSize(width: 3, height: 3)
        layer.shadowOpacity = 0.8
        layer.shadowRadius = 2
        layer.shadowColor = UIColor.black.cgColor
    }
    
    func halfTextColorChange(fullText: String, changeText: String, color: UIColor) {
        let strNumber: NSString = fullText as NSString
        let range = (strNumber).range(of: changeText)
        let attribute = NSMutableAttributedString.init(string: fullText)
        attribute.addAttribute(NSAttributedString.Key.foregroundColor, value: color, range: range)
        self.attributedText = attribute
    }
}
