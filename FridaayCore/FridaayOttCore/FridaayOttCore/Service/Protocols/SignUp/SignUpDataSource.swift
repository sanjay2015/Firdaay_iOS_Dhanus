//
//  SignUpDataSource.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 07/09/23.
//

import Foundation

protocol SignUpDataSource:AnyObject {
    func getSignUpResponseModel()->SignUpResponseModel
    
    func ottAppSignUp(emailId: String,responseCallBack: @escaping (Int)->Void,errorResponseCallBack: @escaping  (ErrorResponseModel)->Void)
}
