//
//  SaveDeviceTokenDataSource.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 02/07/24.
//

import Foundation


protocol SaveDeviceTokenDataSource: AnyObject {
    
    func saveDeviceTokenRepsonseModel() -> SaveDeviceTokenResponseModel
    
    func saveDeviceToken(FCMTOKEN: String,device: String,userToken: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
