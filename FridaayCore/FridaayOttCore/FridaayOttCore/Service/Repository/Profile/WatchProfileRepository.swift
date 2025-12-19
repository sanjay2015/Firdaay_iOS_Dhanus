//
//  WatchProfileRepository.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 13/09/23.
//

import Foundation


class WatchProfileRepository: WatchProfileDataSource {
   
    @Inject
    private var networkManager: NetworkProtocol!
    var getWatchProfileRepsoneModel: WatchProfileResponseModel?
    
    func watchProfileRepsonseModel() -> WatchProfileResponseModel {
        return getWatchProfileRepsoneModel!
    }
    
    
    
    func watchProfile(viewerId: String,responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Trigger WatchProfileRepository")
//        let watchProfileRequestModel = WatchProfileRequestModel()
        
        networkManager.request(request: Router.performWatchProfile(viewerId), type: ResponseSource<DeleteProfileResponseModel>.self, completionHandler: {result in
            self.getWatchProfileRepsoneModel = (result as? WatchProfileResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)}, isShowLoader: true,ignoreErrorCode: 0)
    }
    
}
