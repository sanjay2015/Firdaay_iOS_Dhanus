//
//  Toolbar.swift
//  Core iOS

import UIKit

final class Toolbar: UIStackView {

    private var style: ToolbarStyle!
    var configureForProfile: Bool? = false

    var items: [ToolbarItemViewModel] = [] {
        didSet {
            configure()
        }
    }

    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupView()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    private func setupView() {
        apply(style: ToolbarStyle.compactStyle)
    }

    func apply(style: ToolbarStyle, configureForProfile: Bool? = false) {
        self.style = style
        self.configureForProfile = configureForProfile
        spacing = style.interitemSpacing
    }

    private func configure() {
        removeArrangedSubviews()
        guard !items.isEmpty else {
            isHidden = true
            return
        }
        isHidden = false
        items.forEach { item in
            addButton(item)
        }
    }

    private func removeArrangedSubviews() {
        arrangedSubviews.forEach { $0.removeFromSuperview() }
    }

    private func addButton(_ item: ToolbarItemViewModel) {
        let button: ToolbarItem
        switch item.type {
        case .button:
            button = ToolbarItemButton()
        case .separator:
            button = ToolbarItemSeparator()
        }

        button.configure(viewModel: item, with: style.toolbarItemStyle)
        addArrangedSubview(button)
        [
            button.topAnchor.constraint(equalTo: topAnchor),
            button.bottomAnchor.constraint(equalTo: bottomAnchor)
        ].activate()

        if style.width > 0 {
            [button.widthAnchor.constraint(equalToConstant: style.width)].activate()
        }
        if style.height > 0 {
            [button.heightAnchor.constraint(equalToConstant: style.height)].activate()
        } else {
            [button.heightAnchor.constraint(equalTo: heightAnchor)].activate()
        }
    }
}
