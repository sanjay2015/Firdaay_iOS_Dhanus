//
//  AddProfileDataSource.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 12/09/23.
//

import Foundation

protocol AddProfileDataSource: AnyObject {
    func addProfileRepsonseModel() -> AddProfileResponseModel
    
    func addProfile(name: String,kids: String,icon: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
    
//    func editProfileRepsonseModel() -> EditProfileResponseModel
    
    func editProfile(profile_name: String,kids: String,icon: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
