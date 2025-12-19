//
//  EditProfileDataSource.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 14/09/23.
//

import Foundation

protocol EditProfileDataSource: AnyObject {
    func editProfileRepsonseModel() -> EditProfileResponseModel
    
    func editProfile(profile_name: String,kids: String,icon: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
