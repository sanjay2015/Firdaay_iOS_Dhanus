//
//  SecureView.swift
//  FridaayMobile
//
//  Created by Inovatrik on 10/05/24.
//

import Foundation
import UIKit
class SecureView : UIView {
    override init(frame: CGRect) {
            super.init(frame: .zero)
            self.translatesAutoresizingMaskIntoConstraints = false
        }
        
        required init?(coder: NSCoder) {
            fatalError("init(coder:)has not been implemented")
        }
        
        weak var secureContainer: UIView? {
            let secureView = self.subviews.filter({ subview in
                type(of: subview).description().contains("CanvasView")
            }).first
            secureView?.translatesAutoresizingMaskIntoConstraints = false
            secureView?.isUserInteractionEnabled = true //To enable child view's userInteraction in iOS 13
            return secureView
        }
        
        override var canBecomeFirstResponder: Bool {false}
        override func becomeFirstResponder() -> Bool {false}
    
}
extension UIView {
    
    func pin(_ type: NSLayoutConstraint.Attribute) {
    translatesAutoresizingMaskIntoConstraints = false
//    let constraint = NSLayoutConstraint(item: self, attribute: type,
//                                        relatedBy: .equal,
//                                        toItem: superview, attribute: type,
//                                        multiplier: 1, constant: 0)
//
//    constraint.priority = UILayoutPriority.init(999)
//    constraint.isActive = true
}
    
    func pinEdges() {
        pin(.top)
        pin(.bottom)
        pin(.leading)
        pin(.trailing)
    }
}
