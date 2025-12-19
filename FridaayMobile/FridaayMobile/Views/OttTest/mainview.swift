//
//  mainview.swift
//  FridaayMobile
//
//  Created by InovatrikPc on 19/09/23.
//

import Foundation
import SwiftUI
import FridaayOttCore


//@main
struct AppMainView:App{
    init() {
        
    }
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @Environment(\.scenePhase) private var scenePhase
   
    
    @State private var showError :Bool = false

    var errorResponse:ErrorResponseModel?
    @StateObject var mainViewModel:AppMainViewModel = AppMainViewModel()

    var body: some Scene{
        
        WindowGroup{
            NavigationView{
                ZStack{
                    ContentView()
                    NavigationLink("", destination: AlertUiView(errorResponeModel: mainViewModel.getErrorResponse() ),isActive: $showError)
                  
            }
            }
            .ignoresSafeArea()
            .onAppear(){
               
                mainViewModel.addAlertCallBack(appAlert: {
//                    self.errorResponse = Response
                    self.showError = true
                    printLog(" Add alert callback called  \(showError)  \(mainViewModel.errorResponse)")
                  
                })
            }
          
         
        }.onChange(of: scenePhase) { newValue in
            print("OnChange: main Test: from onChange \(newValue)")
        switch newValue {
            case .active:
                print("OnChange:  main Test: active")
            case .background:
                print("OnChange:  main Test: inactive")
                break
        case .inactive:
            print("OnChange:  main Test: inactive")
        @unknown default:
                print("OnChange: main Test: super")
                break
            }
        }
        
      

        
        
       
        
    }
        
}
