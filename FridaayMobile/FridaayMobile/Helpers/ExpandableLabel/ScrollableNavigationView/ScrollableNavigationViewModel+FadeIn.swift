//  ScrollableNavigationViewModel+FadeIn.swift
//  Ishika iOS

import Foundation
import UIKit

enum FadeInGradientSide {
    case bothSides
    case leftSide
    case rightSide
    case none

    var colors: [CGColor] {
        switch self {
        case .none:
            return []
        case .bothSides:
            return [UIColor.black.withAlphaComponent(0).cgColor,
                    UIColor.black.cgColor,
                    UIColor.black.cgColor,
                    UIColor.black.withAlphaComponent(0).cgColor]
        case .leftSide:
            return [UIColor.black.withAlphaComponent(0).cgColor,
                    UIColor.black.cgColor,
                    UIColor.black.cgColor,
                    UIColor.black.cgColor]
        case .rightSide:
            return [UIColor.black.cgColor,
                    UIColor.black.cgColor,
                    UIColor.black.cgColor,
                    UIColor.black.withAlphaComponent(0).cgColor]
        }
    }
}

extension ScrollableNavigationViewModel {
    func setGradient(in collectionView: UICollectionView) {
        guard style.fadeInBlur.isEnabled else {
            setGradientWithColors(.none, in: collectionView)
            return
        }
        let newWidth = collectionView.contentSize.width
        let contentInsets = style.contentInsets
        let contentInsetsWidth = contentInsets.left + contentInsets.right
        guard newWidth > 0, collectionView.frame.width < newWidth + contentInsetsWidth else {
            setGradientWithColors(.none, in: collectionView)
            return
        }

        if collectionView.contentOffset.x == 0 {
            guard style.fadeInBlur.fadeSide == .bothSides ||
                    style.fadeInBlur.fadeSide == .rightSide else {
                setGradientWithColors(.none, in: collectionView)
                return
            }
            setGradientWithColors(.rightSide, in: collectionView)
        } else if collectionView.contentOffset.x >= (collectionView.contentSize.width - collectionView.frame.size.width) {
            setGradientWithColors(.leftSide, in: collectionView)
        } else {
            guard style.fadeInBlur.fadeSide == .bothSides ||
                    style.fadeInBlur.fadeSide == .rightSide else {
                setGradientWithColors(.leftSide, in: collectionView)
                return
            }
            setGradientWithColors(.bothSides, in: collectionView)
        }
    }

    private func setGradientWithColors(_ gradientColors: FadeInGradientSide, in collectionView: UICollectionView) {
        let colors = gradientColors.colors

        guard !colors.isEmpty else {
            gradientLayer = nil
            collectionView.superview?.layer.mask = nil
            return
        }
        if gradientLayer == nil {
            gradientLayer = CAGradientLayer()
            gradientLayer?.startPoint = CGPoint(x: 0.0, y: 0.5)
            gradientLayer?.endPoint = CGPoint(x: 1.0, y: 0.5)
            collectionView.superview?.layer.mask = gradientLayer
        }

        let fadePercentage = NSNumber(value: Float(style.fadeInBlur.fadeSize / collectionView.bounds.width))
        gradientLayer?.locations = [0.0, fadePercentage, NSNumber(value: 1.0 - fadePercentage.doubleValue), 1.0]

        gradientLayer?.colors = colors
        gradientLayer?.frame = collectionView.superview?.bounds ?? .zero
    }
}
