//
//  ProfileRepository.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 07/09/23.
//

import Foundation

class ProfileRepository: ProfileDataSource {
    
    @Inject
    private var networkManager: NetworkProtocol!
    var profileResponseModel:ProfileResponseModel?
    
    
    func getProfileResponseModel() -> ProfileResponseModel {
        return profileResponseModel!
    }
    
    func getProfile(responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        
        networkManager?.request(request: Router.getProfile, type: ResponseSource<ProfileResponseModel>.self, completionHandler: { result in
            self.profileResponseModel = (result as? ProfileResponseModel)!
            print("Profile Repo Model>>  \(String(describing: self.profileResponseModel?.member?.count))")
            responseCallBack()
        },completionErrorHandler: {errorData in
            errorResponseCallBack(errorData)
        }, isShowLoader: true,ignoreErrorCode: 0)
        
    }
    
    
}
