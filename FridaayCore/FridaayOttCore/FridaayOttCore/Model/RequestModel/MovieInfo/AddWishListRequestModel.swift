//
//  AddWishListRequestModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 21/09/23.
//

import Foundation


struct AddWishListRequestModel: Codable {
    var sub_video_id: String
    var video_id: String
    var viewer_id: String
}
