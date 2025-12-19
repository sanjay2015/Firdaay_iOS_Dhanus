//
//  SignUpResponseModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 07/09/23.
//

import Foundation

struct SignUpResponseModel: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    
    let otp: String?

    enum CodingKeys: String, CodingKey {
        case otp
    }
    
}

