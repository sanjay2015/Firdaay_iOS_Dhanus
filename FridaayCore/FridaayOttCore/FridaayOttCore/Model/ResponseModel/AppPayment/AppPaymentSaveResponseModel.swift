//
//  AppPaymentSaveResponseModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 23/05/24.
//

import Foundation
public struct AppPaymentSaveResponseModel: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    let mobile, customerID: String?
        let mobileVerify, emailVerify: Bool?
        let password: String?
        let userRole: String?
        let isActive, subscriptionStatus, paymentStatus, adminAccess: Bool?
        let createdAt, updatedAt, paymentID, paymentMethod: String?
        let subscriptionAmount, subscriptionEndDate, subscriptionID, subscriptionStartDate: String?
        let id, refreshToken: String?

        enum CodingKeys: String, CodingKey {
            case mobile = "mobile"
            case customerID = "customer_id"
            case mobileVerify = "mobile_verify"
            case emailVerify = "email_verify"
            case password = "password"
            case userRole = "user_role"
            case isActive = "is_active"
            case subscriptionStatus = "subscription_status"
            case paymentStatus = "payment_status"
            case adminAccess = "admin_access"
            case createdAt, updatedAt
            case paymentID = "payment_id"
            case paymentMethod = "payment_method"
            case subscriptionAmount = "subscription_amount"
            case subscriptionEndDate = "subscription_end_date"
            case subscriptionID = "subscription_id"
            case subscriptionStartDate = "subscription_start_date"
            case id = "id"
            case refreshToken = "refresh_token"
        }
}
