//
//  OtpVerifyRepository.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 08/09/23.
//

import Foundation
class OtpVerifyRepository: OtpVerifyDataSource {
    
    

    
    @Inject
    private var networkManager: NetworkProtocol!
    var otpVerifyResponseModel:OtpVerifyResponseModel?
    var signUpSuccessResponseModel:SignInResponseModel?
    var otpVerify303ResponseModel:OtpVerify303ResponseModel?
    
    
    func getOtpVerifyResponseModel() -> OtpVerifyResponseModel {
        return otpVerifyResponseModel!
        
    }
    
    func getSignUpSuccessResponseModel() -> SignInResponseModel {
        return signUpSuccessResponseModel!

    }
    
    func getOtpVerify303ResponseModel() -> OtpVerify303ResponseModel {
        return otpVerify303ResponseModel!
        
    }
    
    func ottAppOtpVerify(emailId: String, otp: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        
        
        print("Trigger OtpVerfiyRepository --> OTP Verify")
        let requestModel = OtpVerfiyRequestModel(user_name: emailId, otp: otp)
        
        networkManager?.request(request: Router.performOtpVerify(requestModel), type: ResponseSource<OtpVerifyResponseModel>.self, completionHandler: { result in
            self.otpVerifyResponseModel = (result as? OtpVerifyResponseModel)!
            responseCallBack()
        },completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)
        
        
    }
    
    func ottAppSubscribedOtpVerify(emailId: String, otp: String,type: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        
        
        print("Trigger SubscribedOtpVerfiyRepository --> Subscribed OTP Verify")
        let requestModel = SubscribedOtpVerifyRequestModel(user_name: emailId, type: type, otp: otp)
        networkManager?.request(request: Router.performSubscriedOtpVerify(requestModel), type: ResponseSource<OtpVerify303ResponseModel>.self, completionHandler: { result in
            self.otpVerify303ResponseModel = (result as? OtpVerify303ResponseModel)!
            responseCallBack()
        },completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)
        
        
    }
    
    func ottAppSignUpSuccess(deviceToken:String,emailId: String, password: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        
        print("Trigger OtpVerfiyRepository --> SignUp Success")
        let requestModel = SignUpSuccessRequestModel(user_name: emailId, password: password,device_token: deviceToken)

        networkManager?.request(request: Router.performSignUpSuccess(requestModel), type: ResponseSource<SignInResponseModel>.self, completionHandler: { result in
            self.signUpSuccessResponseModel = (result as? SignInResponseModel)!
            responseCallBack()
        },completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)

        
    }
    
    func ottApp303SignUpSuccess(accessToken:String,password: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        
        print("Trigger OtpVerfiyRepository --> 303 SignUp Success")
        let requestModel = SignupSuccess303RequestModel(password: password,token: accessToken)
        
        networkManager?.request(request: Router.perform303SignUpSuccess(requestModel), type: ResponseSource<SignInResponseModel>.self, completionHandler: { result in
            self.signUpSuccessResponseModel = (result as? SignInResponseModel)!
            responseCallBack()
        },completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)
        
        
    }
}


