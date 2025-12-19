//
//  SearchTitleRequestModel.swift
//  FridaayOttCore
//
//  Created by Uthiramoorthy Manickam on 20/09/23.
//

import Foundation


struct SearchTitleRequestModel: Codable {
    var genres: String
    var language: String
    var preference: String
    var search: String
    var sort_by: String
    var title: String
    var viewer_id: String
}
