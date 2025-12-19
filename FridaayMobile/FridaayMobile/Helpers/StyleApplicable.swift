//  UICollectionView+Style.swift
//  UI

import UIKit

/// Style definition should implement this protocol
public protocol AnyStyle { }

/// Instance which can be styled should implement this protocol
public protocol StyleApplicable {
    associatedtype Style: AnyStyle
    func apply(style: Style)
}
