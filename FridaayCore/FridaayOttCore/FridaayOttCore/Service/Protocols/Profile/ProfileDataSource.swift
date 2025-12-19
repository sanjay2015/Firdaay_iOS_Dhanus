//
//  ProfileDataSource.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 07/09/23.
//

import Foundation
protocol ProfileDataSource: AnyObject {
    func getProfileResponseModel()->ProfileResponseModel

    func getProfile(responseCallBack: @escaping ()->Void,errorResponseCallBack: @escaping  (ErrorResponseModel)->Void)
}
