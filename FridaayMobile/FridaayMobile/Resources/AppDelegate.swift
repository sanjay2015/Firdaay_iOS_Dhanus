//
//  AppDelegate.swift
//  MissionOTT
//
//  Created by Ishika Gupta on 02/03/2023.
//

import UIKit
import CoreData
import FirebaseCore
import FirebaseMessaging
import FirebaseAnalytics
import UserNotifications
import AppTrackingTransparency
import AdSupport
import FridaayOttCore
import SwiftUI


@main
class AppDelegate: UIResponder, UIApplicationDelegate, MessagingDelegate, UNUserNotificationCenterDelegate {
    
    @Inject var userDefaults: UserDefaultSource?
    var notificationManager : NotificationManager?
    var window: UIWindow?
    
    static var orientationLock = UIInterfaceOrientationMask.portrait {
        didSet {
            if #available(iOS 16.0, *) {
                UIApplication.shared.connectedScenes.forEach { scene in
                    if let windowScene = scene as? UIWindowScene {
                        windowScene.requestGeometryUpdate(.iOS(interfaceOrientations: orientationLock))
                    }
                }
                UIViewController.attemptRotationToDeviceOrientation()
            } else {
                if orientationLock == .landscape {
                    UIDevice.current.setValue(UIInterfaceOrientation.landscapeRight.rawValue, forKey: "orientation")
                } else {
                    UIDevice.current.setValue(UIInterfaceOrientation.portrait.rawValue, forKey: "orientation")
                }
            }
        }
    }

    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        return AppDelegate.orientationLock
    }
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        notificationManager = NotificationManager()
        application.registerForRemoteNotifications()
        let center = UNUserNotificationCenter.current()
        FirebaseApp.configure()
        requestNotificationAuthorization(application)
        UNUserNotificationCenter.current().delegate = self
        Analytics.setAnalyticsCollectionEnabled(true)
        Messaging.messaging().delegate = self
        center.delegate = self
       
        center.requestAuthorization(options:[.badge, .alert, .sound]) { (granted, error) in

            // If granted comes true you can enabled features based on authorization.
            print(" requestAuthorization called \(granted)  error data \(error)")
            guard granted else { return }
            DispatchQueue.main.async {
                application.registerForRemoteNotifications()
            }
        }
        PreferenceManager.shared.setDeviceToken(token: "")
        // Delay the request for tracking permission slightly to ensure it doesn't interfere with the app's launch
               DispatchQueue.main.asyncAfter(deadline: .now() + 4) {
                   print("Eneterd requestTrackingPermission >>>>")
//                   self.requestTrackingPermission()
                   print("Called requestTrackingPermission >>>>")
               }
        
        // Set up the initial view controller
        let contentView = ContentView()

              // Create the window
              if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                  let window = UIWindow(windowScene: windowScene)
                  window.rootViewController = UIHostingController(rootView: contentView)
                  self.window = window
                  window.makeKeyAndVisible()
              }
        
        

        return true
    }
    
    func requestNotificationAuthorization(_ application: UIApplication) {
         let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
         UNUserNotificationCenter.current().requestAuthorization(options: authOptions) { granted, error in
             print("Permission granted: \(granted)")
             guard granted else { return }
             DispatchQueue.main.async {
                 application.registerForRemoteNotifications()
             }
         }
     }
    
    func requestTrackingPermission() {
       
            ATTrackingManager.requestTrackingAuthorization { status in
                // Handle the tracking authorization status
                switch status {
                case .authorized:
                    print("Tracking authorized")
                case .denied:
                    print("Tracking denied")
                case .restricted:
                    print("Tracking restricted")
                case .notDetermined:
                    print("Tracking not determined")
                @unknown default:
                    print("Unknown tracking status")
                }
            }
        
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        print("userNotificationCenter Sounds >>>")
            completionHandler([.alert, .badge, .sound])
        }
    
    // Handle notification response
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        let userInfo = response.notification.request.content.userInfo
        appNotificationManager().handleNotification(userInfo: userInfo)
        // Handle the notification content here
        print("userNotificationCenter Did receive >>> \(userInfo)")
        print("userNotificationCenter Did receive View >>> \(userInfo ["view"] ?? "")")
        if let navigate = userInfo["navigate"] as? String, let contentID = userInfo["content_id"] as? String {
//            self.navigateToScreen = navigate
//            self.contentID = contentID
        }
        if let aps = userInfo["aps"] as? [String: AnyObject] {
                    if let alert = aps["alert"] as? [String: AnyObject] {
                        let title = alert["title"] as? String
                        let body = alert["categoryID"] as? String
                        print("Notification Title: \(title ?? "")")
                        print("Notification Body APS: \(aps)")
                        appNotificationManager().videoId = userInfo ["videoId"] as? String
                        appNotificationManager().subVideoId = userInfo ["subVideoId"] as? String
                        if(userInfo["view"] as! String == "detail"){
                            appNotificationManager().navigateToScreen = userInfo["view"] as? String
                            appNotificationManager().videoId = userInfo["videoId"] as? String
                            appNotificationManager().subVideoId = userInfo["subVideoId"] as? String

                            print("User Info View Value -> \(userInfo["view"] ?? "") && \(userInfo["view"] as! String) && \(appNotificationManager().navigateToScreen ?? "")")
                            print("App delegate view name -> \(appNotificationManager().viewName )")
                            print("Video ID from notification -> \(appNotificationManager().videoId ?? "No video id") -> \(userInfo["videoId"] ?? "")")
                            print("Sub Video ID from notification -> \(appNotificationManager().subVideoId ?? "No sub video id") -> \(userInfo["subVideoId"] ?? "")")
                        }
                    }
                }

                // Handle custom data
                if let customData = userInfo["customKey"] as? String {
                    print("Custom Data: \(customData)")
                }
        handlePushNotification(userInfo: userInfo)
        completionHandler()
    }
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Messaging.messaging().apnsToken = deviceToken
        let token = deviceToken.map { String(format: "%02.2hhx", $0) }.joined()
        print("token One == \(token)")
    }
    func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
        
      
        print("token errror \(error)")
    }
    private func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable: Any],data: Data,fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        handlePushNotification(userInfo: userInfo)
      
        print("token didReceiveRemoteNotification \(data)")
        print("token didReceiveRemoteNotification User Info \(userInfo)")
         application.applicationIconBadgeNumber = 0
                 completionHandler(.newData)
    }
    
    func handlePushNotification(userInfo: [AnyHashable: Any]) {
            // Assuming AppState is accessible via a shared instance or passed properly
            if let navigate = userInfo["view"] as? String {
                appNotificationManager().navigateToScreen = navigate
            }
        }
    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }

       
       
       func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
           if let fcm = Messaging.messaging().fcmToken {
               print("FCM registration token -> ", fcm)
               if(userDefaults?.fcmToken == ""){
                   userDefaults?.fcmToken = fcm
                   print("Saved FCM Token -> \(userDefaults?.fcmToken ?? "")")
               }
           }
       }
    

    // MARK: - Core Data stack

    lazy var persistentContainer: NSPersistentContainer = {
        /*
         The persistent container for the application. This implementation
         creates and returns a container, having loaded the store for the
         application to it. This property is optional since there are legitimate
         error conditions that could cause the creation of the store to fail.
        */
        let container = NSPersistentContainer(name: "MissionOTTModel")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                 
                /*
                 Typical reasons for an error here include:
                 * The parent directory does not exist, cannot be created, or disallows writing.
                 * The persistent store is not accessible, due to permissions or data protection when the device is locked.
                 * The device is out of space.
                 * The store could not be migrated to the current model version.
                 Check the error message to determine what the actual problem was.
                 */
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()

    // MARK: - Core Data Saving support

    func saveContext () {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }
    
    func appNotificationManager() -> NotificationManager  {
//        if (notificationManager == nil) {
////            notificationManager = NotificationManager()
//            print("Notification Manager Initialized >>>>")
//        }
        return GlobalResources.shared.notificationManager
    }
}
