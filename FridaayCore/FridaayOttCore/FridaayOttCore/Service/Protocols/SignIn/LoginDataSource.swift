//
//  LoginDataSource.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 30/08/23.
//

import Foundation

protocol LoginDataSource: AnyObject {
    func getLoginResponseModel()->SignInResponseModel

    func ottAppLogin(deviceToken:String,emailId: String, password: String,responseCallBack: @escaping ()->Void,errorResponseCallBack: @escaping  (ErrorResponseModel)->Void)
}
