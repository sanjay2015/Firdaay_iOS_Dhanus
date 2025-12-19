//
//  ProfileResponseModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 07/09/23.
//

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let profileResponseModel = try? JSONDecoder().decode(ProfileResponseModel.self, from: jsonData)

import Foundation

// MARK: - ProfileResponseModel
public struct ProfileResponseModel: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    
    let email: String?
    let mobileVerify, emailVerify: Bool?
    let password: String?
    public let member: [MemberList]?
    let language, userRole: String?
    let isActive, subscriptionStatus, paymentStatus, adminAccess: Bool?
    let createdAt, updatedAt, name, mobile: String?
    let subscriptionID: SubscriptionID?
    let paymentMethod, subscriptionAmount, subscriptionEndDate, subscriptionStartDate: String?
    let customerID, paymentID, id: String?

    enum CodingKeys: String, CodingKey {
        case email
        case mobileVerify = "mobile_verify"
        case emailVerify = "email_verify"
        case password, member, language
        case userRole = "user_role"
        case isActive = "is_active"
        case subscriptionStatus = "subscription_status"
        case paymentStatus = "payment_status"
        case adminAccess = "admin_access"
        case createdAt, updatedAt, name, mobile
        case subscriptionID = "subscription_id"
        case paymentMethod = "payment_method"
        case subscriptionAmount = "subscription_amount"
        case subscriptionEndDate = "subscription_end_date"
        case subscriptionStartDate = "subscription_start_date"
        case customerID = "customer_id"
        case paymentID = "payment_id"
        case id
    }
}

// MARK: - Member
public struct MemberList: Codable {
public    let id, name: String?
    public  let kids, primary: Bool?
    public  let icon: String?
    static var codingKey: String{
        return "memeber"
    }
}

// MARK: - SubscriptionID
public struct SubscriptionID: Codable {
    let isDeleted: Bool?
    let title, description, packageDays, limitPackageVideos: String?
    let packagePrice, noOfDevices: String?
    let nameOfDevices: [NameOfDevice]?
    let createdAt, updatedAt, videoQuality, resolution: String?
    let isActive: Bool?
    let id: String?

    enum CodingKeys: String, CodingKey {
        case isDeleted = "is_deleted"
        case title, description
        case packageDays = "package_days"
        case limitPackageVideos = "limit_package_videos"
        case packagePrice = "package_price"
        case noOfDevices = "no_of_devices"
        case nameOfDevices = "name_of_devices"
        case createdAt, updatedAt
        case videoQuality = "video_quality"
        case resolution
        case isActive = "is_active"
        case id
    }
}

// MARK: - NameOfDevice
public struct NameOfDevice: Codable {
    let isActive, isDeleted: Bool?
    let name, icon, id: String?

    enum CodingKeys: String, CodingKey {
        case isActive = "is_active"
        case isDeleted = "is_deleted"
        case name, icon, id
    }
}

