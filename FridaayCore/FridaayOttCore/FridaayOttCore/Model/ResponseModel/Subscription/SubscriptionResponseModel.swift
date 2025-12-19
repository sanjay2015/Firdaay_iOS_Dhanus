//
//  SubscriptionResponseModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 09/01/24.
//

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let subscriptionResponseModel = try? JSONDecoder().decode(SubscriptionResponseModel.self, from: jsonData)

import Foundation

// MARK: - SubscriptionResponseModelElement
public struct SubscriptionResponseModelElement: ApiResponseDecodable {
    
    
    static var codingKey: String{
        return "body"
    }
    
    
    let isDeleted: Bool?
    let title, description, packageDays, limitPackageVideos: String?
    let packagePrice, noOfDevices: String?
    let nameOfDevices: [SubscriptionNameOfDevice]?
    let createdAt, updatedAt: String?
    let isActive: Bool?
    let videoQuality, resolution,iosPackageId, id: String?
    let currencyCode: String?

    enum CodingKeys: String, CodingKey {
        case isDeleted = "is_deleted"
        case title, description
        case packageDays = "package_days"
        case limitPackageVideos = "limit_package_videos"
        case packagePrice = "package_price"
        case noOfDevices = "no_of_devices"
        case nameOfDevices = "name_of_devices"
        case createdAt, updatedAt
        case isActive = "is_active"
        case videoQuality = "video_quality"
        case iosPackageId = "ios_package_id"
        case resolution, id
        case currencyCode = "currency_code"
    }
}

// MARK: - NameOfDevice
struct SubscriptionNameOfDevice: Codable {
    let isActive, isDeleted: Bool?
    let name, icon, id: String?

    enum CodingKeys: String, CodingKey {
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case name, icon, id
    }
}

typealias SubscriptionResponseModel = [SubscriptionResponseModelElement]

