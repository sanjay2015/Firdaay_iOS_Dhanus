//
//  SignUpSuccessModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 11/09/23.
//

import Foundation
struct SignUpSuccessRequestModel: Codable {
    let user_name:String
    let password:String
    var source:String = "direct"
    var device_name = "ios"
    var device_token:String
    var language:String = "English"
}
