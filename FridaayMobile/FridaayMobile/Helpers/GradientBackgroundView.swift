//
//  GradientBackgroundView.swift
//  UI iOS

import UIKit

public final class GradientBackgroundView: UIView {
    var gradientLayer: CAGradientLayer {
        guard let gradientLayer = layer as? CAGradientLayer else {
            fatalError("Cannot be cast layer to CAGradientLayer")
        }
        return gradientLayer
    }

    @IBInspectable public var startColor: UIColor? {
        didSet { gradientLayer.colors = cgColorGradient }
    }

    @IBInspectable public var secondColor: UIColor? {
        didSet { gradientLayer.colors = cgColorGradient }
    }

    @IBInspectable public var endColor: UIColor? {
        didSet { gradientLayer.colors = cgColorGradient }
    }

    @IBInspectable public var switchStartAndEndForRTL: Bool = false {
        didSet {
            if switchStartAndEndForRTL {
                gradientLayer.startPoint = endPoint
                gradientLayer.endPoint = startPoint
            } else {
                gradientLayer.startPoint = startPoint
                gradientLayer.endPoint = endPoint
            }
        }
    }

    @IBInspectable public var startPoint: CGPoint = CGPoint(x: 0.0, y: 0.0) {
        didSet {
            if switchStartAndEndForRTL {
                gradientLayer.endPoint = startPoint
            } else {
                gradientLayer.startPoint = startPoint
            }
        }
    }

    @IBInspectable public var endPoint: CGPoint = CGPoint(x: 1.0, y: 1.0) {
        didSet {
            if switchStartAndEndForRTL {
                gradientLayer.startPoint = endPoint
            } else {
                gradientLayer.endPoint = endPoint
            }
        }
    }

    override public class var layerClass: AnyClass {
        CAGradientLayer.classForCoder()
    }

}

public extension GradientBackgroundView {
    var cgColorGradient: [CGColor]? {
        guard let startColor = startColor, let endColor = endColor else {
            return nil
        }
        if let secondColor = secondColor {
            return [startColor.cgColor, secondColor.cgColor, endColor.cgColor]
        }
        return [startColor.cgColor, endColor.cgColor]
    }
}

struct GradientBackgroundViewConfiguration {
    let startColor: UIColor
    var secondColor: UIColor?
    let endColor: UIColor
    let startPoint: CGPoint
    let endPoint: CGPoint
}

struct GradientBackgroundViewExtendedConfiguration {
    let startPoint: CGPoint
    let endPoint: CGPoint
    let locations: [NSNumber]
    let colors: [CGColor]
    let switchStartAndEndForRTL: Bool
}

extension GradientBackgroundView {
    func apply(_ configuration: GradientBackgroundViewConfiguration) {
        self.startColor = configuration.startColor
        self.secondColor = configuration.secondColor
        self.endColor = configuration.endColor
        self.startPoint = configuration.startPoint
        self.endPoint = configuration.endPoint
    }

    func apply(_ extendedConfiguration: GradientBackgroundViewExtendedConfiguration) {
        startPoint = extendedConfiguration.startPoint
        endPoint = extendedConfiguration.endPoint
        gradientLayer.locations = extendedConfiguration.locations
        gradientLayer.colors = extendedConfiguration.colors
        switchStartAndEndForRTL = extendedConfiguration.switchStartAndEndForRTL
    }
}
