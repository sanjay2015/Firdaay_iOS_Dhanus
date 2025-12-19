//
//  NotificationsResponseModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy on 27/09/23.
//



import Foundation

// MARK: - NotificationsResponseModelElement
public struct NotificationsResponseModelElement: ApiResponseDecodable {
    
    static var codingKey: String{
        return "body"
    }
    
    let title, description: String?
    let image: String?
    let target: [String]?
    let type: String?
    let hyperlink: String?
    let isActive, isDeleted: Bool?
    let createdAt, updatedAt, videoID, subVideoID: String?
    let maturityRating, id: String?

    enum CodingKeys: String, CodingKey {
        case title, description, image, target, type, hyperlink
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case createdAt, updatedAt
        case videoID = "video_id"
        case subVideoID = "sub_video_id"
        case maturityRating = "maturity_rating"
        case id
    }
}

public typealias NotificationsResponseModel = [NotificationsResponseModelElement]
