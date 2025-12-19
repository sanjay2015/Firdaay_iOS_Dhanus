//
//  AllCategoryListResponseModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 19/09/23.
//

import Foundation

public struct AllCategoryListResponseModel: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    public   let title, type, image: String?
    public  let displayInHome, isActive, isDeleted: Bool?
    public  let updatedAt, createdAt, id: String?
    public var pageCount:Int?
    public var loadMore:Bool? = true
    public  var videoByCategoryResponseModelList:VideoByCategoryResponseModelList?

    enum CodingKeys: String, CodingKey {
        case title, type, image
        case displayInHome = "display_in_home"
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case pageCount = "pageCount"
        case loadMore = "loadMore"
        case videoByCategoryResponseModelList = "videoByCategoryResponseModelList"
        case updatedAt, createdAt, id
    }
}

public typealias AllCategoryListResponseModelList = [AllCategoryListResponseModel]
