//
//  LandingUIView.swift
//  MobileOTT
//
//  Created by Uthiramoorthy Manickam on 29/08/23.
//

import SwiftUI
import FridaayOttCore

struct LandingUIView: View {
    
 var profileImageUrl: String
 var profileName: String
    @Inject
    var userDefaults: UserDefaultSource

    
    init(_ profileImageUrl: String, _ profileName: String) {
        self.profileImageUrl = profileImageUrl
        self.profileName = profileName
        userDefaults.selectedUserName = self.profileName
        printLog("select Image URL --> \(self.profileImageUrl) >> select Profile Name -> \(self.profileName) >>>> \(userDefaults.selectedUserName)")
        let navigationBarAppearance = UINavigationBarAppearance()
           navigationBarAppearance.configureWithOpaqueBackground()
           navigationBarAppearance.titleTextAttributes = [
               NSAttributedString.Key.foregroundColor : UIColor.white
           ]
           navigationBarAppearance.backgroundColor = UIColor.clear
           UINavigationBar.appearance().standardAppearance = navigationBarAppearance
           UINavigationBar.appearance().compactAppearance = navigationBarAppearance
           UINavigationBar.appearance().scrollEdgeAppearance = navigationBarAppearance
        let tabBarApperance = UITabBarAppearance()
           tabBarApperance.configureWithOpaqueBackground()
           tabBarApperance.backgroundColor = UIColor.black
           UITabBar.appearance().scrollEdgeAppearance = tabBarApperance
           UITabBar.appearance().standardAppearance = tabBarApperance
    }
    var body: some View {
        TabView {
            HomeView(profileImageUrl:profileImageUrl,profileImageName: userDefaults.selectedUserName).tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            SearchUIView(imageFromLanding: profileImageUrl)
            MyWishListView(imageToHome: profileImageUrl,nameToHome: profileName)
            ProfileAndSignoutView(selectedProfileImageUrl: profileImageUrl,selectedProfileName: profileName)
//            ProfileAndSignoutView()
        }
        .edgesIgnoringSafeArea([])
        .accentColor(.white)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
    }
}

//struct LandingUIView_Previews: PreviewProvider {
//    static var previews: some View {
//        LandingUIView()
//    }
//}


