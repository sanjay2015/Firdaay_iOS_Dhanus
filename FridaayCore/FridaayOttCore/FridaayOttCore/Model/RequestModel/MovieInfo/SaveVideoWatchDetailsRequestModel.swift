//
//  SaveVideoWatchDetailsRequestModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 08/02/24.
//

import Foundation


struct SaveVideoWatchDetailsRequestModel: Codable {
    var viewer_id: String
    var video_id: String
    var sub_video_id: String
}
