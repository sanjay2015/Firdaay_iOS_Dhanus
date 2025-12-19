//
//  NotificationManager.swift
//  FridaayMobile
//
//  Created by Inovatrik on 12/08/24.
//

import Foundation
import UserNotifications

struct GlobalResources {
    static var shared = GlobalResources()
    
    lazy var notificationManager: NotificationManager = {
        print("Performing expensive computation")
        return NotificationManager()
    }()
}


class NotificationManager: ObservableObject{
    @Published private(set) var hasPermission = false
    @Published var navigateToScreen: String? = nil
    @Published var lastNotification: [String: Any]?
    @Published var videoId: String? = nil
    @Published var subVideoId: String? = nil
    @Published var categoryId: String? = nil
    @Published var view: String? = nil
    @Published var isSignedIn: Bool = false
    @Published var isProfileSelected: Bool = false
    @Published var notificationCode: Int = 0
    
    init() {
        Task{
            NotificationCenter.default.addObserver(self, selector: #selector(handleNotification(_:)), name: Notification.Name("didReceiveNotification"), object: nil)
            await getAuthStatus()
            print("INIT Navigate to screen value -> \(navigateToScreen ?? "no value from onInit")")
        }
    }
    
    func request() async{
        do {
            try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound])
            await getAuthStatus()
        } catch{
            print(error)
        }
    }
    
    func getAuthStatus() async {
        let status = await UNUserNotificationCenter.current().notificationSettings()
        switch status.authorizationStatus {
        case .authorized, .ephemeral, .provisional:
            hasPermission = true
        default:
            hasPermission = false
        }
    }
    
    @objc private func handleNotification(_ notification: Notification) {
        if let userInfo = notification.userInfo as? [String: Any] {
            lastNotification = userInfo
            handleNotificationData(userInfo)
        }
    }
    
    public func handleNotificationData(_ userInfo: [String: Any]) {
        if let navigate = userInfo["navigate"] as? String, let videoId = userInfo["video_id"] as? String, let subVideoId = userInfo["sub_video_id"] as? String, let categoryId = userInfo["category_id"] as? String, let view = userInfo["view"] as? String  {
            self.navigateToScreen = navigate
            self.videoId = videoId
            self.subVideoId = subVideoId
            self.categoryId = categoryId
            self.view = view
        }
    }
    
    func handleNotification(userInfo: [AnyHashable: Any]) {
        if let view = userInfo["view"] as? String {
            DispatchQueue.main.async {
                self.navigateToScreen = view
                print("Notification Manager screen handleNotification value -> \(self.navigateToScreen ?? "")")
            }
        }
    }
    
    var viewName:String{
        get {
            navigateToScreen ?? ""
        }
        set(navigate){
            navigateToScreen = navigate
        }
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        let userInfo = response.notification.request.content.userInfo
        if let navigate = userInfo["navigate"] as? String, let videoId = userInfo["video_id"] as? String, let subVideoId = userInfo["sub_video_id"] as? String, let categoryId = userInfo["category_id"] as? String, let view = userInfo["view"] as? String{
            self.navigateToScreen = navigate
            self.videoId = videoId
            self.subVideoId = subVideoId
            self.categoryId = categoryId
            self.view = view
        }
        completionHandler()
    }
    
    public func clearNotificationDetails() {
        navigateToScreen = ""
        videoId = ""
        subVideoId = ""
        categoryId = ""
        view = ""
        print("Clear Notification Details called >>>>")
    }
}
