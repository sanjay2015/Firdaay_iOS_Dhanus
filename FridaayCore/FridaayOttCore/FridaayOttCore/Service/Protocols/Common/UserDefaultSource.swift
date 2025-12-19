//
//  UserDefaultSource.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 05/09/23.
//

import Foundation

public protocol UserDefaultSource {
    
    var accessToken: String { get set}
    var deviceToken: String { get set}
    var userId: String { get set}
    var memberId: String { get set}
    var userName: String { get set}
    var signUpEmailId: String { get set}
    var userVisitedOnboarding: Bool { get set}
    func clearSessionInfo()
    var fcmToken: String { get set}
    var selectedUserName: String { get set}
}
