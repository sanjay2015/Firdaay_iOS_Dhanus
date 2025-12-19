//
//  DeleteProfileRepository.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 13/09/23.
//

import Foundation

class DeleteProfileRepository: DeleteProfileDataSource {
   
    @Inject
    private var networkManager: NetworkProtocol!
    var getDeleteProfileRepsoneModel: DeleteProfileResponseModel?
    
    func deleteProfileRepsonseModel() -> DeleteProfileResponseModel {
        return getDeleteProfileRepsoneModel!
    }
    
    
    
    func deleteProfile(userId: String,responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger DeleteProfileRepository userId -->  \(userId)")
        
        networkManager.request(request: Router.performDeleteProfile(userId), type: ResponseSource<DeleteProfileResponseModel>.self, completionHandler: {result in
            self.getDeleteProfileRepsoneModel = (result as? DeleteProfileResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
}
