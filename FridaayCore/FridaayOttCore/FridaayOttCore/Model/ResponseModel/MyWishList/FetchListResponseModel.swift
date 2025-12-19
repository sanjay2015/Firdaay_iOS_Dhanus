//
//  FetchListResponseModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 21/09/23.
//


import Foundation

// MARK: - FetchListResponseModelElement
public class FetchListResponseModelElement: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    let userID: String?
    let videoID: VideoID?
    let subVideoID, videoCategory, viewerID, videoType: String?
    let isWishlist: Bool?
    let createdAt, updatedAt, id: String?

    enum CodingKeys: String, CodingKey {
        case userID = "user_id"
        case videoID = "video_id"
        case subVideoID = "sub_video_id"
        case videoCategory = "video_category"
        case viewerID = "viewer_id"
        case videoType = "video_type"
        case isWishlist = "is_wishlist"
        case createdAt, updatedAt, id
    }

  public  init(userID: String?, videoID: VideoID?, subVideoID: String?, videoCategory: String?, viewerID: String?, videoType: String?, isWishlist: Bool?, createdAt: String?, updatedAt: String?, id: String?) {
        self.userID = userID
        self.videoID = videoID
        self.subVideoID = subVideoID
        self.videoCategory = videoCategory
        self.viewerID = viewerID
        self.videoType = videoType
        self.isWishlist = isWishlist
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.id = id
    }
}

// MARK: - VideoID
public class VideoID: Codable {
    let bannerImage: [MyWishListJSONAny]?
    let title, description, releaseDate, publishedDate: String?
    let genres, rating, casts, studio: String?
    let countryOfOrigin, audioLanguage, maturityRating, videoType: String?
    let subtitle: [MyWishListJSONAny]?
    let category: String?
    let trendingNow, displayInHome, displayInBanner, videoUploaded: Bool?
    let director, producer, writer, price: String?
    let video: [MyWishListVideo]?
    let thumbnailImage: [String]?
    let thumbnailHorizontalImage: [MyWishListJSONAny]?
    let teaser: [String]?
    let trailer: [String]?
    let supportedStreamingPlatform: [MyWishListJSONAny]?
    let isDeleted, isActive: Bool?
    let createdAt, updatedAt, contentType, id: String?

    enum CodingKeys: String, CodingKey {
        case bannerImage = "banner_image"
        case title, description
        case releaseDate = "release_date"
        case publishedDate = "published_date"
        case genres, rating, casts, studio
        case countryOfOrigin = "country_of_origin"
        case audioLanguage = "audio_language"
        case maturityRating = "maturity_rating"
        case videoType = "video_type"
        case subtitle, category
        case trendingNow = "trending_now"
        case displayInHome = "display_in_home"
        case displayInBanner = "display_in_banner"
        case videoUploaded = "video_uploaded"
        case director, producer, writer, price, video
        case thumbnailImage = "thumbnail_image"
        case thumbnailHorizontalImage = "thumbnail_horizontal_image"
        case teaser, trailer
        case supportedStreamingPlatform = "supported_streaming_platform"
        case isDeleted = "is_deleted"
        case isActive = "is_active"
        case createdAt, updatedAt
        case contentType = "content_type"
        case id
    }

    init(bannerImage: [MyWishListJSONAny]?, title: String?, description: String?, releaseDate: String?, publishedDate: String?, genres: String?, rating: String?, casts: String?, studio: String?, countryOfOrigin: String?, audioLanguage: String?, maturityRating: String?, videoType: String?, subtitle: [MyWishListJSONAny]?, category: String?, trendingNow: Bool?, displayInHome: Bool?, displayInBanner: Bool?, videoUploaded: Bool?, director: String?, producer: String?, writer: String?, price: String?, video: [MyWishListVideo]?, thumbnailImage: [String]?, thumbnailHorizontalImage: [MyWishListJSONAny]?, teaser: [String]?, trailer: [String]?, supportedStreamingPlatform: [MyWishListJSONAny]?, isDeleted: Bool?, isActive: Bool?, createdAt: String?, updatedAt: String?, contentType: String?, id: String?) {
        self.bannerImage = bannerImage
        self.title = title
        self.description = description
        self.releaseDate = releaseDate
        self.publishedDate = publishedDate
        self.genres = genres
        self.rating = rating
        self.casts = casts
        self.studio = studio
        self.countryOfOrigin = countryOfOrigin
        self.audioLanguage = audioLanguage
        self.maturityRating = maturityRating
        self.videoType = videoType
        self.subtitle = subtitle
        self.category = category
        self.trendingNow = trendingNow
        self.displayInHome = displayInHome
        self.displayInBanner = displayInBanner
        self.videoUploaded = videoUploaded
        self.director = director
        self.producer = producer
        self.writer = writer
        self.price = price
        self.video = video
        self.thumbnailImage = thumbnailImage
        self.thumbnailHorizontalImage = thumbnailHorizontalImage
        self.teaser = teaser
        self.trailer = trailer
        self.supportedStreamingPlatform = supportedStreamingPlatform
        self.isDeleted = isDeleted
        self.isActive = isActive
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.contentType = contentType
        self.id = id
    }
}

