//  TagList.swift
//  //  MissionOTT
//
//  Created by Ishika Gupta on 02/03/2023.
//

import UIKit

final class TagList: UILabel {
    typealias ForcedAttributes = [String: [NSAttributedString.Key: Any]]
    enum Const {
        static let separatorIconSize = SizeDependable<CGSize>(.init(width: 6, height: 6),
                                                              .init(width: 6, height: 6),
                                                              .init(width: 10, height: 10))()
        static let separatorIconPadding = SizeDependable<UIEdgeInsets>(.init(top: 0, left: 6, bottom: 0, right: 6),
                                                                       .init(top: 0, left: 6, bottom: 0, right: 6),
                                                                       .init(top: 0, left: 12, bottom: 0, right: 12))()
    }

    enum SeparatorType {
        case circle, plus
        var image: UIImage {
            let image: UIImage

            switch self {
            case .circle:
                image = UIImage(systemName: "circle") ?? UIImage()//Asset.Assets.separatorIcon.image
            case .plus:
                image = UIImage(named: "separatorIconPlus") ?? UIImage()// Asset.Assets.separatorIconPlus.image
            }
            let rawImage = image.imageWithSize(Const.separatorIconSize)
            return rawImage.imageWithInsets(insets: Const.separatorIconPadding) ?? rawImage
        }
    }

    var tags: [MetadataTag] = [] {
        didSet { updateTags() }
    }

    var separatorColor: UIColor?

    var forcedAttributes: ForcedAttributes = [:]
    var separatorType: SeparatorType = .circle

    private lazy var separatorImage: UIImage = { separatorType.image }()

    private func updateTags() {
        attributedText = process(tags)
        setAccessibilityLabel(from: tags)
    }

    private func process(_ tags: [MetadataTag]) -> NSAttributedString {
       // let tags = LanguageManager.isRTLEnabled ? tags.reversed() : tags
        return tags.reduce(into: NSMutableAttributedString()) { result, tag in
            result.append(attributedString(for: tag))
        }
    }

    private func attributedString(for tag: MetadataTag) -> NSAttributedString {
        switch tag {
        case .text(let text):
            return .init(string: text, attributes: [
                .foregroundColor: textColor as Any,
                .font: font as Any
            ])
        case .separator:
            let separatorAttachment = imageAttachment(separatorImage)
            separatorAttachment.bounds = CGRect(x: 0,
                                                y: (self.font.capHeight - separatorImage.size.height).rounded() / 2,
                                                width: separatorImage.size.width,
                                                height: separatorImage.size.height)
            let attributedStringColor = NSMutableAttributedString(attachment: separatorAttachment)
            if let color = separatorColor {
                attributedStringColor.addAttributes([
                    .foregroundColor: color as Any
                ], range: NSRange(location: 0, length: 1))
            }
            return attributedStringColor
        case .image(let image):
            return .init(attachment: imageAttachment(image))
        case .colorImage(let image):
            return .init(attachment: imageAttachment(image, colored: true))
        case .length(let text):
            return attributedString(for: .text(text))
        case .empty:
            return .init()
        case .complex(let list):
            return process(list)
        case .forcing(let name, let tag):
            let string = attributedString(for: tag)
            guard let attributes = forcedAttributes[name] else {
                assertionFailure("Missing attributes for \(name)")
                return string
            }

            let attrString = NSMutableAttributedString(attributedString: string)
            attrString.addAttributes(attributes, range: NSRange(location: 0, length: attrString.length))
            return attrString
        }
    }

    private func imageAttachment(_ image: UIImage, colored: Bool = false) -> NSTextAttachment {
        let attachment = NSTextAttachment()
        attachment.image = colored ? image : image.withRenderingMode(.alwaysTemplate)
        return attachment
    }

    private func setAccessibilityLabel(from tags: [MetadataTag]) {
        //let tags = LanguageManager.isRTLEnabled ? tags.reversed() : tags

        accessibilityLabel = tags.reduce(into: String()) { result, tag in
            result.append(tag.labelString ?? "")
        }
    }
}
