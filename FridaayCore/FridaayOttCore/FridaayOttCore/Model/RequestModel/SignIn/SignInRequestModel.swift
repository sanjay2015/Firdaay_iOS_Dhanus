//
//  LoginRequestModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 30/08/23.
//

import Foundation
struct SignInRequestModel: Codable{
    let user_name:String
    let password:String
    var source:String = "direct"
    var device_name = "ios"
    let device_token:String
}
