//
//  OtpVerify303ResponseModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 23/09/24.
//

import Foundation

struct OtpVerify303ResponseModel: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    let token: String
    
    enum CodingKeys: String, CodingKey {
        case token
    }
}

