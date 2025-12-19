//
//  SubscribedOtpVerifyRequestModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 19/09/24.
//

import Foundation

struct SubscribedOtpVerifyRequestModel:Codable{
    let user_name:String
    let type:String
    let otp:String
}
