//
//  ViewNibLoadable.swift
//  UI

import UIKit

public protocol ViewNibLoadable: UIView, NibLoadable {
    /*
     * This property is only to keep view loaded from xib.
     * Just define it, do not use it!.
     */
    var contentView: UIView! { get set }

    /*
     * This function should be called from "init?(coder aDecoder: NSCoder)" and "init(frame: CGRect)"
     */
    func xibSetup(bundle: Bundle?)
}

public extension ViewNibLoadable {
    func xibSetup(bundle: Bundle? = nil) {
        let view = loadViewFromNib(bundle: bundle)
        view.frame = self.bounds
        view.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(view)
        view.pinEdges(to: self)
        contentView = view
    }
}
