//  ExpandableLabel.swift
//  //  MissionOTT
//
//  Created by Ishika Gupta on 02/03/2023.
//
import UIKit

private typealias LineIndexTuple = (line: CTLine, index: Int)

final class ExpandableLabel: UILabel {
    private enum Constants {
        static let ellipsis = "..."
        static let lessSeparator = " "
    }

    lazy var collapsedAttributedLink: NSAttributedString = { NSAttributedString(string: "more", attributes: [.font: UIFont.appFont(fSize: 14) as Any , NSAttributedString.Key.foregroundColor: UIColor.white]) }()

    lazy var expandedAttributedLink: NSAttributedString = { NSAttributedString(string: "less", attributes: [.font: UIFont.appFont(fSize: 14) as Any , NSAttributedString.Key.foregroundColor: UIColor.white]) }()

    lazy var ellipsis: NSAttributedString = {
        NSAttributedString(string: Constants.ellipsis,
                           attributes: [.font: UIFont.appFont(fSize: 14),
                                        NSAttributedString.Key.foregroundColor:
                                           UIColor.white])
    }() {
        didSet {
            if !oldValue.isEqual(to: ellipsis) {
                updateText()
            }
        }
    }

    lazy var lessSeparator: NSAttributedString = {
        NSAttributedString(string: Constants.lessSeparator,
                           attributes: [.font: UIFont.appFont(fSize: 14),
                                        NSAttributedString.Key.foregroundColor:
                                           UIColor.white])
    }() {
        didSet {
            if !oldValue.isEqual(to: lessSeparator) {
                updateText()
            }
        }
    }

    weak var delegate: ExpandableLabelDelegate?

    private var collapsedNumberOfLines: NSInteger = 0
    private var expandedText: NSAttributedString?
    private var collapsedText: NSAttributedString?
    private var collapsedLinkTextRange: NSRange?
    private var expandedLinkTextRange: NSRange?

    var collapsed: Bool = true {
        didSet {
            super.numberOfLines = collapsed ? self.collapsedNumberOfLines : 0
            super.attributedText = collapsed ? self.collapsedText : self.expandedText
        }
    }

    override var text: String? {
        get {
            self.attributedText?.string
        }
        set {
            self.attributedText = newValue.map { NSAttributedString(string: $0, attributes: [.font: font as Any]) }
        }
    }

    override var attributedText: NSAttributedString? {
        get {
            super.attributedText
        }
        set {
            if let attributedText = newValue {
                self.collapsedText = getCollapsedText(for: attributedText, link: collapsedAttributedLink)
                self.expandedText = getExpandedText(for: attributedText, link: expandedAttributedLink)
                super.attributedText = collapsed ? collapsedText : expandedText
            } else {
                self.expandedText = nil
                self.collapsedText = nil
                super.attributedText = nil
            }
        }
    }

    /// Respected only for collapsed state. For expanded state numberOfLines is unlimited (0)
    override var numberOfLines: NSInteger {
        didSet {
            collapsedNumberOfLines = numberOfLines
        }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        viewSetup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        viewSetup()
    }

    private func viewSetup() {
        isUserInteractionEnabled = true
        lineBreakMode = .byClipping
        collapsedNumberOfLines = numberOfLines
    }

    private func updateText() {
        attributedText = collapsed ? expandedText : collapsedText
    }

    // MARK: - private

    private func getExpandedText(for text: NSAttributedString?,
                                  link: NSAttributedString
    ) -> NSAttributedString? {
        guard let text = text else { return nil }

        let expandedText = NSMutableAttributedString()
        expandedText.append(text)
        expandedText.append(lessSeparator)
        expandedText.append(link)
        expandedLinkTextRange = NSRange(location: expandedText.length - link.length, length: link.length)

        return expandedText
    }

    private func getCollapsedText(for text: NSAttributedString?,
                                  link: NSAttributedString
    ) -> NSAttributedString? {
        guard let text = text else { return nil }
        let lines = text.lines(for: frame.size.width)
        let lineCount = countLabelLines(text: text.string)
        guard collapsedNumberOfLines > 0 && collapsedNumberOfLines < lineCount else {
            return text
        }
        let lastLineIndex = collapsedNumberOfLines - 1
        let lastLineRef = lines[lastLineIndex]
        let modifiedLastLineText: NSAttributedString = textReplaceWordWithLink(lastLineRef, text: text, linkName: link)

        let collapsedLines = NSMutableAttributedString()
        for index in 0..<lastLineIndex {
            collapsedLines.append(text.attributedString(for: lines[index]))
        }
        collapsedLines.append(modifiedLastLineText)
        collapsedLinkTextRange = NSRange(location: collapsedLines.length - link.length, length: link.length)

        return collapsedLines
    }

    private func textReplaceWordWithLink(_ line: CTLine, text: NSAttributedString, linkName: NSAttributedString) -> NSAttributedString {
        let lineText = text.attributedString(for: line)
        var lineTextWithLink = lineText

        (lineText.string as NSString).enumerateSubstrings(
            in: NSRange(location: 0, length: lineText.length),
            options: [.byWords, .reverse]
        ) { _, subrange, _, stop in
            let lineTextWithLastWordRemoved = lineText.attributedSubstring(from: NSRange(location: 0, length: subrange.location + subrange.length))
            let lineTextWithAddedLink = NSMutableAttributedString(attributedString: lineTextWithLastWordRemoved)
            lineTextWithAddedLink.append(self.ellipsis)
            lineTextWithAddedLink.append(linkName)

            let fits = self.textFitsWidth(lineTextWithAddedLink)
            if fits {
                lineTextWithLink = lineTextWithAddedLink
                stop.pointee = true
            }
        }
        return lineTextWithLink
    }

    private func textFitsWidth(_ text: NSAttributedString) -> Bool {
        text.lines(for: frame.width).count == 1
    }

    private func countLabelLines(text: String) -> Int {
        layoutIfNeeded()
        let rect = CGSize(width: bounds.width, height: CGFloat.greatestFiniteMagnitude)
        let size = text.boundingRect(with: rect, options: .usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: font as Any], context: nil)

        return Int(ceil(CGFloat(size.height) / font.lineHeight))
    }

    // MARK: - Touches

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }

        if collapsed {
            if let range = self.collapsedLinkTextRange, check(touch: touch, isInRange: range) {
                collapsed = false
                delegate?.didExpandLabel(self)
            }

        } else {
            if let range = self.expandedLinkTextRange, check(touch: touch, isInRange: range) {
                collapsed = true
                delegate?.didCollapseLabel(self)
            }
        }
    }
}
