//  ToolbarStyle.swift
//  //  MissionOTT
//
//  Created by Ishika Gupta on 02/03/2023.
//

import Foundation
import UIKit

public struct ToolbarStyle {
    public static let compactStyle = ToolbarStyle()
    public static let compactSelectionProfileStyle = ToolbarStyle(toolbarItemStyle: .compactSelectionProfileStyle,
                                                                  width: SizeDependable<CGFloat>(100, 100, 196)(),
                                                                  height: SizeDependable<CGFloat>(130, 130, 237)(),
                                                                  interitemSpacing: SizeDependable<CGFloat>(40, 40, 40)(),
                                                                  imageToTitleSpacing: SizeDependable<CGFloat>(6, 6, 20)())
    public static let regularProfileStyle = ToolbarStyle(toolbarItemStyle: .regularProfileStyle,
                                                         width: SizeDependable<CGFloat>(59, 76, 180)(),
                                                         height: SizeDependable<CGFloat>(81, 100, 237)(),
                                                         interitemSpacing: SizeDependable<CGFloat>(14, 30, 40)(),
                                                         imageToTitleSpacing: SizeDependable<CGFloat>(6, 10, 20)())

    let toolbarItemStyle: ToolbarItemStyle
    let width: CGFloat
    let height: CGFloat
    let interitemSpacing: CGFloat
    let imageToTitleSpacing: CGFloat

    init(toolbarItemStyle: ToolbarItemStyle = ToolbarItemStyle.compactStyle,
         width: CGFloat = 85,
         height: CGFloat = 46,
         interitemSpacing: CGFloat = 20,
         imageToTitleSpacing: CGFloat = 6) {
        self.toolbarItemStyle = toolbarItemStyle
        self.width = width
        self.height = height
        self.interitemSpacing = interitemSpacing
        self.imageToTitleSpacing = imageToTitleSpacing
    }
}
