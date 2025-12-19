//
//  MovieInfoGetVideoByIdResponseModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 28/09/23.
//


import Foundation
public struct MovieInfoGetVideoByIdResponseModel: ApiResponseDecodable {
    static var codingKey: String{
           return "body"
       }
    let bannerImage: [MovieInfoVideoByIDJSONAny]?
    let title, description, releaseDate, publishedDate: String?
    let genres, rating, casts, studio: String?
    let countryOfOrigin, audioLanguage, maturityRating, videoType: String?
    let subtitle: [MovieInfoVideoByIDJSONAny]?
    let category: String?
    let trendingNow, displayInHome, displayInBanner, videoUploaded: Bool?
    let director, producer, writer, price: String?
    let video: [VideoByIdVideo]?
    let thumbnailImage, thumbnailHorizontalImage, teaser: [String]?
    let trailer: [String]?
    let supportedStreamingPlatform: [MovieInfoVideoByIDJSONAny]?
    let isDeleted, isActive: Bool?
    let createdAt, updatedAt, contentType, wistListId, id: String?
    let season: [Season]?
    let like, unlike, love, isWishlist: Bool?
    let playStatus: Bool?
    let deviceLimitExceed: Bool?
    let watchTime: Double?
    let multiLanguage: Bool?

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
        case wistListId = "wishlist_id"
        case id, season, like, unlike, love
        case isWishlist = "is_wishlist"
        case playStatus = "play_status"
        case deviceLimitExceed = "device_limit_exceed"
        case watchTime = "watch_time"
        case multiLanguage = "multi_language"
    }
}
// MARK: - Season
public struct Season: Codable {
    let title, id: String?
    let noOfVideo: Int?
    let video: [MovieInfoVideoByIDVideo]?

    enum CodingKeys: String, CodingKey {
        case title, id
        case noOfVideo = "no_of_video"
        case video
    }
}

// MARK: - Video
struct VideoByIdVideo: Codable {
    let contentPrice, metadataID: String?
    let videoName: String?
    let type, duration: String?
    let isActive, isDeleted: Bool?
    let createdAt, updatedAt, skipStartTime, skipTime: String?
    let transcodingOutput: String?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case contentPrice = "content_price"
        case metadataID = "metadata_id"
        case videoName = "video_name"
        case type, duration
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case createdAt, updatedAt
        case skipStartTime = "skip_start_time"
        case skipTime = "skip_time"
        case transcodingOutput = "transcoding_output"
        case id
    }
}

// MARK: - Video
struct MovieInfoVideoByIDVideo: Codable {
    let contentPrice, id, metadataID: String?
    let videoName: String?
    let type, duration, season, episode: String?
    let episodeTitle, episodeDescription: String?
    let thumbnailImage, thumbnailHorizontalImage: [String]?
    let isActive, isDeleted: Bool?
    let createdAt, updatedAt, skipStartTime, skipTime: String?
    let transcodingOutput: String?
    let nextEpisodeStartTime, nextEpisodeEndTime: String?
    let v: Int?

    enum CodingKeys: String, CodingKey {
        case contentPrice = "content_price"
        case id = "_id"
        case metadataID = "metadata_id"
        case videoName = "video_name"
        case type, duration, season, episode
        case episodeTitle = "episode_title"
        case episodeDescription = "episode_description"
        case thumbnailImage = "thumbnail_image"
        case thumbnailHorizontalImage = "thumbnail_horizontal_image"
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case createdAt, updatedAt
        case skipStartTime = "skip_start_time"
        case skipTime = "skip_time"
        case transcodingOutput = "transcoding_output"
        case nextEpisodeStartTime = "next_episode_start_time"
        case nextEpisodeEndTime = "next_episode_end_time"
        case v = "__v"
    }
}
// MARK: - Encode/decode helpers

public  class MovieInfoVideoByIDJSONNull: Codable, Hashable {

    public static func == (lhs: MovieInfoVideoByIDJSONNull, rhs: MovieInfoVideoByIDJSONNull) -> Bool {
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

class MovieInfoVideoByIDJSONCodingKey: CodingKey {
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

class MovieInfoVideoByIDJSONAny: Codable {

    let value: Any

    static func decodingError(forCodingPath codingPath: [CodingKey]) -> DecodingError {
        let context = DecodingError.Context(codingPath: codingPath, debugDescription: "Cannot decode JSONAny")
        return DecodingError.typeMismatch(JSONAny.self, context)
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
            return JSONNull()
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
                return JSONNull()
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
                return JSONNull()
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
            } else if value is JSONNull {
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
            } else if value is JSONNull {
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
            self.value = try JSONAny.decodeArray(from: &arrayContainer)
        } else if var container = try? decoder.container(keyedBy: JSONCodingKey.self) {
            self.value = try JSONAny.decodeDictionary(from: &container)
        } else {
            let container = try decoder.singleValueContainer()
            self.value = try JSONAny.decode(from: container)
        }
    }

    public func encode(to encoder: Encoder) throws {
        if let arr = self.value as? [Any] {
            var container = encoder.unkeyedContainer()
            try JSONAny.encode(to: &container, array: arr)
        } else if let dict = self.value as? [String: Any] {
            var container = encoder.container(keyedBy: JSONCodingKey.self)
            try JSONAny.encode(to: &container, dictionary: dict)
        } else {
            var container = encoder.singleValueContainer()
            try JSONAny.encode(to: &container, value: self.value)
        }
    }
}
