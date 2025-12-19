//
//  GetVideoByIdRequestModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 19/09/23.
//

import Foundation

struct GetVideoByIdRequestModel: Codable {
    var viewer_id: String
    var video_id: String
    var sub_video_id: String
}
