//
//  SignUpRepository.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 07/09/23.
//

import Foundation

class SignUpRepository: SignUpDataSource {
    
    @Inject
    private var netWorkProtocol:NetworkProtocol!
    
    var signUpResponseModel:SignUpResponseModel?
    
    func getSignUpResponseModel() -> SignUpResponseModel {
        return signUpResponseModel!
    }
    
    func ottAppSignUp(emailId: String, responseCallBack: @escaping (Int) -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        
        print("Trigger SignUpRepository")
        
        let requestModel = SignUpRequestModel(user_name: emailId)
        
        netWorkProtocol?.request(request: Router.performSignUp(requestModel), type: ResponseSource<SignUpResponseModel>.self, completionHandler: { result in
            print("SignUp Repo result Log -> \(result)")
            if(result is [String: Any]){
                let data = result as! [String:Any]
                self.signUpResponseModel = (data["data"] as? SignUpResponseModel)!
                responseCallBack(data["Status"] as! Int)
            }else{
                self.signUpResponseModel = (result as? SignUpResponseModel)!
                responseCallBack(200)
            }
        },completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)

        
    }
    
    
}
