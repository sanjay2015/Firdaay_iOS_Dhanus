//
//  LoginResponseModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 31/08/23.
//

import Foundation
// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let loginResponseModel = try? JSONDecoder().decode(LoginResponseModel.self, from: jsonData)


// MARK: - LoginResponseModel
struct SignUpSuccessResponseModel: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    
    
    
    let customerData: CustomerDataSignUp?
    let token: String?

    enum CodingKeys: String, CodingKey {
        case customerData = "customer_data"
        case token
    }
    
}

// MARK: - CustomerData
struct CustomerDataSignUp: Codable {
    let email: String?
    let mobileVerify, emailVerify: Bool?
    let password: String?
    let memberSignUp: [MemberSignUp]?
    let language, userRole: String?
    let isActive, subscriptionStatus, paymentStatus, adminAccess: Bool?
    let createdAt, updatedAt, name, mobile: String?
    let subscriptionID, paymentMethod, subscriptionAmount, subscriptionEndDate: String?
    let subscriptionStartDate, customerID, paymentID, id: String?

    enum CodingKeys: String, CodingKey {
        case email
        case mobileVerify = "mobile_verify"
        case emailVerify = "email_verify"
        case password, language
        case userRole = "user_role"
        case memberSignUp = "member"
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
struct MemberSignUp: Codable {
    let id, name: String?
    let kids, primary: Bool?
    let icon: String?

}

