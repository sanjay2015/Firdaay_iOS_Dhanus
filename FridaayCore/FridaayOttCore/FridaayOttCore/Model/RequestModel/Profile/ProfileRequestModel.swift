//
//  ProfileDetailsRequestModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 30/08/23.
//

import Foundation


struct ProfileRequestModel: Codable {
    var checkIn, checkOut: String
    var latitude, longitude: Double?
    var radius: Double
}
