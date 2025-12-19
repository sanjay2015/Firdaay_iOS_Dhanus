//import CoreGraphics
//import Foundation
//
///**
// Instance of this class creates query url for images
// */
//public class IMQueryBuilder {
//    fileprivate enum QueryComponent {
//        case resize(Int)
//        case blur(Int)
//        case aspectCrop(width: Int, height: Int, xPosition: CGFloat? = nil, yPosition: CGFloat? = nil)
//    }
//
//    private var urlComponents: URLComponents?
//    private var imQuery: [QueryComponent]
//
//    public init(baseUrl: String) {
//        self.urlComponents = URLComponents(string: baseUrl)
//        imQuery = []
//
//        assert(urlComponents != nil, "Provided base url is invalid")
//    }
//
//    @discardableResult public func addQueryParam(width: Int) -> Self {
//        guard width > 0 else { return self }
//        imQuery.append(.resize(width))
//        return self
//    }
//
//    /**
//     - Parameters:
//        - cropWidth: width given for aspect reason, should be different than 0
//        - cropHeight: height given for aspect reason, should be different than 0
//                                by GW, but the other conditions allows finish transaction (please take a look at silentValidation)
//        - xPosition: range <0; 1>
//        - yPosition: range<0; 1>
//     */
//    @discardableResult public func addAspectCrop(
//        cropWidth: Int,
//        cropHeight: Int,
//        xPosition: CGFloat? = nil,
//        yPosition: CGFloat? = nil
//    ) -> Self {
//        guard cropWidth > 0 && cropHeight > 0 else { return self }
//        imQuery.append(.aspectCrop(width: cropWidth, height: cropHeight, xPosition: xPosition, yPosition: yPosition))
//        return self
//    }
//
//    @discardableResult public func addQueryParam(blur: Int) -> Self {
//        guard blur > 0 else { return self }
//        imQuery.append(.blur(blur))
//        return self
//    }
//
//    public func result() -> URL? {
//        let params = imQuery
//            .map(String.init)
//            .filter { !$0.isEmpty }
//            .joined(separator: ";")
//
//        if !params.isEmpty {
//            urlComponents?.percentEncodedQueryItems = [URLQueryItem(name: "im", value: params)]
//        }
//
//        let url = urlComponents?.url
//        assert(url != nil, "Cannot create url for given parameters and base address")
//        return url
//    }
//}
//
//public extension IMQueryBuilder {
//    /**
//     Convenient method creates request url for images
//     */
//    static func createUrlFor(
//        baseUrl: String,
//        imageWidth: Int? = nil,
//        blur: Int? = nil
//    ) -> URL? {
//        let builder = IMQueryBuilder(baseUrl: baseUrl)
//        if let imageWidth = imageWidth {
//            builder.addQueryParam(width: imageWidth)
//        }
//        if let blur = blur {
//            builder.addQueryParam(blur: blur)
//        }
//        return builder.result()
//    }
//}

//extension IMQueryBuilder.QueryComponent: CustomStringConvertible {
//    var description: String {
//        switch self {
//        case .resize(let width):
//            return "Resize=(\(width))"
//        case .blur(let blur):
//            return "Blur=\(blur)"
//        case .aspectCrop(width: let width, height: let height, xPosition: let xPosition, yPosition: let yPosition):
//            return [
//                "AspectCrop=(\(width),\(height))",
//                xPosition.flatMap { "xPosition=\($0)" },
//                yPosition.flatMap { "yPosition=\($0)" }
//            ]
//                .compactMap(\.self)
//                .joined(separator: ",")
//        }
//    }
//}
