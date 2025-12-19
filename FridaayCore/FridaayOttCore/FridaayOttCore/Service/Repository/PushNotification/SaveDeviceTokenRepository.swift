//
//  SaveDeviceTokenRepository.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 02/07/24.
//

import Foundation

class SaveDeviceTokenRepository: SaveDeviceTokenDataSource {
    
    @Inject
    private var networkManager: NetworkProtocol!
    
    var saveDeviceTokenResponseModel: SaveDeviceTokenResponseModel?
    
    func saveDeviceTokenRepsonseModel() -> SaveDeviceTokenResponseModel {
        return saveDeviceTokenResponseModel!
    }
    
    func saveDeviceToken(FCMTOKEN: String, device: String, userToken: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger Save Device Token Repository >>>> ")
        let saveDeviceTokenRequestModel = SaveDeviceTokenRequestModel(FCMTOKEN: FCMTOKEN, device: device, userToken: userToken)
        
        networkManager.request(request: Router.performSaveDeviceToken(saveDeviceTokenRequestModel), type: ResponseSource<SaveDeviceTokenResponseModel>.self, completionHandler: {result in
            self.saveDeviceTokenResponseModel = (result as? SaveDeviceTokenResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)}, isShowLoader: true, ignoreErrorCode: 0)
    }

}
