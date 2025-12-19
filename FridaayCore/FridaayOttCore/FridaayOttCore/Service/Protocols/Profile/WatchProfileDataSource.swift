//
//  WatchProfileDataSource.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 13/09/23.
//

import Foundation

protocol WatchProfileDataSource: AnyObject {
    func watchProfileRepsonseModel() -> WatchProfileResponseModel
    
    func watchProfile(viewerId: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
