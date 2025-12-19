//
//  ToolbarItem.swift
//  UI iOS


import Foundation
import Kingfisher
import UIKit

protocol ToolbarItem: UIView {
    func configure(viewModel: ToolbarItemViewModel?, with style: ToolbarItemStyle)
}

public final class ToolbarItemButton: UIButton {
    private var viewModel: ToolbarItemViewModel?
    private var imageToTitleSpacing: CGFloat = 0
    private var style: ToolbarItemStyle?
    private var frameLayer: CALayer?

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupView()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    private func setupView() {
        self.contentHorizontalAlignment = .leading
        addTarget(self, action: #selector(activateAction), for: [.primaryActionTriggered])
        apply(style: ToolbarItemStyle())
    }

    @objc
    private func activateAction() {
        viewModel?.action?(self)
    }

    private func setImageFrom(image: UIImage, destinationSize: CGSize? = nil) {
        let imageAlpha = viewModel?.isActive ?? false ? 1.0 : style?.inactiveOpacity ?? 1.0
        if let imageSize = destinationSize {
            setImage(image.imageWithSize(imageSize).imageWithAlpha(imageAlpha), for: .normal)
        } else {
            setImage(image.imageWithAlpha(imageAlpha), for: .normal)
        }
    }

    private func setImageFrom(url: URL, withPlaceholder placeholder: UIImage?, destinationSize: CGSize?) {
        let imageAlpha = viewModel?.isActive ?? false ? 1.0 : style?.inactiveOpacity ?? 1.0
        var placeholderImage = placeholder?.imageWithAlpha(imageAlpha)
        if let size = destinationSize,
           let placeholder = placeholder {
            placeholderImage = placeholder.imageWithSize(size)
        }
//        kf.setImage(with: url,
//                    for: .normal,
//                    placeholder: placeholderImage) { [weak self] image in
//            guard let image = image.fixedScaleImage else {
//                return
//            }
//            self?.setImageFrom(image: image)
//        }
        
        guard let image = placeholderImage else {
            return
        }
        self.setImageFrom(image: image)
    }

    public func clearViewModel() {
        viewModel = nil
    }

    private func apply(style: ToolbarItemStyle) {
        imageToTitleSpacing = style.imageToTitleSpacing
        let focused = isFocused || (viewModel?.isActive ?? false)
        let attributed = style.attributedLabelString(for: viewModel?.title ?? "", focused: focused)
        setAttributedTitle(attributed, for: .normal)
        tintColor = style.tintColor
        imageView?.layer.cornerRadius = style.imageRadius
    }

    private func alignTextUnderImage() {
        guard let image = imageView?.image,
              let label = titleLabel,
              let title = label.text,
              let font = label.font else {
            return
        }

        let titleSize = title.size(withAttributes: [NSAttributedString.Key.font: font ])
        let imageTopEdgeInset = -(frame.height - image.size.height) + (style?.topImageDistance ?? 0)
        let imageEdgeInset = (frame.width - image.size.width) / 2
        let titleEdgeInset = (frame.width - titleSize.width) / 2 - image.size.width

        //swiftlint:disable switch_default_case
        switch effectiveUserInterfaceLayoutDirection {
        case .leftToRight:
            titleEdgeInsets = UIEdgeInsets(top: imageToTitleSpacing, left: titleEdgeInset, bottom: -image.size.height, right: 0.0)
            imageEdgeInsets = UIEdgeInsets(top: imageTopEdgeInset, left: imageEdgeInset, bottom: 0.0, right: -titleSize.width)
        case .rightToLeft:
            titleEdgeInsets = UIEdgeInsets(top: imageToTitleSpacing, left: 0.0, bottom: -image.size.height, right: titleEdgeInset)
            imageEdgeInsets = UIEdgeInsets(top: imageTopEdgeInset, left: -titleSize.width, bottom: 0.0, right: imageEdgeInset)
        @unknown default:
            assertionFailure("Unsupported effectiveUserInterfaceLayoutDirection")
        }
        //swiftlint:enable switch_default_case
    }

    override public func layoutSubviews() {
        super.layoutSubviews()
        alignTextUnderImage()
        if let style = style {
            apply(style: style)
        }
    }

    override public func didUpdateFocus(in context: UIFocusUpdateContext, with coordinator: UIFocusAnimationCoordinator) {
        super.didUpdateFocus(in: context, with: coordinator)
        if self === context.previouslyFocusedView {
            applyCurrentFocusStyle()
        } else if self === context.nextFocusedView {
            applyCurrentFocusStyle()
        }
    }
}

extension ToolbarItemButton: ToolbarItem {
    func configure(viewModel: ToolbarItemViewModel?, with style: ToolbarItemStyle) {
        self.viewModel = viewModel
        self.style = style
        if sizeType == .atv {
            frameLayer = CALayer()
            frameLayer?.frame = CGRect(x: 0, y: 0, width: style.indicatorSize.width, height: style.indicatorSize.height)
            layer.addSublayer(frameLayer ?? CALayer())
        }
        if viewModel?.isActive ?? false {
            applyFocusedStyle()
        } else {
            applyNormalStyle()
        }
        contentHorizontalAlignment = style.horizontalAlignment ?? contentHorizontalAlignment
        contentVerticalAlignment = style.verticalAlignment ?? contentVerticalAlignment
        if let icon = viewModel?.icon {
            setImageFrom(image: icon, destinationSize: style.imageSize)
        }
        titleLabel?.lineBreakMode = .byTruncatingTail
        //set(accessibilityIdentificator: viewModel?.accessibilityIdentificator, viewModel?.accAdditionalInfo)
        apply(style: style)
    }
}

extension ToolbarItemButton {
    var anchorForPopover: AnchorForPopover {
        AnchorForPopover(
            sourceView: self,
            sourceRect: imageView?.frame
        )
    }
}

extension ToolbarItemButton: FocusStyleApplicable {

