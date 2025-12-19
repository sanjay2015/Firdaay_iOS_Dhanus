//
//  OtpVerifyModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 07/09/23.
//

import Foundation
import UIKit

public class OtpVerifyViewModel: BaseViewModel{
    
    @Inject
    var otpVerifyDataSource: OtpVerifyDataSource?
    @Inject
    var userDefaults: UserDefaultSource?
    @Published  var otpVerify303ResponseModel:OtpVerify303ResponseModel?
    
    @Published  public var emailId:String  = ""
    @Published  public  var otp:String = ""
    @Published  public  var type:String = "set_password"
    @Published  public  var signUpPassword:String = ""
    public  var deviceToken:String = ""
    @Published  public var statusCode:Int  = 0
    public  var accessToken:String = ""
    
    @Published public var isOTPVerifyNavigation = false
    @Published public var isShowPasswordWidget = false
    
    @Published  public  var isShowLoaderView:Bool = false
    
    public override init() {
        super.init()
        loaderCallabck = { show in
            print("call back values called showing \(show) ")
            //            self.isShowLoaderView = show
        }
        if(userDefaults?.deviceToken == ""){
            if let uuid = UIDevice.current.identifierForVendor?.uuidString {
                      userDefaults?.deviceToken = (uuid)
                self.deviceToken = userDefaults?.deviceToken ?? ""
                  }
        }else{
            self.deviceToken = userDefaults?.deviceToken ?? ""
        }

    }
    
    
    
    public func callOtpVerfiyAPI(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        otpVerifyDataSource?.ottAppOtpVerify(emailId: emailId, otp: otp, responseCallBack:{
            print("callOtpVerfiyAPI enter success call \(self.isShowPasswordWidget)")
            self.isShowPasswordWidget = true
            viewCallBack()
        },errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
            printLog("callOtpVerfiyAPI Error response >>>> \(errorData)")
        })
        
    }
    
    public func callSubscribedOtpVerfiyAPI(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        otpVerifyDataSource?.ottAppSubscribedOtpVerify(emailId: emailId, otp: otp, type: type, responseCallBack:{
            print("callSubscribedOtpVerfiyAPI enter success call")
            self.accessToken = (self.otpVerifyDataSource?.getOtpVerify303ResponseModel().token) ?? ""
            self.getAccessToken()
            self.isShowPasswordWidget = true
            viewCallBack()
        },errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
            printLog("callSubscribedOtpVerfiyAPI Error response >>>> \(errorData)")
        })
        
    }
    
    public func callSignUpSuccessAPI(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        otpVerifyDataSource?.ottAppSignUpSuccess(deviceToken:deviceToken,emailId: emailId, password: signUpPassword, responseCallBack: {
            self.isOTPVerifyNavigation = true
            self.getAccessToken()
            self.processResponse()
            
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)})
        
    }
    
    public func call303SignUpSuccessAPI(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        otpVerifyDataSource?.ottApp303SignUpSuccess(accessToken: accessToken,password: signUpPassword, responseCallBack: {
            self.getAccessToken()
            self.processResponse()
            self.isOTPVerifyNavigation = true
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)})
        
    }
    
    func getAccessToken(){
        if(statusCode != 303){
            printLog("getSignUpSuccessResponseModel called -> \(statusCode)")
            userDefaults?.accessToken = (otpVerifyDataSource?.getSignUpSuccessResponseModel().token) ?? ""
        }else{
            printLog("getOtpVerify303ResponseModel called -> \(statusCode)")
            userDefaults?.accessToken = otpVerifyDataSource?.getOtpVerify303ResponseModel().token ?? ""
        }
    }
    
    func processResponse(){
//        userDefaults?.accessToken = (otpVerifyDataSource?.getSignUpSuccessResponseModel().token) ?? ""
        userDefaults?.userId = (otpVerifyDataSource?.getSignUpSuccessResponseModel().customerData?.id) ?? ""
        userDefaults?.userName = (otpVerifyDataSource?.getSignUpSuccessResponseModel().customerData?.name) ?? ""
    }
    
    
    public func OTPInputValidation() -> String? {
        
        if otp.isEmpty {
            return "OTP is empty"
        }
        
        if self.otp.count < 5 {
            return "OTP should be 5 character long"
        }
        
        if self.otp.count > 5 {
            return "Invalid OTP "
        }
        
        
        return nil
    }
    
    public func PasswordInputValidation() -> String? {
        
        if signUpPassword.isEmpty {
            return "Password is empty"
        }
        
        if self.signUpPassword.count < 6 {
            return "Password should be 6 character long"
        }
        
        
        return nil
    }
    
}
