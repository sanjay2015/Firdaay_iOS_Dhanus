//
//  SignOutResponseModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 26/07/24.
//

import Foundation

// MARK: - SignOutReponseModel
struct SignOutReponseModel: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    
}
