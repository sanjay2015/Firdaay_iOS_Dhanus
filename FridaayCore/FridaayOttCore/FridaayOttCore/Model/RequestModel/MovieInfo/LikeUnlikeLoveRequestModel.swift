//
//  LikeUnlikeLoveRequestModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 21/09/23.
//

import Foundation

struct LikeUnlikeLoveRequestModel: Codable {
    var action_type: String
    var sub_video_id: String
    var video_id: String
    var viewer_id: String
}