// MARK: - Video
class MyWishListVideo: Codable {
    let contentPrice, metadataID: String?
    let videoName: String?
    let type, duration: String?
    let isActive, isDeleted: Bool?
    let createdAt, updatedAt, id: String?

    enum CodingKeys: String, CodingKey {
        case contentPrice = "content_price"
        case metadataID = "metadata_id"
        case videoName = "video_name"
        case type, duration
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case createdAt, updatedAt, id
    }

    init(contentPrice: String?, metadataID: String?, videoName: String?, type: String?, duration: String?, isActive: Bool?, isDeleted: Bool?, createdAt: String?, updatedAt: String?, id: String?) {
        self.contentPrice = contentPrice
        self.metadataID = metadataID
        self.videoName = videoName
        self.type = type
        self.duration = duration
        self.isActive = isActive
        self.isDeleted = isDeleted
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.id = id
    }
}

public typealias FetchListResponseModel = [FetchListResponseModelElement]

// MARK: - Encode/decode helpers

class MyWishListJSONNull: Codable, Hashable {

    public static func == (lhs: MyWishListJSONNull, rhs: MyWishListJSONNull) -> Bool {
        return true
    }

    public var hashValue: Int {
        return 0
    }

    public init() {}

    public required init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if !container.decodeNil() {
            throw DecodingError.typeMismatch(JSONNull.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for JSONNull"))
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encodeNil()
    }
}

class MyWishListJSONCodingKey: CodingKey {
    let key: String

    required init?(intValue: Int) {
        return nil
    }

    required init?(stringValue: String) {
        key = stringValue
    }

    var intValue: Int? {
        return nil
    }

    var stringValue: String {
        return key
    }
}

class MyWishListJSONAny: Codable {

    let value: Any

    static func decodingError(forCodingPath codingPath: [CodingKey]) -> DecodingError {
        let context = DecodingError.Context(codingPath: codingPath, debugDescription: "Cannot decode JSONAny")
        return DecodingError.typeMismatch(MyWishListJSONAny.self, context)
    }

    static func encodingError(forValue value: Any, codingPath: [CodingKey]) -> EncodingError {
        let context = EncodingError.Context(codingPath: codingPath, debugDescription: "Cannot encode JSONAny")
        return EncodingError.invalidValue(value, context)
    }

    static func decode(from container: SingleValueDecodingContainer) throws -> Any {
        if let value = try? container.decode(Bool.self) {
            return value
        }
        if let value = try? container.decode(Int64.self) {
            return value
        }
        if let value = try? container.decode(Double.self) {
            return value
        }
        if let value = try? container.decode(String.self) {
            return value
        }
        if container.decodeNil() {
            return MyWishListJSONNull()
        }
        throw decodingError(forCodingPath: container.codingPath)
    }

    static func decode(from container: inout UnkeyedDecodingContainer) throws -> Any {
        if let value = try? container.decode(Bool.self) {
            return value
        }
        if let value = try? container.decode(Int64.self) {
            return value
        }
        if let value = try? container.decode(Double.self) {
            return value
        }
        if let value = try? container.decode(String.self) {
            return value
        }
        if let value = try? container.decodeNil() {
            if value {
                return MyWishListJSONNull()
            }
        }
        if var container = try? container.nestedUnkeyedContainer() {
            return try decodeArray(from: &container)
        }
        if var container = try? container.nestedContainer(keyedBy: JSONCodingKey.self) {
            return try decodeDictionary(from: &container)
        }
        throw decodingError(forCodingPath: container.codingPath)
    }

