//
//  SignUpViewModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 07/09/23.
//

import Foundation
import Alamofire
import Swinject

public class SignUpViewModel: BaseViewModel{
    
    @Inject
    var signUpDataSource: SignUpDataSource?
    @Inject
    var userDefaults: UserDefaultSource?
    @Published  public var emailId:String  = ""
    
    @Published public var isSignUpNavigation = false
    @Published public var saveStatusCode: Int = 0

    @Published  public  var isShowLoaderView:Bool = false
    public override init() {
        super.init()
        loaderCallabck = { show in
            print("call back values called showing \(show) ")
                self.isShowLoaderView = show
        }

    }
    
    public func callPerformSignUp(viewCallBack:@escaping (Int)->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        signUpDataSource?.ottAppSignUp(emailId: emailId, responseCallBack:{status in
            self.isSignUpNavigation = true
            self.saveStatusCode = status
            print("callPerformSignUp >>>>>")
            viewCallBack(status)
        },errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData
            )
            self.saveEmailId(signUpEmailId: self.emailId)
        })
        
    }
    
    private func saveEmailId(signUpEmailId : String){
        print("typed pref email ID --> \(signUpEmailId)")
        userDefaults?.signUpEmailId = signUpEmailId
    }


    public func signUpValidView() -> String? {
        if Int(emailId) != nil {
            if emailId.isEmpty {
                return "phone is empty"
            }
            if self.emailId.count < 10 {
                return "Phone Num should be 10 character long"
            }
            if self.emailId.count > 10 {
                return "Phone Number is more than 10 digits"
            }
            
        } else {
            if emailId.isEmpty {
                return "Email is empty"
            }
            if emailId.isValidEmail == false{
                return "Email is invalid"
            }
        }
        
        return nil
    }

    
}



