//
//  VideoByCategoryRequestModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 19/09/23.
//

import Foundation

struct VideoByCategoryRequestModel: Codable {
    var category_id: String
    var genres: String
    var type: String
    var viewer_id: String
}