    static func decode(from container: inout KeyedDecodingContainer<JSONCodingKey>, forKey key: JSONCodingKey) throws -> Any {
        if let value = try? container.decode(Bool.self, forKey: key) {
            return value
        }
        if let value = try? container.decode(Int64.self, forKey: key) {
            return value
        }
        if let value = try? container.decode(Double.self, forKey: key) {
            return value
        }
        if let value = try? container.decode(String.self, forKey: key) {
            return value
        }
        if let value = try? container.decodeNil(forKey: key) {
            if value {
                return MyWishListJSONNull()
            }
        }
        if var container = try? container.nestedUnkeyedContainer(forKey: key) {
            return try decodeArray(from: &container)
        }
        if var container = try? container.nestedContainer(keyedBy: JSONCodingKey.self, forKey: key) {
            return try decodeDictionary(from: &container)
        }
        throw decodingError(forCodingPath: container.codingPath)
    }

    static func decodeArray(from container: inout UnkeyedDecodingContainer) throws -> [Any] {
        var arr: [Any] = []
        while !container.isAtEnd {
            let value = try decode(from: &container)
            arr.append(value)
        }
        return arr
    }

    static func decodeDictionary(from container: inout KeyedDecodingContainer<JSONCodingKey>) throws -> [String: Any] {
        var dict = [String: Any]()
        for key in container.allKeys {
            let value = try decode(from: &container, forKey: key)
            dict[key.stringValue] = value
        }
        return dict
    }

    static func encode(to container: inout UnkeyedEncodingContainer, array: [Any]) throws {
        for value in array {
            if let value = value as? Bool {
                try container.encode(value)
            } else if let value = value as? Int64 {
                try container.encode(value)
            } else if let value = value as? Double {
                try container.encode(value)
            } else if let value = value as? String {
                try container.encode(value)
            } else if value is MyWishListJSONNull {
                try container.encodeNil()
            } else if let value = value as? [Any] {
                var container = container.nestedUnkeyedContainer()
                try encode(to: &container, array: value)
            } else if let value = value as? [String: Any] {
                var container = container.nestedContainer(keyedBy: JSONCodingKey.self)
                try encode(to: &container, dictionary: value)
            } else {
                throw encodingError(forValue: value, codingPath: container.codingPath)
            }
        }
    }

    static func encode(to container: inout KeyedEncodingContainer<JSONCodingKey>, dictionary: [String: Any]) throws {
        for (key, value) in dictionary {
            let key = JSONCodingKey(stringValue: key)!
            if let value = value as? Bool {
                try container.encode(value, forKey: key)
            } else if let value = value as? Int64 {
                try container.encode(value, forKey: key)
            } else if let value = value as? Double {
                try container.encode(value, forKey: key)
            } else if let value = value as? String {
                try container.encode(value, forKey: key)
            } else if value is MyWishListJSONNull {
                try container.encodeNil(forKey: key)
            } else if let value = value as? [Any] {
                var container = container.nestedUnkeyedContainer(forKey: key)
                try encode(to: &container, array: value)
            } else if let value = value as? [String: Any] {
                var container = container.nestedContainer(keyedBy: JSONCodingKey.self, forKey: key)
                try encode(to: &container, dictionary: value)
            } else {
                throw encodingError(forValue: value, codingPath: container.codingPath)
            }
        }
    }

    static func encode(to container: inout SingleValueEncodingContainer, value: Any) throws {
        if let value = value as? Bool {
            try container.encode(value)
        } else if let value = value as? Int64 {
            try container.encode(value)
        } else if let value = value as? Double {
            try container.encode(value)
        } else if let value = value as? String {
            try container.encode(value)
        } else if value is JSONNull {
            try container.encodeNil()
        } else {
            throw encodingError(forValue: value, codingPath: container.codingPath)
        }
    }

    public required init(from decoder: Decoder) throws {
        if var arrayContainer = try? decoder.unkeyedContainer() {
            self.value = try MyWishListJSONAny.decodeArray(from: &arrayContainer)
        } else if var container = try? decoder.container(keyedBy: JSONCodingKey.self) {
            self.value = try MyWishListJSONAny.decodeDictionary(from: &container)
        } else {
            let container = try decoder.singleValueContainer()
            self.value = try MyWishListJSONAny.decode(from: container)
        }
    }

    public func encode(to encoder: Encoder) throws {
        if let arr = self.value as? [Any] {
            var container = encoder.unkeyedContainer()
            try MyWishListJSONAny.encode(to: &container, array: arr)
        } else if let dict = self.value as? [String: Any] {
            var container = encoder.container(keyedBy: JSONCodingKey.self)
            try MyWishListJSONAny.encode(to: &container, dictionary: dict)
        } else {
            var container = encoder.singleValueContainer()
            try MyWishListJSONAny.encode(to: &container, value: self.value)
        }
    }
}
