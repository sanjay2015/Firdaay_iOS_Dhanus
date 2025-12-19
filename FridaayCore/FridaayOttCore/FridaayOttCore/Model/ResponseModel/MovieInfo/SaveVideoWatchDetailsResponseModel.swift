//
//  SaveVideoWatchDetailsResponseModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 08/02/24.
//

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let saveVideoWatchDetailsResponseModel = try? JSONDecoder().decode(SaveVideoWatchDetailsResponseModel.self, from: jsonData)

import Foundation

// MARK: - SaveVideoWatchDetailsResponseModel
struct SaveVideoWatchDetailsResponseModel: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    
    let userID, videoID, subVideoID, videoCategory: String?
    let viewerID, videoType: String?
    let isActive, isDeleted: Bool?
    let createdAt, updatedAt, id: String?
    
    enum CodingKeys: String, CodingKey {
        case userID = "user_id"
        case videoID = "video_id"
        case subVideoID = "sub_video_id"
        case videoCategory = "video_category"
        case viewerID = "viewer_id"
        case videoType = "video_type"
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case createdAt, updatedAt, id
    }
}
