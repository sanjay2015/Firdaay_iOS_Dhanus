//
//  UserDefaultManager.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 05/09/23.
//

import Foundation

class UserDefaultManager: UserDefaultSource  {
    let userDefaults =  UserDefaults.standard
    var accessToken: String {
        get {
            do{
                let data = try (userDefaults.string(forKey: UserDefaultKey.accessToken)  ?? "")
                return data
                
            }catch {
                return ""
            }
            
        }
        set {
            userDefaults.setValue(newValue, forKey: UserDefaultKey.accessToken)
            
        }
    }
    
    var deviceToken: String {
        get {
            do{
                let data = try (userDefaults.string(forKey: UserDefaultKey.deviceToken)  ?? "")
                return data
                
            }catch {
                return ""
            }
            
        }
        set {
            userDefaults.setValue(newValue, forKey: UserDefaultKey.deviceToken)
            
        }
    }
    
    var userId: String{
        get {
            
            do{
                let data = try (userDefaults.string(forKey: UserDefaultKey.userId)  ?? "")
                return data
                
            }catch {
                return ""
            }
        }
        set {
            userDefaults.setValue(newValue, forKey: UserDefaultKey.userId)
            
        }
    }
    
    var memberId: String{
        get {
            
            do{
                let data = try (userDefaults.string(forKey: UserDefaultKey.memberId)  ?? "")
                return data
                
            }catch {
                return ""
            }
        }
        set {
            userDefaults.setValue(newValue, forKey: UserDefaultKey.memberId)
            
        }
    }
    
    var userName: String {
        get {
            do{
                let data = try (userDefaults.string(forKey: UserDefaultKey.userName)  ?? "")
                return data
                
            }catch {
                return ""
            }
        }
        set {
            userDefaults.setValue(newValue, forKey: UserDefaultKey.userName)
            
        }
    }
    
    var userVisitedOnboarding: Bool {
        get {
            do{
                let data = try (userDefaults.bool(forKey: UserDefaultKey.userVisitedOnboarding)  )
                return data
                
            }catch {
                return false
            }
        }
        set {
            userDefaults.setValue(newValue, forKey: UserDefaultKey.userVisitedOnboarding)
            
        }
    }
    
    var signUpEmailId: String {
        get {
            do{
                let data = try (userDefaults.string(forKey: UserDefaultKey.signUpEmailId)  ?? "")
                return data
                
            }catch {
                return ""
            }
            
        }
        set {
            userDefaults.setValue(newValue, forKey: UserDefaultKey.signUpEmailId)
            
        }
    }
    
    
    func clearSessionInfo() {
        userDefaults.removeObject(forKey: UserDefaultKey.accessToken)
        userDefaults.removeObject(forKey: UserDefaultKey.deviceToken)
        userDefaults.removeObject(forKey: UserDefaultKey.userId)
        userDefaults.removeObject(forKey: UserDefaultKey.userName)
        userDefaults.removeObject(forKey: UserDefaultKey.userVisitedOnboarding)
        userDefaults.removeObject(forKey: UserDefaultKey.fcmToken)
        userDefaults.removeObject(forKey: UserDefaultKey.selectedUserName)
    }
    
    
    var fcmToken: String {
        get {
            do{
                let data = try (userDefaults.string(forKey: UserDefaultKey.fcmToken)  ?? "")
                return data
                
            }catch {
                return ""
            }
            
        }
        set {
            userDefaults.setValue(newValue, forKey: UserDefaultKey.fcmToken)
            
        }
    }
    
    var selectedUserName: String {
        get {
            do{
                let data = try (userDefaults.string(forKey: UserDefaultKey.selectedUserName)  ?? "")
                return data
                
            }catch {
                return ""
            }
            
        }
        set {
            userDefaults.setValue(newValue, forKey: UserDefaultKey.selectedUserName)
            
        }
    }
}
