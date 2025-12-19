//
//  File.swift

import UIKit

class ImageView: UIImageView {

    override init(frame: CGRect) {
        super.init(frame: frame)
        self.setupViews()
    }
    
    override init(image: UIImage?) {
        super.init(image: image)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    func setupViews(){
        self.contentMode = .scaleAspectFill
        self.noAutoConst()
    }
    
}

extension UIImage {
    var fixedScaleImage: UIImage? {
        let currentScale = UIScreen.main.scale
        guard currentScale != scale else {
            return self
        }
        guard let cgImage = cgImage else {
            print("cgImage doesn't exists. Unable to fix scale")
            return nil
        }
        return UIImage(cgImage: cgImage, scale: currentScale, orientation: imageOrientation)
    }
    convenience init?(color: UIColor) {
        let size = CGSize(width: 1.0, height: 1.0)
        let rect = CGRect(origin: .zero, size: size)
        let renderer = UIGraphicsImageRenderer(size: size)
        let image = renderer.image { context in
            color.setFill()
            context.fill(rect)
        }
        guard let cgImage = image.cgImage?.cropping(to: rect) else { return nil }
        self.init(cgImage: cgImage)
    }

    func imageWithAlpha(_ alpha: CGFloat?) -> UIImage {
        guard let alpha = alpha,
              alpha < 1 else {
            return self
        }
        let renderer = UIGraphicsImageRenderer(size: size)
        return renderer.image { _ in
            self.draw(at: .zero, blendMode: .normal, alpha: alpha)
        }
    }
    func imageWithSize(_ size: CGSize, cornerRadius: CGFloat = 0, scaleAspectFill: Bool = false) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: size)
        lazy var scale: CGFloat = { return max(size.width / self.size.width, size.height / self.size.height) }()
        let width: CGFloat = scaleAspectFill ? self.size.width * scale : size.width
        let height: CGFloat = scaleAspectFill ? self.size.height * scale : size.height
        let rect = CGRect(x: (size.width - width) / 2.0, y: (size.height - height) / 2.0, width: width, height: height)

        return renderer.image { _ in
            let destinationRect = CGRect(origin: .zero, size: size)
            UIBezierPath(roundedRect: destinationRect, cornerRadius: cornerRadius).addClip()
            self.draw(in: rect)
        }
    }
}
extension UIImage {
    func usingAverageColor(_ completion: @escaping (UIColor) -> Void) {
        DispatchQueue.global(qos: .userInteractive).async { [weak self] in
            guard let color = self?.averageColor else { return }
            DispatchQueue.main.async {
                completion(color)
            }
        }
    }

    var averageColor: UIColor? {
        guard let inputImage = CIImage(image: self) else { return nil }
        let extentVector = CIVector(x: inputImage.extent.origin.x,
                                    y: inputImage.extent.origin.y,
                                    z: inputImage.extent.size.width,
                                    w: inputImage.extent.size.height)

        guard let filter = CIFilter(name: "CIAreaAverage",
                                    parameters: [kCIInputImageKey: inputImage,
                                                 kCIInputExtentKey: extentVector]) else { return nil }
        guard let outputImage = filter.outputImage else { return nil }

        var bitmap = [UInt8](repeating: 0, count: 4)
        let context = CIContext()
        context.render(outputImage,
                       toBitmap: &bitmap,
                       rowBytes: 4,
                       bounds: CGRect(x: 0, y: 0, width: 1, height: 1),
                       format: .RGBA8,
                       colorSpace: nil)

        return UIColor(red: CGFloat(bitmap[0]) / 255,
                       green: CGFloat(bitmap[1]) / 255,
                       blue: CGFloat(bitmap[2]) / 255,
                       alpha: CGFloat(bitmap[3]) / 255)
    }

    static func gradientImage(rect: CGRect, colors: [CGColor]) -> UIImage {
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = rect
        gradientLayer.colors = colors

        gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 0.5)

        return UIGraphicsImageRenderer(bounds: rect).image { ctx in
            gradientLayer.render(in: ctx.cgContext)
        }
    }
}
extension UIImage {
  convenience init?(url: URL?) {
    guard let url = url else { return nil }
            
    do {
      self.init(data: try Data(contentsOf: url))
    } catch {
      print("Cannot load image from url: \(url) with error: \(error)")
      return nil
    }
  }
    func imageWithInsets(insets: UIEdgeInsets) -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(
            CGSize(width: self.size.width + insets.left + insets.right,
                   height: self.size.height + insets.top + insets.bottom),
            false, self.scale)

        UIGraphicsGetCurrentContext()
        let origin = CGPoint(x: insets.left, y: insets.top)
        self.draw(at: origin)
        let imageWithInsets = UIGraphicsGetImageFromCurrentImageContext()

        UIGraphicsEndImageContext()
        return imageWithInsets
    }
}