    func applyFocusedStyle() {
        if sizeType == .atv {
            frameLayer?.cornerRadius = style?.imageIndicatorRadius ?? 0
            frameLayer?.borderWidth = style?.borderWidth ?? 0
            frameLayer?.borderColor = style?.borderColor.cgColor
        } else {
            imageView?.layer.borderWidth = style?.borderWidth ?? 0
            imageView?.layer.borderColor = style?.borderColor.cgColor
        }

        let title = viewModel?.title ?? ""
        let attributed = style?.attributedLabelString(for: title, focused: true) ?? NSAttributedString(string: title)
        setAttributedTitle(attributed, for: .normal)

        viewModel?.isActive = true
    }

    func applyNormalStyle() {
        imageView?.layer.borderColor = UIColor.clear.cgColor
        frameLayer?.borderColor = UIColor.clear.cgColor

        let title = viewModel?.title ?? ""
        let attributed = style?.attributedLabelString(for: title, focused: false) ?? NSAttributedString(string: title)
        setAttributedTitle(attributed, for: .normal)

        viewModel?.isActive = false
    }
}

final class ToolbarItemSeparator: UILabel, ToolbarItem {
    private var viewModel: ToolbarItemViewModel?
    private var style: ToolbarItemStyle?

    override var intrinsicContentSize: CGSize {
        viewModel?.title.size(withAttributes: style?.unfocused.textAttributes.dictionary) ?? .zero
    }

    func configure(viewModel: ToolbarItemViewModel?, with style: ToolbarItemStyle) {
        self.viewModel = viewModel
        self.style = style

        lineBreakMode = .byTruncatingTail
        apply(style: style)
    }

    private func apply(style: ToolbarItemStyle) {
        let attributed = style.attributedLabelString(for: viewModel?.title ?? "", focused: isFocused)
        attributedText = attributed
        tintColor = style.tintColor
    }
}
