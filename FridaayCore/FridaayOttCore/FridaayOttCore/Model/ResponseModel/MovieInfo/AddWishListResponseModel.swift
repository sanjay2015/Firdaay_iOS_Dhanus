//
//  AddWishListResponseModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 21/09/23.
//

import Foundation
// MARK: - AddWishListResponseModel
struct AddWishListResponseModel: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    let userID, videoID, subVideoID, videoCategory: String?
    let viewerID, videoType: String?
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
}
