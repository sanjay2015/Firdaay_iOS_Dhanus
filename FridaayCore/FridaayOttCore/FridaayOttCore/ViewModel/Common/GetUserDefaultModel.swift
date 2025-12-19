//
//  ShowCaseViewModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 06/09/23.
//

import Foundation

public class GetUserDefaultModel: ObservableObject {
    
    @Inject
    var userDefaults: UserDefaultSource?
    
    public init()
    {
        
    }
    
    public func getUserVisitOnboardingStatus()->Bool
    {
        userDefaults?.userVisitedOnboarding ?? false
    }
    public func setUserVisitOnboardingStatus()
    {
        userDefaults?.userVisitedOnboarding = true
    }
    public func getToken()->String
    {
        userDefaults?.accessToken ?? ""
    }
    public func getDeviceToken()->String
    {
        userDefaults?.deviceToken ?? ""
    }
    
    public func getUserId()->String
    {
        userDefaults?.userId ?? ""
    }
    
    public func getSignUpEmailId()->String
    {
        userDefaults?.signUpEmailId ?? ""
    }
    
    public func removeSignUpEmailId()
    {
        userDefaults?.signUpEmailId = ""
    }
    
    
    public func setMemberId(memberId:String)
    {
        userDefaults?.memberId = memberId
        
    }
    
    public func removeSessionInfo()
    {
        userDefaults?.clearSessionInfo()
        
    }
    
    public func getFcmToken()->String
    {
        userDefaults?.fcmToken ?? ""
    }
    
    public func getSelectedUserName()->String
    {
        userDefaults?.selectedUserName ?? ""
    }
}
