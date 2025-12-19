//  UIView+LayoutKit.swift
//  Core iOS

import UIKit

public extension UIView {
    func pinEdges(to other: UIView, margins: UIEdgeInsets = .zero, priority: UILayoutPriority = .required) {
        [
            leadingAnchor.constraint(equalTo: other.leadingAnchor, constant: margins.left),
            trailingAnchor.constraint(equalTo: other.trailingAnchor, constant: -margins.right),
            topAnchor.constraint(equalTo: other.topAnchor, constant: margins.top),
            bottomAnchor.constraint(equalTo: other.bottomAnchor, constant: -margins.bottom)
        ]
        .map { constraint in
            constraint.priority = priority
            return constraint
        }
        .activate()
    }

    func pingEdgesLess(than other: UIView) {
        [
            leadingAnchor.constraint(greaterThanOrEqualTo: other.leadingAnchor),
            trailingAnchor.constraint(lessThanOrEqualTo: other.trailingAnchor),
            topAnchor.constraint(greaterThanOrEqualTo: other.topAnchor),
            bottomAnchor.constraint(lessThanOrEqualTo: other.bottomAnchor)
        ]
        .activate()
    }

    func pinEdges(to layoutGuide: UILayoutGuide, margins: UIEdgeInsets = .zero) {
        NSLayoutConstraint.activate(
            [
                leadingAnchor.constraint(equalTo: layoutGuide.leadingAnchor, constant: margins.left),
                trailingAnchor.constraint(equalTo: layoutGuide.trailingAnchor, constant: -margins.right),
                topAnchor.constraint(equalTo: layoutGuide.topAnchor, constant: margins.top),
                bottomAnchor.constraint(equalTo: layoutGuide.bottomAnchor, constant: -margins.bottom)
            ]
        )
    }

    func pinToBottomXCenter(of view: UIView) {
        NSLayoutConstraint.activate([
            self.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            self.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    func pinToTopXCenter(of view: UIView) {
        NSLayoutConstraint.activate([
           topAnchor.constraint(equalTo: view.topAnchor),
           centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    func pinHorizontalEdges(of view: UIView, priority: UILayoutPriority = .required) {
        let constraints = [
            leadingAnchor.constraint(equalTo: view.leadingAnchor),
            trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ]
        constraints.forEach { $0.priority = priority }
        constraints.activate()
    }

    func pinHorizontalEdgesLess(than view: UIView, priority: UILayoutPriority = .required) {
        let constraints = [
            leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor),
            trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor)
        ]
        constraints.forEach { $0.priority = priority }
        constraints.activate()
    }

    func pinToCenterWithFullWidthConstHeight(of view: UIView, multi: CGFloat) {
        NSLayoutConstraint.activate([
            self.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            self.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            self.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            self.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: multi)
        ])
    }

    func pinToCenter(of view: UIView) {
        NSLayoutConstraint.activate([
            self.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            self.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    func aspectRatio(width: CGFloat, height: CGFloat, priority: UILayoutPriority = .required) {
        let constraint = widthAnchor.constraint(equalTo: heightAnchor, multiplier: width / height)
        constraint.priority = priority
        constraint.isActive = true
    }

    func aspectRatio(_ ratio: CGSize, priority: UILayoutPriority = .required) {
        aspectRatio(width: ratio.width, height: ratio.height, priority: priority)
    }

    func pinToTopPortion(of view: UIView, portion: CGFloat) {
        NSLayoutConstraint.activate([
            self.topAnchor.constraint(equalTo: view.topAnchor),
            self.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            self.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            self.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: portion)
        ])
    }

    func pinToBottomPortion(of view: UIView, portion: CGFloat) {
        NSLayoutConstraint.activate([
            self.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            self.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            self.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            self.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: portion)
        ])
    }
}
