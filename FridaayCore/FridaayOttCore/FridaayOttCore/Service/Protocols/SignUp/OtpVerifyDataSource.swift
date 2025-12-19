//
//  OtpVerifyProtocol.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 08/09/23.
//

import Foundation

protocol OtpVerifyDataSource: AnyObject {
    func getOtpVerifyResponseModel()->OtpVerifyResponseModel
    func getSignUpSuccessResponseModel()->SignInResponseModel
    func getOtpVerify303ResponseModel()->OtpVerify303ResponseModel

    func ottAppOtpVerify(emailId: String, otp: String,responseCallBack: @escaping ()->Void,errorResponseCallBack: @escaping  (ErrorResponseModel)->Void)
    
    func ottAppSubscribedOtpVerify(emailId: String, otp: String,type: String, responseCallBack: @escaping ()->Void,errorResponseCallBack: @escaping  (ErrorResponseModel)->Void)
    
    func ottAppSignUpSuccess(deviceToken:String,emailId: String, password: String,responseCallBack: @escaping ()->Void,errorResponseCallBack: @escaping  (ErrorResponseModel)->Void)
    
    func ottApp303SignUpSuccess(accessToken:String, password: String,responseCallBack: @escaping ()->Void,errorResponseCallBack: @escaping  (ErrorResponseModel)->Void)
}
