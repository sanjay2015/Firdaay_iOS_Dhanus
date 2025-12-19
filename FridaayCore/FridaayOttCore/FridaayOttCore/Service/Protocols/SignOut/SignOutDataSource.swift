//
//  SignOutDataSource.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 26/07/24.
//

import Foundation

protocol SignOutDataSource: AnyObject {
    
    //SUBSCRIPTION
    
    func signOutResponseModel()-> SignOutReponseModel?
     
    func signOut(responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
