//
//  AddProfileRepository.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 12/09/23.
//

import Foundation

class AddProfileRepository: AddProfileDataSource {
    
    
   
    @Inject
    private var networkManager: NetworkProtocol!
    var postAddProfileRepsoneModel: AddProfileResponseModel?
    
    func addProfileRepsonseModel() -> AddProfileResponseModel {
        return postAddProfileRepsoneModel!
    }
    
    
    
    func addProfile(name: String,kids: String,icon: String,responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Add ProfileRepository")
        let addProfileRequestModel = AddProfileRequestModel(name: name, kids: kids, icon: icon)
        
        networkManager.request(request: Router.performAddProfile(addProfileRequestModel), type: ResponseSource<AddProfileResponseModel>.self, completionHandler: {result in
            self.postAddProfileRepsoneModel = (result as? AddProfileResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
    func editProfile(profile_name: String, kids: String, icon: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Edit ProfileRepository")
        let addProfileRequestModel = EditProfileRequestModel(profile_name: profile_name, kids: kids, icon: icon)
        
        networkManager.request(request: Router.performUpdateProfile(addProfileRequestModel), type: ResponseSource<AddProfileResponseModel>.self, completionHandler: {result in
            self.postAddProfileRepsoneModel = (result as? AddProfileResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
}
