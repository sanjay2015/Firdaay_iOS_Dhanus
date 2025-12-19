//
//  SelectProfileView.swift
//  FridaayMobile
//
//  Created by InovatrikPc on 07/09/23.
//

import SwiftUI
import FridaayOttCore

struct SelectProfileView: View {
    
    @StateObject var profileViewModel: ProfileViewModel = ProfileViewModel()
    @ObservedObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    
    @State private var isNavigateToEditProfile = false
    @State private var isNavigateToLandingView = false
    @State private var isNavigateToManageProfile = false
    @State private var isNavigateToNotifications = false
    @State private var countValue:Int = 0
    
    @State var getSelectedIcon = ""
    @State var getSelectedName = ""
    
    @FocusState private var foucsed: Bool
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @State private var isNavigateToMovieInfo = false
    var viewNameFromSigin: String = ""
    var isSignedForNotifcation: Bool = false
    @State private var isNavigateToSubscription = false
    @Inject
    var userDefaults: UserDefaultSource?
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            GeometryReader { geometry in
        ZStack(alignment: .top) {
            Color.black
                .ignoresSafeArea()
            VStack{
                HStack {
                    
                    Image(systemName: "square.and.pencil")
                        .resizable()
                        .foregroundColor(.black)
                        .frame(width: 25,height: 25)
                        .aspectRatio(contentMode: .fit)
                    Spacer()
                    Image("logo_text_ott")
                        .resizable()
                        .renderingMode(.original)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 120, height: 80)
                    Spacer()
                    if(profileViewModel.getProfileMemberItemList().count > 1){
                        Button(action: {
                            isNavigateToManageProfile = true
                        }){
                            Image(systemName: "square.and.pencil")
                                .resizable()
                                .foregroundColor(.white)
                                .frame(width: 25,height: 25)
                                .aspectRatio(contentMode: .fit)
                        }
                    }
                    else{}
                    NavigationLink("", destination: ManageProfileView(),isActive: $isNavigateToManageProfile)
                }
                .frame(width: UIScreen.main.bounds.size.width - 15)
                
                Text("action_whos_watching")
                    .foregroundColor(.white.opacity(0.8))
                    .padding(.top,Constants.kHeight * 0.17)
                    .font(.system(size: 24, weight: .semibold))
                    .padding(.bottom,40)
                
                ScrollView {
                    LazyVGrid(columns: [
                        GridItem(.flexible(minimum: 50, maximum: 150),spacing: 0),
                        GridItem(.flexible(minimum: 50, maximum: 150),spacing: 0),
                        
                    ], spacing: 30) {
                        ForEach(profileViewModel.getProfileMemberItemList().indices, id: \.self) { index in
                            if(profileViewModel.getProfileMemberItemList()[index] == "Add")
                            {
                                VStack {
                                    Button(action: {
                                        isNavigateToEditProfile = true
                                    }){
                                        Image(systemName: "plus")
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 46,height: 46)
                                            .foregroundColor(.white)
                                            .padding(.all,30)
                                            .background(Color(ColorPalette.ott_palette_grey_600))
                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                    }
                                    Text("action_add_profile")
                                        .foregroundColor(.white.opacity(0.8))
                                        .font(.system(size: 14, weight: .semibold))
                                }
                            }else{
                                let item = profileViewModel.getProfileMemberItem(index: index)
                                Button(action: {
                                    //isIconChoosed = true
                                    getUserDefaultModel.setMemberId(memberId: profileViewModel.getProfileMemberId(index: index))
                                    getSelectedIcon = item.icon ?? ""
                                    getSelectedName = item.name ?? ""
                                    appDelegate.appNotificationManager().isProfileSelected = true
                                    
                                    printLog("Navigate to screen value -> \(appDelegate.appNotificationManager().navigateToScreen ?? "")")
                                    printLog("Select profile view value -> \(appDelegate.appNotificationManager().viewName)")
                                    if appDelegate.appNotificationManager().navigateToScreen == "detail" {
                                        appDelegate.appNotificationManager().navigateToScreen = ""
                                        isNavigateToMovieInfo = true
                                        appDelegate.appNotificationManager().notificationCode = 101
                                        printLog("Going to Info screen from profile selection >>>>")
                                    }
                                    else if appDelegate.appNotificationManager().navigateToScreen == "subscription" {
                                        appDelegate.appNotificationManager().navigateToScreen = ""
                                        isNavigateToSubscription = true
                                        appDelegate.appNotificationManager().notificationCode = 102
                                        printLog("Going to Subscription screen from profile selection >>>>")
                                    }
                                    else{
                                        isNavigateToLandingView = true
                                        printLog("Going to Landing screen from profile selection >>>>")
                                    }
                                }){
                                    VStack(alignment: .center)
                                    {
                                        AsyncImage(url: URL(string: (item.icon ?? ""))){phase in
                                            switch phase {
                                            case .empty:
                                                CardShimmerProfileSelection()
                                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                                    .frame(width: 100,height: 100)
                                                    .padding(.leading,10)
                                                //                                                    .padding(.bottom,10)
                                                
                                            case .success(let image):
                                                image
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 100,height: 100)
                                                    .foregroundColor(.white)
                                                    .padding(.all,2)
                                                    .background(Color(ColorPalette.ott_palette_grey_600))
                                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                                
                                            case .failure:
                                                CardShimmerProfileSelection()
                                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                                    .frame(width: 100,height: 100)
                                                    .padding(.leading,10)
                                                    .padding(.bottom,10)
                                            @unknown default:
                                                EmptyView()
                                            }
                                        }
                                        if(item.name == "") {
                                            Text("Fridaay")
                                                .foregroundColor(.black.opacity(0.8))
                                                .font(.system(size: 14,weight: .semibold))
                                                .lineLimit(1)
                                        }else{
                                            Text("\(item.name ?? "")")
                                                .foregroundColor(.white.opacity(0.8))
                                                .font(.system(size: 14,weight: .semibold))
                                                .lineLimit(1)
                                            
                                        }
                                    }
                                    
                                }
                            }
                            
                        }
                        
                        
                    }.focused($foucsed)
                    
                }
                NavigationLink("", destination: EditProfileIView(isShowDeleteOption: false),isActive: $isNavigateToEditProfile)
                NavigationLink( destination: LandingUIView(getSelectedIcon,getSelectedName),isActive: $isNavigateToLandingView){
                    EmptyView()
                }
                
                
                    NavigationLink(
                        destination: MovieDetailUIView(video_id: appDelegate.appNotificationManager().videoId ?? "",sub_video_id: appDelegate.appNotificationManager().subVideoId ?? "", profileImage: getSelectedIcon,selectedEpisodeIndex: 0, userName: getSelectedName),
                        isActive: $isNavigateToMovieInfo
                    ){
                        EmptyView()
                    }
                
