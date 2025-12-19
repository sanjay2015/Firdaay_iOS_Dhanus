//  FocusAppearanceApplicator.swift
//  //  MissionOTT
//
//  Created by Ishika Gupta on 02/03/2023.
// tvOS

import UIKit

/// Implement this protocol when your appearance depends on focus state
protocol FocusStyleApplicable: UIView {
    func applyFocusedStyle()
    func applyNormalStyle()
}

extension FocusStyleApplicable {
    func applyCurrentFocusStyle(with coordinator: UIFocusAnimationCoordinator? = nil) {
        if let animationCoordinator = coordinator {
            animationCoordinator.addCoordinatedAnimations({
                UIView.animate(withDuration: UIView.inheritedAnimationDuration) { [weak self] in
                    guard let self = self else { return }
                    self.isFocused ? self.applyFocusedStyle() : self.applyNormalStyle()
                }
            },
            completion: nil
            )
        } else {
            isFocused ? applyFocusedStyle() : applyNormalStyle()
        }
    }
}
