//
//  MovieInfoGetVideoByIdRequestModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 28/09/23.
//

import Foundation

struct MovieInfoGetVideoByIdRequestModel: Codable {
    var viewer_id: String
    var video_id: String
    var sub_video_id: String
    var device_id: String
}
