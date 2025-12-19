import UIKit

struct UILabelStyle {
    let font: UIFont?
    let color: UIColor?
}

struct UILabelViewModel {
    let text: String?
    let attributedText: NSAttributedString?
    let isHidden: Bool
    let style: UILabelStyle?

    init(
        text: String? = nil,
        attributedText: NSAttributedString? = nil,
        isHidden: Bool = false,
        style: UILabelStyle? = nil
    ) {
        self.text = text
        self.attributedText = attributedText
        self.isHidden = isHidden
        self.style = style
    }
}

extension UILabel {
    func configure(viewModel: UILabelViewModel?) {
        guard let model = viewModel else {
            isHidden = true
            return
        }

        if let attrText = model.attributedText {
            attributedText = attrText
        } else {
            text = model.text
            if let style = viewModel?.style {
            applyStyle(style)
            }
        }

        isHidden = model.isHidden
    }

    func applyStyle(_ style: UILabelStyle) {
        if let newFont = style.font {
            font = newFont
        }
        if let newColor = style.color {
            textColor = newColor
        }
    }
}
