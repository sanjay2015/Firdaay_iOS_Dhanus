//
//  StoreVideoWatchTimeResponseModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 27/06/24.
//

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let storeVideoWatchTimeResponseModel = try? JSONDecoder().decode(StoreVideoWatchTimeResponseModel.self, from: jsonData)

import Foundation

// MARK: - StoreVideoWatchTimeResponseModel
struct StoreVideoWatchTimeResponseModel: ApiResponseDecodable {
    
    static var codingKey: String{
        return "body"
    }
    
    let watchTime: Double?

    enum CodingKeys: String, CodingKey {
        case watchTime = "watch_time"
    }
}

