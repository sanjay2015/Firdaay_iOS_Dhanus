import Foundation

public enum UserDefaultsKey: String, CaseIterable {
    case deviceToken = "deviceToken"
    case preferredLang = "preferredLang"
    case accessToken = "accessToken"
    case viewerID = "viewerID"
    case customerData = "customerData"
    case userVisitedOnboarding = "userVisitedOnboarding"
    case fcmToken = "fcmToken"
    case selectedUserName = "selectedUserName"
}

public protocol UserDefaultsProtocol {
    var userDefault: UserDefaults { get }
    func setValue(_ value: Any?, forKey key: UserDefaultsKey)
    func value(forKey key: UserDefaultsKey) -> Any?
    func object(forKey key: UserDefaultsKey) -> Any?
    func setValue(_ value: [String: String], forKey key: String)
    func getValue(forKey key: String) -> [String: String]?
    func deleteValue(forKey key: String)
    func deleteAll()
}

public extension UserDefaultsProtocol {
    func setValue(_ value: Any?, forKey key: UserDefaultsKey) {
        userDefault.setValue(value, forKey: key.rawValue)
        userDefault.synchronize()
    }

    func value(forKey key: UserDefaultsKey) -> Any? {
        return userDefault.value(forKey: key.rawValue)
    }

    func object(forKey key: UserDefaultsKey) -> Any? {
        return userDefault.object(forKey: key.rawValue)
    }
    func setValue(_ value: [String: String], forKey key: String) {
        userDefault.set(value, forKey: key)
        userDefault.synchronize()
    }
    func getValue(forKey key: String) -> [String: String]? {
        return userDefault.object(forKey: key) as? [String: String]
    }
    func deleteValue(forKey key: String) {
        userDefault.removeObject(forKey: key)
    }
    func deleteAllUserData() {
        for key in UserDefaultsKey.allCases {
            self.deleteValue(forKey: key.rawValue)
        }
    }
    func deleteAll() {
        if let domain = Bundle.main.bundleIdentifier {
            userDefault.removePersistentDomain(forName: domain)
            userDefault.synchronize()
        }
    }
}