                NavigationLink(destination: SubscriptionView(selectedCurrency: .inr,profileImage: getSelectedIcon,profileName: getSelectedName),
                    isActive: $isNavigateToSubscription
                ){
                    EmptyView()
                }
                
            }
        }
        //        .navigationBarTitle("Add Profile")
        //        .navigationBarTitleDisplayMode(.automatic)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        .onAppear(){
            printLog("Select Profile Notification \(appDelegate.appNotificationManager().navigateToScreen ?? "") && viewName -> \(viewNameFromSigin)")
            print("Count -> \(profileViewModel.getProfileMemberItemList().indices)")
            if (!getUserDefaultModel.getToken().isEmpty){
                self.profileViewModel.callGetProfile(viewCallBack: {
                    countValue =  self.profileViewModel.getProfileMemberListCount()
                },viewErrorCallBack:{
                    errorResonse in
                    print(" error values \(errorResonse)")})
            }
            print("ProfileMemberItemList -> \(profileViewModel.getProfileMemberItemList().indices)")
        }
    }
        }else if horizontalSizeClass == .compact {
            GeometryReader { geometry in
        ZStack(alignment: .top) {
            Color.black
                .ignoresSafeArea()
            VStack{
                HStack {
                    
                    Image(systemName: "square.and.pencil")
                        .resizable()
                        .foregroundColor(.black)
                        .frame(width: 25,height: 25)
                        .aspectRatio(contentMode: .fit)
                    Spacer()
                    Image("logo_text_ott")
                        .resizable()
                        .renderingMode(.original)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 120, height: 80)
                    Spacer()
                    if(profileViewModel.getProfileMemberItemList().count > 1){
                        Button(action: {
                            isNavigateToManageProfile = true
                        }){
                            Image(systemName: "square.and.pencil")
                                .resizable()
                                .foregroundColor(.white)
                                .frame(width: 25,height: 25)
                                .aspectRatio(contentMode: .fit)
                        }
                    }
                    else{}
                    NavigationLink("", destination: ManageProfileView(),isActive: $isNavigateToManageProfile)
                }
                .frame(width: UIScreen.main.bounds.size.width - 15)
                
                Text("action_whos_watching")
                    .foregroundColor(.white.opacity(0.8))
                    .padding(.top,40)
                    .font(.system(size: 18, weight: .semibold))
                    .padding(.bottom,40)
                
                ScrollView {
                    LazyVGrid(columns: [
                        GridItem(.flexible(minimum: 50, maximum: 150),spacing: 0),
                        GridItem(.flexible(minimum: 50, maximum: 150),spacing: 0),
                        
                    ], spacing: 30) {
                        ForEach(profileViewModel.getProfileMemberItemList().indices, id: \.self) { index in
                            if(profileViewModel.getProfileMemberItemList()[index] == "Add")
                            {
                                VStack {
                                    Button(action: {
                                        isNavigateToEditProfile = true
                                    }){
                                        Image(systemName: "plus")
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 46,height: 46)
                                            .foregroundColor(.white)
                                            .padding(.all,30)
                                            .background(Color(ColorPalette.ott_palette_grey_600))
                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                    }
                                    Text("action_add_profile")
                                        .foregroundColor(.white.opacity(0.8))
                                        .font(.system(size: 14, weight: .semibold))
                                }
                            }else{
                                let item = profileViewModel.getProfileMemberItem(index: index)
                                Button(action: {
                                    getUserDefaultModel.setMemberId(memberId: profileViewModel.getProfileMemberId(index: index))
                                    getSelectedIcon = item.icon ?? ""
                                    getSelectedName = item.name ?? ""
                                    appDelegate.appNotificationManager().isProfileSelected = true
                                    printLog("Selected User Name -> \(getSelectedName)")
                                    printLog("Navigate to screen value -> \(appDelegate.appNotificationManager().navigateToScreen ?? "")")
                                    printLog("Select profile view value -> \(appDelegate.appNotificationManager().viewName)")
                                    if appDelegate.appNotificationManager().navigateToScreen == "detail" {
                                        appDelegate.appNotificationManager().navigateToScreen = ""
                                        isNavigateToMovieInfo = true
                                        appDelegate.appNotificationManager().notificationCode = 101
                                        printLog("Going to Info screen from profile selection >>>>")
                                    }
                                    else if appDelegate.appNotificationManager().navigateToScreen == "subscription" {
                                        appDelegate.appNotificationManager().navigateToScreen = ""
                                        isNavigateToSubscription = true
                                        appDelegate.appNotificationManager().notificationCode = 102
                                        printLog("Going to Subscription screen from profile selection >>>>")
                                    }
                                    else{
                                        appDelegate.appNotificationManager().navigateToScreen = ""
                                        isNavigateToLandingView = true
                                        printLog("Going to Landing screen from profile selection >>>>")
                                    }
                                }){
                                    VStack(alignment: .center)
                                    {
                                        AsyncImage(url: URL(string: (item.icon ?? ""))){phase in
                                            switch phase {
                                            case .empty:
                                                CardShimmerProfileSelection()
                                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                                    .frame(width: 100,height: 100)
                                                    .padding(.leading,10)
                                                //                                                    .padding(.bottom,10)
                                                
                                            case .success(let image):
                                                image
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 100,height: 100)
                                                    .foregroundColor(.white)
                                                    .padding(.all,2)
                                                    .background(Color(ColorPalette.ott_palette_grey_600))
                                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                                
                                            case .failure:
                                                CardShimmerProfileSelection()
                                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                                    .frame(width: 100,height: 100)
                                                    .padding(.leading,10)
                                                    .padding(.bottom,10)
                                            @unknown default:
                                                EmptyView()
                                            }
                                        }
                                        if(item.name == "") {
                                            Text("Fridaay")
                                                .foregroundColor(.black.opacity(0.8))
                                                .font(.system(size: 14,weight: .semibold))
                                                .lineLimit(1)
                                        }else{
                                            Text("\(item.name ?? "")")
                                                .foregroundColor(.white.opacity(0.8))
                                                .font(.system(size: 14,weight: .semibold))
                                                .lineLimit(1)
                                            
                                        }
                                    }
                                    
                                }
                            }
                            
                        }
                        
                        
                    }.focused($foucsed)
                    
                }
                NavigationLink("", destination: EditProfileIView(isShowDeleteOption: false),isActive: $isNavigateToEditProfile)
                NavigationLink("", destination: LandingUIView(getSelectedIcon,getSelectedName),isActive: $isNavigateToLandingView)
                
                NavigationLink(
                    destination: MovieDetailUIView(video_id: appDelegate.appNotificationManager().videoId ?? "",sub_video_id: appDelegate.appNotificationManager().subVideoId ?? "", profileImage: getSelectedIcon,selectedEpisodeIndex: 0, userName: getSelectedName),
                    isActive: $isNavigateToMovieInfo
                ){
                    EmptyView()
                }
                
                NavigationLink(destination: SubscriptionView(selectedCurrency: .inr,profileImage: getSelectedIcon,profileName: getSelectedName),
                               isActive: $isNavigateToSubscription
                ){
                    EmptyView()
                }
                
            }
        }
        //        .navigationBarTitle("Add Profile")
        //        .navigationBarTitleDisplayMode(.automatic)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        .onAppear(){
            print("Count -> \(profileViewModel.getProfileMemberItemList().indices)")
            if (!getUserDefaultModel.getToken().isEmpty){
                self.profileViewModel.callGetProfile(viewCallBack: {
                    countValue =  self.profileViewModel.getProfileMemberListCount()
                },viewErrorCallBack:{
                    errorResonse in
                    print(" error values \(errorResonse)")})
            }
            print("ProfileMemberItemList -> \(profileViewModel.getProfileMemberItemList().indices)")
        }
    }
        }
    }
}


