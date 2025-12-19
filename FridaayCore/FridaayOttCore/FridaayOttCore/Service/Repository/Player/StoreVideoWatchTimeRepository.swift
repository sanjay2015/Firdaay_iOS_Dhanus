//
//  StoreVideoWatchTimeRepository.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 27/06/24.
//

import Foundation

class StoreVideoWatchTimeRepository: StoreVideoWatchTimeDataSource {
   
    
    @Inject
    private var networkManager: NetworkProtocol!
    
    var storeVideoWatchTimeResponseModel: StoreVideoWatchTimeResponseModel?
    
    func storeVideoWatchTimeRepsonseModel() -> StoreVideoWatchTimeResponseModel {
        return storeVideoWatchTimeResponseModel!
    }
    
    func storeVideoWatchTime(viewer_id: String, video_id: String, sub_video_id: String, watch_time: TimeInterval, device_id: String, status: String, source: String, responseCallBack: @escaping () -> Void, errorResponseCallBack: @escaping (ErrorResponseModel) -> Void) {
        print("Store Video Watch Time called >>>> ")
        
        let storeVideoWatchTimeRequestModel = StoreVideoWatchTimeRequestModel(video_id: video_id, sub_video_id: sub_video_id, viewer_id: viewer_id, watch_time: watch_time, device_id: device_id, status: status, source: source)
        
        networkManager.request(request: Router.performStoreVideoWatchTime(storeVideoWatchTimeRequestModel), type: ResponseSource<StoreVideoWatchTimeResponseModel>.self, completionHandler: {result in
            self.storeVideoWatchTimeResponseModel = (result as? StoreVideoWatchTimeResponseModel)
            responseCallBack()
        }, completionErrorHandler: {errorData in errorResponseCallBack(errorData)}, isShowLoader: true, ignoreErrorCode: 0)
    }
    
}
    
   
   
 
