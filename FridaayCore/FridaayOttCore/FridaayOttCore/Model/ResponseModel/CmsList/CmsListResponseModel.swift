//
//  CmsListResponseModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 05/03/24.
//

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let cMSListResponseModel = try? JSONDecoder().decode(CMSListResponseModel.self, from: jsonData)

import Foundation

// MARK: - CMSListResponseModelElement
struct CMSListResponseModelElement: ApiResponseDecodable {
    
    static var codingKey: String{
        return "body"
    }
    
    let title, description, slug: String?
    let isActive, isDeleted: Bool?
    let createdAt, updatedAt, id: String?
    let pageURL: String?
    let iconURL: String?
    let icon: String?

    enum CodingKeys: String, CodingKey {
        case title, description, slug
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case createdAt, updatedAt, id
        case pageURL = "page_url"
        case iconURL = "icon_url"
        case icon
    }
}

typealias CMSListResponseModel = [CMSListResponseModelElement]

