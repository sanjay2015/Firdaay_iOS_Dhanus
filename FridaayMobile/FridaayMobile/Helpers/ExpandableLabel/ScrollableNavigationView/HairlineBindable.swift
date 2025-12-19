//
//  HairlineBindable.swift
//  Ishika

import UIKit

public protocol HairlineBindable: UIView {
    func addHairline(color: UIColor, thickness: CGFloat, putInBackground: Bool)
    func addHairline()
    func removeHairline()
}

final class Hairline: UIView {
    var shadowColor: UIColor? {
        get {
            backgroundColor
        }
        set {
            backgroundColor = newValue
        }
    }

    var thickness: CGFloat = 0 {
        didSet {
            if thicknessContraints == nil {
                thicknessContraints = heightAnchor.constraint(equalToConstant: thickness)
                thicknessContraints?.isActive = true
            }

            thicknessContraints?.constant = thickness
        }
    }

    var thicknessContraints: NSLayoutConstraint?
}

public extension HairlineBindable {
    func addHairline() {
        addHairline(color: UIColor.white.withAlphaComponent(0.2), thickness: 0.5, putInBackground: false)
    }

    internal var hairlineView: Hairline? {
        viewWithTag(ViewTags.hairlineTag.rawValue) as? Hairline
    }

    func addHairline(color: UIColor, thickness: CGFloat, putInBackground: Bool = false) {
        let hairline: Hairline
        if let hairlineView = hairlineView {
            hairline = hairlineView
        } else {
            hairline = Hairline()
            hairline.tag = ViewTags.hairlineTag.rawValue
            addSubview(hairline)
            hairline.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate(
                [
                    hairline.leadingAnchor.constraint(equalTo: leadingAnchor),
                    hairline.trailingAnchor.constraint(equalTo: trailingAnchor),
                    hairline.bottomAnchor.constraint(equalTo: bottomAnchor)
                ]
            )
            if putInBackground {
                sendSubviewToBack(hairline)
            }
        }

        hairline.backgroundColor = color
        hairline.thickness = thickness
    }

    func removeHairline() {
        if let hairlineView = viewWithTag(ViewTags.hairlineTag.rawValue) {
            hairlineView.removeFromSuperview()
        }
    }

}
