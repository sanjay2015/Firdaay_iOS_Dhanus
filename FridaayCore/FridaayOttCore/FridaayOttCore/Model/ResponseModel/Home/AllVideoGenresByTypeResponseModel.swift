//
//  AllVideoGenresByTypeResponseModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 15/12/23.
//

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let allVideoGenresByTypeResponseModel = try? JSONDecoder().decode(AllVideoGenresByTypeResponseModel.self, from: jsonData)

import Foundation

// MARK: - AllVideoGenresByTypeResponseModelElement
public struct AllVideoGenresByTypeResponseModelElement: ApiResponseDecodable {
    
    static var codingKey: String{
        return "body"
    }
    
    public let title: String?
    public let displayInHome, isActive, isDeleted: Bool?
    public let createdAt, updatedAt, type, id: String?

    public enum CodingKeys: String, CodingKey {
        case title
        case displayInHome = "display_in_home"
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case createdAt, updatedAt, type, id
    }
}

public typealias AllVideoGenresByTypeResponseModel = [AllVideoGenresByTypeResponseModelElement]

