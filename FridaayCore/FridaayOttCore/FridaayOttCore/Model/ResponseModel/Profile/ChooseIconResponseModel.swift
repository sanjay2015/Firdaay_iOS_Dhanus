//
//  ChooseIconResponseModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 11/09/23.
//


// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let chooseIconResponse = try? JSONDecoder().decode(ChooseIconResponse.self, from: jsonData)

import Foundation

// MARK: - ChooseIconResponseElement
public class ChooseIconResponseElement: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    
  public  let icon: String?
    public   let isActive, isDeleted: Bool?
    public  let createdAt, updatedAt, id: String?

    enum CodingKeys: String, CodingKey {
        case icon
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case createdAt, updatedAt, id
    }

    init(icon: String?, isActive: Bool?, isDeleted: Bool?, createdAt: String?, updatedAt: String?, id: String?) {
        self.icon = icon
        self.isActive = isActive
        self.isDeleted = isDeleted
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.id = id
    }
}

typealias ChooseIconResponse = [ChooseIconResponseElement]
