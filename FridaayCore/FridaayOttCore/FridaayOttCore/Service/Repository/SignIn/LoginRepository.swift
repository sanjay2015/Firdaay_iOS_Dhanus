//
//  LoginRepository.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 30/08/23.
//

import Foundation

class LoginRepository: LoginDataSource {
    
    
    @Inject
    private var networkManager: NetworkProtocol!
    var loginResponseModel:SignInResponseModel?
    
    func getLoginResponseModel() -> SignInResponseModel {
        return loginResponseModel!
    }
    
    func ottAppLogin(deviceToken:String, emailId: String, password: String, responseCallBack: @escaping  ()->Void,errorResponseCallBack: @escaping  (ErrorResponseModel)->Void) {
        
        print("Trigger LoginRepository")
        let requestModel = SignInRequestModel(user_name: emailId, password: password, device_token: deviceToken)
        
        networkManager?.request(request: Router.performLogin(requestModel), type: ResponseSource<SignInResponseModel>.self, completionHandler: { result in
            self.loginResponseModel = (result as? SignInResponseModel)!
            print("Token From Login Response \(self.loginResponseModel?.token ?? "")")
            responseCallBack()
        },completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    
}
