//
//  ToolbarItemViewModel.swift
//  UI iOS

import UIKit

struct ToolbarItemViewModel {
    enum ItemType {
        case button
        case separator
    }

    let title: String
    let icon: UIImage?
    let iconURL: String?
    let placeholder: UIImage?
    let action: ((ToolbarItemButton) -> Void)?
    let accAdditionalInfo: String?
    var isActive: Bool
    let type: ItemType

    init(
        title: String,
        icon: UIImage? = nil,
        iconURL: String? = nil,
        placeholder: UIImage? = nil,
        accAdditionalInfo: String? = nil,
        isActive: Bool = false,
        action: ((ToolbarItemButton) -> Void)? = nil,
        type: ItemType = .button
    ) {
        self.title = title
        self.icon = icon
        self.iconURL = iconURL
        self.placeholder = placeholder
        self.action = action
        self.accAdditionalInfo = accAdditionalInfo
        self.isActive = isActive
        self.type = type
    }

    static func separator(title: String) -> ToolbarItemViewModel {
        ToolbarItemViewModel(title: title, type: .separator)
    }
}
