//
//  DeleteProfileDataSource.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 13/09/23.
//

import Foundation

protocol DeleteProfileDataSource: AnyObject {
    func deleteProfileRepsonseModel() -> DeleteProfileResponseModel
    
    func deleteProfile(userId: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
