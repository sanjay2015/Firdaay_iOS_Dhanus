//
//  FetchVideoTypeReponseModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 19/09/23.
//

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let fetchVideoTypeResponseModel = try? JSONDecoder().decode(FetchVideoTypeResponseModel.self, from: jsonData)

import Foundation

// MARK: - FetchVideoTypeResponseModelElement
public class FetchVideoTypeResponseModel: ApiResponseDecodable {
    
    static var codingKey: String{
        return "body"
    }
    
    public let title, description, slug: String?
    public let isActive, isDeleted: Bool?
    public let createdAt, updatedAt, id: String?

    public enum CodingKeys: String, CodingKey {
        case title, description, slug
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case createdAt, updatedAt, id
    }
    
    public init(title: String?, description: String?, slug: String?, isActive: Bool?, isDeleted: Bool?, createdAt: String?, updatedAt: String?, id: String?) {
           self.title = title
           self.description = description
           self.slug = slug
           self.isActive = isActive
           self.isDeleted = isDeleted
           self.createdAt = createdAt
           self.updatedAt = updatedAt
           self.id = id
       }
}

public typealias FetchVideoTypeResponseModelList = [FetchVideoTypeResponseModel]

