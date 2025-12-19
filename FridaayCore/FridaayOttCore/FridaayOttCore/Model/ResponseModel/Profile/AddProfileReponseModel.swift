// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let addProfileResponseModel = try? JSONDecoder().decode(AddProfileResponseModel.self, from: jsonData)

import Foundation

// MARK: - AddProfileResponseModel
struct AddProfileResponseModel: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    
    let email, customerID: String?
    let mobileVerify, emailVerify: Bool?
    let password: String?
    let member: [ProfileMemberList]?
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

//    init(email: String?, customerID: String?, mobileVerify: Bool?, emailVerify: Bool?, password: String?, profileMemberList: [ProfileMemberList]?, userRole: String?, isActive: Bool?, subscriptionStatus: Bool?, paymentStatus: Bool?, adminAccess: Bool?, createdAt: String?, updatedAt: String?, id: String?) {
//        self.email = email
//        self.customerID = customerID
//        self.mobileVerify = mobileVerify
//        self.emailVerify = emailVerify
//        self.password = password
//        self.member = profileMemberList
//        self.userRole = userRole
//        self.isActive = isActive
//        self.subscriptionStatus = subscriptionStatus
//        self.paymentStatus = paymentStatus
//        self.adminAccess = adminAccess
//        self.createdAt = createdAt
//        self.updatedAt = updatedAt
//        self.id = id
//    }
}

// MARK: - Member
struct ProfileMemberList: Codable {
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
