//
//  AllVideoGenresResponseModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 19/09/23.
//

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let allVideoGenresResponseModel = try? JSONDecoder().decode(AllVideoGenresResponseModel.self, from: jsonData)

import Foundation

// MARK: - AllVideoGenresResponseModelElement
public class AllVideoGenresResponseModel: ApiResponseDecodable {
    
    static var codingKey: String{
        return "body"
    }
    
   public let title, type: String?
    public let displayInHome, isActive, isDeleted: Bool?
    public let createdAt, updatedAt, id, image: String?
    public let genres: String?

    public  enum CodingKeys: String, CodingKey {
        case title, type
        case displayInHome = "display_in_home"
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case createdAt, updatedAt, id, image, genres
    }

    public init(title: String?, type: String?, displayInHome: Bool?, isActive: Bool?, isDeleted: Bool?, createdAt: String?, updatedAt: String?, id: String?, image: String?, genres: String?) {
        self.title = title
        self.type = type
        self.displayInHome = displayInHome
        self.isActive = isActive
        self.isDeleted = isDeleted
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.id = id
        self.image = image
        self.genres = genres
    }
}

public typealias AllVideoGenresResponseModelList = [AllVideoGenresResponseModel]


