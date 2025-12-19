//
//  EditProfileReponseModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 14/09/23.
//

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let editProfileResponseModel = try? JSONDecoder().decode(EditProfileResponseModel.self, from: jsonData)

import Foundation

// MARK: - EditProfileResponseModel
class EditProfileResponseModel: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    
    let email, customerID: String?
    let mobileVerify, emailVerify: Bool?
    let password: String?
    let member: [EditMemberList]?
    let userRole: String?
    let isActive, subscriptionStatus, paymentStatus, adminAccess: Bool?
    let createdAt, updatedAt, id: String?

    enum CodingKeys: String, CodingKey {
        case email
        case customerID = "customer_id"
        case mobileVerify = "mobile_verify"
        case emailVerify = "email_verify"
        case password
        case member = "member"
        case userRole = "user_role"
        case isActive = "is_active"
        case subscriptionStatus = "subscription_status"
        case paymentStatus = "payment_status"
        case adminAccess = "admin_access"
        case createdAt, updatedAt, id
    }

}

// MARK: - Member
class EditMemberList: Codable {
    let id, name: String?
    let kids, primary: Bool?
    let icon: String?

    init(id: String?, name: String?, kids: Bool?, primary: Bool?, icon: String?) {
        self.id = id
        self.name = name
        self.kids = kids
        self.primary = primary
        self.icon = icon
    }
}

