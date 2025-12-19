// swiftlint:disable type_body_length

import UIKit

public class PreferenceManager: UserDefaultsProtocol {
    public var userDefault = UserDefaults.standard
    var userLoggedIn: Bool = false
    
    private init() {}
    public static let shared = PreferenceManager()
//    public func setLocale(localeCode: String) {
//        if localeCode != PreferenceManager.shared.getLocale() {
//            setValue(localeCode, forKey: .preferredLocationLocaleCode)
//        }
//    }
//    public func getLocale() -> String? {
//        return value(forKey: .preferredLocationLocaleCode) as? String
//    }
//    func setPreferedLanguage(code: Languages?) {
//
//        if let languageData = code {
//
//            if let languageCode = code?.languageCode {
//                Bundle.setAppLanguage(lang: languageCode)
//            }
//
//            do {
//                let encoder = JSONEncoder()
//                let data = try encoder.encode(languageData)
//                setValue(data, forKey: .preferredLang)
//
//            } catch {
//                debugPrint("Unable to Encode Language (\(error))")
//            }
//        }
//    }
    
    func setDeviceToken(token: String) {
        setValue(token, forKey: .deviceToken)
    }
    public func getDeviceToken() -> String {
        return value(forKey: .deviceToken) as? String ?? ""
    }
    func setUserVisitOnboarding(isVisited: Bool) {
        setValue(isVisited, forKey: .userVisitedOnboarding)
    }
    public func getUserVisitOnboardingStatus() -> Bool {
        return value(forKey: .userVisitedOnboarding) as? Bool ?? false
    }
    
    func setAccessToken(token: String) {
        setValue(token, forKey: .accessToken)
    }
    public func getAccessToken() -> String {
        return value(forKey: .accessToken) as? String ?? ""
    }
   
    func setViewerID(id: String) {
        setValue(id, forKey: .viewerID)
    }
    public func getViewerID() -> String {
        return value(forKey: .viewerID) as? String ?? ""
    }
    
    func setCustomerFullData(data: [String: Any]) {
        setValue(data, forKey: .customerData)
    }
    public func getCustomerFullData() -> [String: Any] {
        return value(forKey: .customerData) as? [String: Any] ?? [:]
    }
    
    func setFcmToken(token: String) {
        setValue(token, forKey: .fcmToken)
    }
    public func getFcmToken() -> String {
        return value(forKey: .fcmToken) as? String ?? ""
    }
    
    func setSelectedUserName(token: String) {
        setValue(token, forKey: .selectedUserName)
    }
    public func getSelectedUserNam() -> String {
        return value(forKey: .selectedUserName) as? String ?? ""
    }
    
    
//    func getPreferedLanguage() -> Languages? {
//        if let data = value(forKey: .preferredLang) as? Data {
//            do {
//                let decoder = JSONDecoder()
//                let language = try decoder.decode(Languages.self, from: data)
//                return language
//
//            } catch {
//                debugPrint("Unable to Decode Language (\(error))")
//            }
//        }
//
//        return nil
//    }
    
    func convertToDictionary(text: String) -> [String: Any]? {
        if let data = text.data(using: .utf8) {
            do {
                return try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
            } catch {
                debugPrint(error.localizedDescription)
            }
        }
        return nil
    }
}