struct SelectProfileViewProvider: PreviewProvider {
    static var previews: some View {
        SelectProfileView()
    }
}

struct CardShimmerProfileSelection : View {
    
    @State var show = false
    var center = (UIScreen.main.bounds.width / 2) + 110
    
    var body : some View{
        
        ZStack{
            
//            Color.white.opacity(0.5)
//                .frame(width: Constants.kWidth * 0.20,height: Constants.kHeight * 0.10)
//                .cornerRadius(10)
            Color.black.opacity(0.09)
                       .frame(height: 200)
                       .cornerRadius(10)
                       
                       Color.white
                       .frame(height: 200)
                       .cornerRadius(10)
                       .mask(

            Rectangle()
                .fill(
                    
                    LinearGradient(gradient: .init(colors: [.clear,Color.gray.opacity(0.48),.clear]), startPoint: .top, endPoint: .bottom)
                )
                .rotationEffect(.init(degrees: 90))
                .offset(x: self.show ? center : -center)
                .frame(width: 100,height: 100)
            )
        }
        .padding(.vertical,20)
//        .padding(.horizontal)
//        .padding(.top)
        .onAppear {
            
            withAnimation(Animation.linear.speed(0.15).delay(0).repeatForever(autoreverses: false)){
                
                self.show.toggle()
            }
        }
    }
}
