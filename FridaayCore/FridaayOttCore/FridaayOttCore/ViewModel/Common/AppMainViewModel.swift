//
//  AppMainViewModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 19/09/23.
//

import Foundation

public class AppMainViewModel:BaseViewModel{
    @Published public var errorResponse:ErrorResponseModel?
    @Published public var appScreens:AppScreens?
    public override init() {
    
    }
 
 public   func addAlertCallBack(appAlert:@escaping ()->Void) {
     alertCallabck = {response in
         self.errorResponse = response
         appAlert()
         
     }
       }
    public  func getErrorResponse()->ErrorResponseModel?
    {
        return errorResponse
    }
}

public enum AppScreens{
    case homeScreen
    case signInScreen
    case signUpScreen
    
}
