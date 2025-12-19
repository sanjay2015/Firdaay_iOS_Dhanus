//
//  SceneDelegate.swift
//  FridaayTv
//
//  Created by Inovatrik on 21/11/23.
//

import UIKit
import SwiftUI
import FridaayOttCore

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    static var appOpenPosition:Int = 0
    static var homeViewOpened:Bool = false
    @Inject
    var userDefaults: UserDefaultSource?
    var window: UIWindow?
    static  var onResumeCallBack : ()->Void = {}
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        if let uuid = UIDevice.current.identifierForVendor?.uuidString {
                  userDefaults?.deviceToken = (uuid)
            printLog("UUID >>> \(uuid)")
              }

        NetworkManagerTest.shared.startMonitoring(callback: { value in
            print("network value --> \(value)")
            if(!value){
             
                    let jsonString = """
                    {
                        "errorMessage": "John",
                        "errorCode": 201,
                        "errorStatusInt": 201
                    }
                    """
                   
              
                if let jsonData = jsonString.data(using: .utf8) {
                    let decoder = JSONDecoder()
                    do {
                        let myModel = try decoder.decode(ErrorResponseModel.self, from: jsonData) // Provide jsonData as 'from'
                        print(myModel)
                        let hostingController = UIHostingController(rootView:ErrorAlertTvView(errorResponeModel: myModel))
                        mainNavigationController.viewControllers.append(hostingController)
                        
                    } catch {
                        print("Error decoding JSON: \(error)")
                    }
                }
//                var netWorkerrorRes: ErrorResponseModel = ErrorResponseModel( errorMessage: "", errorCode: 201, errorStatusInt: 888)
            }
        })

        
        
        let window = UIWindow(windowScene: windowScene)
        let viewController = LoginViewController()
        //        let parentView = ParentView()
        //        @State var getEmailString : String = "sdm@gg.com"
        //        let hostingView = UIHostingController(rootView: OtpVerifyView(emailAddress: $getEmailString))
        //        let commonView =  CommonNavigation(screenName: .signin,navEnable:true ,currentView: AnyView(ContentView()))
        let hostingView = UIHostingController(rootView: SignInTvView())
        alertCallabck = {errorResponseModel in
            print("ALERT ERROR CALLED value ..")

            
            let hostingController = UIHostingController(rootView:ErrorAlertTvView(errorResponeModel: errorResponseModel))
            mainNavigationController.viewControllers.append(hostingController)
        }
        mainNavigationController = UINavigationController(rootViewController: viewController)
        mainNavigationController.navigationBar.tintColor = .white
        mainNavigationController.isNavigationBarHidden = true
//        mainNavigationController.navigationItem.hidesBackButton = true
//        mainNavigationController.navigationItem.setHidesBackButton(true, animated: true)
        print("print value ..")
        
        //        initNavigationControl = { show in
        //            print("init navigation flow called ..\(show)")
        ////            parentView.showLoaderView( show: show)
        //            if(show){
        //                mainNavigationController.viewControllers.append(_profileView)
        //            }else{
        //                mainNavigationController.viewControllers.append(hostingView)
        //            }
        //
        //        }
        mainNavigationController.viewControllers.append(hostingView)
        window.rootViewController = mainNavigationController
        window.makeKeyAndVisible()
        self.window = window
        
    }
    
    func sceneDidDisconnect(_ scene: UIScene) {
        printLog("sceneDidDisconnect \(scene)")
        
    }
    
    func sceneDidBecomeActive(_ scene: UIScene) {
        if(SceneDelegate.homeViewOpened)
        {
            SceneDelegate.appOpenPosition = SceneDelegate.appOpenPosition + 1
        }
        SceneDelegate.onResumeCallBack()
        
    }
    
    func sceneWillResignActive(_ scene: UIScene) {
        printLog("sceneWillResignActive \(scene)")
        
    }
    
    func sceneWillEnterForeground(_ scene: UIScene) {
        printLog("sceneWillEnterForeground \(scene)")
        
    }
    
    func sceneDidEnterBackground(_ scene: UIScene) {
        printLog("sceneDidEnterBackground \(scene)")
        
    }
    
    
}


