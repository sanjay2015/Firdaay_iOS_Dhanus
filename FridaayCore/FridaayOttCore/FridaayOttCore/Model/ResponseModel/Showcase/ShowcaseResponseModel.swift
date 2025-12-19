//
//  ShowcaseResponseModel.swift
//  FridaayOttCore
//
//  Created by Inovatrik on 08/03/24.
//

import Foundation

// MARK: - ShowcaseResponseModelElement
struct ShowcaseResponseModelElement: ApiResponseDecodable {
    static var codingKey: String{
        return "body"
    }
    
    let img: String?
}

typealias ShowcaseResponseModel = [ShowcaseResponseModelElement]
