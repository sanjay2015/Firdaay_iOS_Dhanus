//
//  StoreVideoWatchViewModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 27/06/24.
//

import Foundation


public class StoreVideoWatchViewModel: BaseViewModel{
    
    @Inject
    var storeVideoWatchDataSource: StoreVideoWatchTimeDataSource?
    
    @Inject
    var userDefaults: UserDefaultSource
    
    @Published  var storeVideoWatchTimeResponseModel: StoreVideoWatchTimeResponseModel?
    
    @Published public var viewer_id:String = ""
    @Published public var video_id:String = ""
    @Published public var sub_video_id:String = ""
    @Published public var watch_time:TimeInterval = 0
    @Published public var device_id:String = ""
    @Published public var status:String = "active"
    @Published public var source:String = "ios"
    
    @Published public var isShowLoaderView:Bool = false
    
    public override init() {
        super.init()
        viewer_id = Resolver.shared.resolve(UserDefaultSource.self).memberId
        device_id = Resolver.shared.resolve(UserDefaultSource.self).fcmToken
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
    }
    
    //STORE VIDEO WATCH TIME API >>>>>>>>>
    
    public func callStoreVideoWatchTime(video_id:String,sub_video_id:String,watch_time:TimeInterval,viewCallBack:@escaping ()->Void,viewErrorCallBack:@escaping (ErrorResponseModel)->Void){
        loaderCallabck = { show in
            self.isShowLoaderView = show
        }
        storeVideoWatchDataSource?.storeVideoWatchTime(viewer_id: viewer_id, video_id: video_id, sub_video_id: sub_video_id, watch_time: watch_time, device_id: device_id, status: status, source: source, responseCallBack: {
            self.storeVideoWatchTimeResponseModel = self.storeVideoWatchDataSource?.storeVideoWatchTimeRepsonseModel()
            print("Store Video Watch Time called")
            viewCallBack()
        }, errorResponseCallBack: {errorData in
            viewErrorCallBack(errorData)
        })
    }
    
    
}
