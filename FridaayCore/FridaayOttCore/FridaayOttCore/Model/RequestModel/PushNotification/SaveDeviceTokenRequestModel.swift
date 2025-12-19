//
//  SaveDeviceTokenRequestModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 02/07/24.
//

import Foundation

struct SaveDeviceTokenRequestModel: Codable{
    var FCMTOKEN:String
    var device:String
    var userToken:String
}
