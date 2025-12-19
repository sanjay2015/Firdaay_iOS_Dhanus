//
//  StoreVideoWatchTimeDataSource.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 27/06/24.
//



import Foundation


protocol StoreVideoWatchTimeDataSource: AnyObject { 
    
    func storeVideoWatchTimeRepsonseModel() -> StoreVideoWatchTimeResponseModel
    
    func storeVideoWatchTime(viewer_id: String,video_id: String,sub_video_id: String,watch_time: TimeInterval,device_id: String,status: String,source: String,responseCallBack: @escaping ()->Void , errorResponseCallBack: @escaping (ErrorResponseModel)->Void)
}
