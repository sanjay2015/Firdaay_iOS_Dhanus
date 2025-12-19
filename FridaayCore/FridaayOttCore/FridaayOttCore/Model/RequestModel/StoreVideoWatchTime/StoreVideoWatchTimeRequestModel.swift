//
//  StoreVideoWatchTimeRequestModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 27/06/24.
//

import Foundation
struct StoreVideoWatchTimeRequestModel: Codable{
    var video_id:String
    var sub_video_id:String
    var viewer_id:String
    var watch_time:TimeInterval
    var device_id:String
    var status:String
    var source:String
}
