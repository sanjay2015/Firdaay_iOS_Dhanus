//
//  LoginVIewModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 24/08/23.
//

import Foundation
import Alamofire
import Swinject
import UIKit

public class SignInViewModel: BaseViewModel{
    
    @Inject
    var loginDataSource: LoginDataSource?
    @Inject
    var userDefaults: UserDefaultSource?
    @Published  public var emailId:String  = ""
    @Published  public  var passwordStr:String = ""
    

    
    @Published public  var isSecure: Bool = true
    @Published public   var passwordReturnText = ""
    @Published public   var isSecured  = true
    
    @Published public var isSignInNavigation = false
    
    @Published  public  var isShowLoaderView:Bool = false
    var deviceToken:String = "";

    
    public override init() {
        super.init()
        loaderCallabck = { show in
          self.isShowLoaderView = show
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
    
    public func callPerformLogin(viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
//        loaderCallabck = { show in
//          self.isShowLoaderView = show
//        }
        loginDataSource?.ottAppLogin(deviceToken:deviceToken, emailId: emailId, password: passwordStr, responseCallBack:{
            print("enter success call")
            self.isSignInNavigation = true
            self.processResponse()
            viewCallBack()
        },errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
        
    }
    func processResponse(){
        
        userDefaults?.userVisitedOnboarding = true
        userDefaults?.accessToken = (loginDataSource?.getLoginResponseModel().token) ?? ""
        userDefaults?.userId = (loginDataSource?.getLoginResponseModel().customerData?.id) ?? ""
        userDefaults?.userName = (loginDataSource?.getLoginResponseModel().customerData?.name) ?? ""
    }
    
    
    public func loginValidation() -> String? {
//        print("\(emailId)  Enter value's \(passwordStr)")
        if Int(emailId) != nil {
            if emailId.isEmpty {
                return "phone is empty"
            }
            if emailId.count < 10{
                return "Phone Num should be 10 character long"
            }
            if emailId.count > 10{
                return "Phone Number is more than 10 digits"
            }
            
            if passwordStr.isEmpty {
                return "Password is empty"
            }
            
            if passwordStr.count < 6 {
                return "Password should be 6 character long"
            }
        } else {
            if emailId.isEmpty {
                return "Email is empty"
            }
            if emailId.isValidEmail == false{
                return "Email is invalid"
            }
            
            if passwordStr.isEmpty {
                return "Password is empty"
            }
            
            if passwordStr.count < 6 {
                return "Password should be 6 character long"
            }
        }
        
        return nil
    }
    
}


