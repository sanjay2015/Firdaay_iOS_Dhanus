//
//  HomeView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 06/09/23.
//
import SwiftUI
import FridaayOttCore
import Shimmer
import AVKit

struct HomeView: View {
    
    @StateObject var homeViewModel: HomeViewModel = HomeViewModel()
    @ObservedObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    @Environment(\.scenePhase) private var scenePhase
    @State var profileImageUrl:String = ""
    @State private var isChangeProfile = false
    @State private var scrollOffset: CGFloat = 0
    @ObservedObject var watchProfileViewModel: WatchProfileViewModel = WatchProfileViewModel()
    @State private var isInitialApiCalled = false
    @Namespace var scrollSpace
    @State private var hideNavigationBar = false
    @State var profileImageName:String = ""
    @State var isSubscribeMovieFromHome = false
    @State var isRentMovieFromHome = false
    @Inject var userDefaults: UserDefaultSource?
    @State var presentAlert = false
    @State var profileNameFromLanding:String = ""
    
    @StateObject var saveDeviceTokenViewModel: SaveDeviceTokenViewModel = SaveDeviceTokenViewModel()
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    let rows = [
        GridItem(.fixed(150)),
        GridItem(.fixed(100))
    ]
    
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            GeometryReader { geometry in
        ZStack(alignment: .top) {
            Color.black
                .ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading) {
                    BannerImageViewForiPad(homeViewModel: homeViewModel,imageUrl: profileImageUrl,userName: profileNameFromLanding,paymentAlertCallback: {
                        //                        withAnimation{
                        //                            presentAlert.toggle()
                        //                                       }
                        presentAlert.toggle()
                        //                        Task{
                        //            await AppPaymentUtils().getProducts(callBack: {trans in
                        //                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        //                                    // Call the method from the ViewModel
                        //                    self.homeViewModel.saveSubcriptionTransaction(trans: trans )
                        //
                        //                                }
                        //
                        //                            })
                        //                        }
                    })
                    
                    ForEach(homeViewModel.getCategoryNames().indices, id: \.self) { index in
                        BottomCategoryTitleForiPad(homeViewModel: homeViewModel,index: index)
                        BottomCategoryImageViewForiPad(homeViewModel: homeViewModel,imageUrl: profileImageUrl,userName: profileNameFromLanding,index: index)
                    }
                }
                .background(GeometryReader { geo in
                    let offset = -geo.frame(in: .named(scrollSpace)).minY
                    Color.clear
                        .preference(key: ScrollViewOffsetPreferenceKey.self,
                                    value: offset)
                })
            }
            .overlay(
                HeaderViewForiPad(profileImageUrl: profileImageUrl,profileName: profileImageName,homeViewModel:homeViewModel),alignment: .top
            )
            .onPreferenceChange(ScrollViewOffsetPreferenceKey.self) { value in
                //                print("value so onPrefrence \(value)")
                scrollOffset = value
            }
            
            //        .forceRotation(orientation: .portrait)
            .navigationBarItems(leading:
                                    Image("logo_f_ott")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 35,height: 35)
                .padding(.leading,0)
                .padding(.trailing,10),
                                trailing: HStack {
                Button(action: {
                    //                isNavigateSearchScreen = true
                }){
                    Image(systemName: "magnifyingglass")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 20,height: 20)
                        .foregroundColor(.white)
                        .padding(.trailing,0)
                }
                // NavigationLink("", destination: SearchUIView(),isActive: $isNavigateSearchScreen)
                NavigationLink("",destination: SubscriptionView(getProfPic: profileImageUrl, selectedCurrency: .inr),isActive: $presentAlert)
                Button(action: {
                    isChangeProfile = true
                }){
                    AsyncImage(url: URL(string: "http://15.207.154.201:3002/uploads/profile_icon/icon1.jpg")){ phase in
                        
                        if let image =
                            phase.image{
                            image
                                .resizable()
                                .frame(width: 25,height: 25)
                            
                        }
                        else if phase.error != nil{
                            Text("Couldn't load image")
                                .foregroundColor(.white)
                        }
                        else{
                            
                            ProgressView()
                        }
                    }
                    //                    .resizable()
                    //                    .aspectRatio(contentMode: .fit)
                    //                    .frame(width: 20,height: 20)
                    //                    .padding(.top,5)
                    //                    .padding(.bottom,5)
                    //                    .padding(.leading,5)
                    //                    .padding(.trailing,5)
                    //                    .foregroundColor(.indigo).background(.purple)
                    //                    .clipShape(RoundedRectangle(cornerRadius: 0))
                }
            }
            )
            .navigationBarTitle("Profiles and more")
            .onChange(of: scrollOffset, perform: { scrollOfset in
                //            print("values of  scroll offset \(scrollOfset)")
                let offset = scrollOfset + (self.hideNavigationBar ? 50 : 0) // note 1
                if offset > 60 { // note 2
                    withAnimation(.easeIn(duration: 1), {
                        self.hideNavigationBar = true
                    })
                }
                if offset < 50 {
                    withAnimation(.easeIn(duration: 1), {
                        self.hideNavigationBar = false
                    })
                }
            })
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            .onDisappear(){
                SceneDelegate.homeViewOpened = false
                printLog("onDisappear Called \(HomeViewModel.currentBannerPos)")
            }
            .onAppear(){
                printLog("iPad View Called >>>")
                printLog("Profile Name -> \(profileImageName) >>>> \(userDefaults?.selectedUserName ?? "EMPTY")")
                profileNameFromLanding = userDefaults?.selectedUserName ?? "EMPTY"
                printLog("Profile Name -> \(profileNameFromLanding)")
                print("Movie URL -> \(homeViewModel.getMovieUrl(index: 0))")
                if(isInitialApiCalled == false){
                    watchProfileViewModel.callWatchProfile(viewCallBack: {}, viewErrorCallBack: {
                        errorResponse in
                        print(" error values \(errorResponse)")
                    })
                    callBannerVideoInitAPI()
                    isInitialApiCalled = true
                }
                printLog("Auth Token -> \(userDefaults?.accessToken ?? "")")
                
                
                saveDeviceTokenViewModel.callSaveDeviceToken(FcmToken: userDefaults?.fcmToken ?? "", device: "ios", user_token: userDefaults?.accessToken ?? "", viewCallBack: {}, viewErrorCallBack: {
                    errorResponse in
                    printLog("Save Device Token -> \(errorResponse)")
                })
                
                //            callGetAllCategoryListAPI()
                //            printLog("Get video id in home view >>>> \(homeViewModel.getVideoId(index: SceneDelegate.appOpenPosition))")
                
            }
            //            if (presentAlert){
            //
            //                PaymentAlertDialog(passitiveButtonAction: {
            //                    reDirectUrl("\(CommonUrlConstants.subscriptionBaseURL)\(userDefaults?.accessToken ?? "")", callBack: { item in
            //                        printLog("Subscribe button tapped..! \(item)")
            //                    })
            //                    withAnimation{
            //                        presentAlert.toggle()
            //                                   }
            //                }, negativeButtonAction: {
            //                    withAnimation{
            //                        presentAlert.toggle()
            //                                   }
            //
            //                }).onAppear(){
            //
            //                }
            //
            //            }
        }
    }
        }else if horizontalSizeClass == .compact{
            ZStack(alignment: .top) {
                Color.black
                    .ignoresSafeArea()
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading) {
                        BannerImageView(homeViewModel: homeViewModel,imageUrl: profileImageUrl,BannerUserName: userDefaults?.selectedUserName ?? "No name",paymentAlertCallback: {
                            //                        withAnimation{
                            //                            presentAlert.toggle()
                            //                                       }
                            presentAlert.toggle()
                            //                        Task{
                            //            await AppPaymentUtils().getProducts(callBack: {trans in
                            //                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            //                                    // Call the method from the ViewModel
                            //                    self.homeViewModel.saveSubcriptionTransaction(trans: trans )
                            //
                            //                                }
                            //
                            //                            })
                            //                        }
                        })
                        
                        ForEach(homeViewModel.getCategoryNames().indices, id: \.self) { index in
                            BottomCategoryTitle(homeViewModel: homeViewModel,index: index)
                            BottomCategoryImageView(homeViewModel: homeViewModel,imageUrl: profileImageUrl,BottomImageUserName: profileNameFromLanding,index: index)
                        }
                    }
                    .background(GeometryReader { geo in
                        let offset = -geo.frame(in: .named(scrollSpace)).minY
                        Color.clear
                            .preference(key: ScrollViewOffsetPreferenceKey.self,
                                        value: offset)
                    })
                }
                .overlay(
                    HeaderView(profileImageUrl: profileImageUrl,profileName: profileImageName,homeViewModel:homeViewModel),alignment: .top
                )
                .onPreferenceChange(ScrollViewOffsetPreferenceKey.self) { value in
                    //                print("value so onPrefrence \(value)")
                    scrollOffset = value
                }
                
                //        .forceRotation(orientation: .portrait)
                .navigationBarItems(leading:
                                        Image("logo_f_ott")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 35,height: 35)
                    .padding(.leading,0)
                    .padding(.trailing,10),
                                    trailing: HStack {
                    Button(action: {
                        //                isNavigateSearchScreen = true
                    }){
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 20,height: 20)
                            .foregroundColor(.white)
                            .padding(.trailing,0)
                    }
                    // NavigationLink("", destination: SearchUIView(),isActive: $isNavigateSearchScreen)
                    NavigationLink("",destination: SubscriptionView(getProfPic: profileImageUrl, selectedCurrency: .inr),isActive: $presentAlert)
                    Button(action: {
                        isChangeProfile = true
                    }){
                        AsyncImage(url: URL(string: "http://15.207.154.201:3002/uploads/profile_icon/icon1.jpg")){ phase in
                            
                            if let image =
                                phase.image{
                                image
                                    .resizable()
                                    .frame(width: 25,height: 25)
                                
                            }
                            else if phase.error != nil{
                                Text("Couldn't load image")
                                    .foregroundColor(.white)
                            }
                            else{
                                
                                ProgressView()
                            }
                        }
                        //                    .resizable()
                        //                    .aspectRatio(contentMode: .fit)
                        //                    .frame(width: 20,height: 20)
                        //                    .padding(.top,5)
                        //                    .padding(.bottom,5)
                        //                    .padding(.leading,5)
                        //                    .padding(.trailing,5)
                        //                    .foregroundColor(.indigo).background(.purple)
                        //                    .clipShape(RoundedRectangle(cornerRadius: 0))
                    }
                }
                )
                .navigationBarTitle("Profiles and more")
                .onChange(of: scrollOffset, perform: { scrollOfset in
                    //            print("values of  scroll offset \(scrollOfset)")
                    let offset = scrollOfset + (self.hideNavigationBar ? 50 : 0) // note 1
                    if offset > 60 { // note 2
                        withAnimation(.easeIn(duration: 1), {
                            self.hideNavigationBar = true
                        })
                    }
                    if offset < 50 {
                        withAnimation(.easeIn(duration: 1), {
                            self.hideNavigationBar = false
                        })
                    }
                })
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .onDisappear(){
                    SceneDelegate.homeViewOpened = false
                    printLog("onDisappear Called \(HomeViewModel.currentBannerPos)")
                }
                .onAppear(){
                    printLog("iPhone View Called >>>")
                    printLog("Profile Name -> \(profileImageName) >>>> \(userDefaults?.selectedUserName ?? "EMPTY")")
                    profileNameFromLanding = userDefaults?.selectedUserName ?? "EMPTY"
                    printLog("profileNameFromLanding -> \(profileNameFromLanding)")
                    print("Movie URL -> \(homeViewModel.getMovieUrl(index: 0))")
                    if(isInitialApiCalled == false){
                        watchProfileViewModel.callWatchProfile(viewCallBack: {}, viewErrorCallBack: {
                            errorResponse in
                            print(" error values \(errorResponse)")
                        })
                        callBannerVideoInitAPI()
                        isInitialApiCalled = true
                    }
                    printLog("Auth Token -> \(userDefaults?.accessToken ?? "")")
                    
                    
                    saveDeviceTokenViewModel.callSaveDeviceToken(FcmToken: userDefaults?.fcmToken ?? "", device: "ios", user_token: userDefaults?.accessToken ?? "", viewCallBack: {}, viewErrorCallBack: {
                        errorResponse in
                        printLog("Save Device Token -> \(errorResponse)")
                    })
                    
                    //            callGetAllCategoryListAPI()
                    //            printLog("Get video id in home view >>>> \(homeViewModel.getVideoId(index: SceneDelegate.appOpenPosition))")
                    
                }
                //            if (presentAlert){
                //
                //                PaymentAlertDialog(passitiveButtonAction: {
                //                    reDirectUrl("\(CommonUrlConstants.subscriptionBaseURL)\(userDefaults?.accessToken ?? "")", callBack: { item in
                //                        printLog("Subscribe button tapped..! \(item)")
                //                    })
                //                    withAnimation{
                //                        presentAlert.toggle()
                //                                   }
                //                }, negativeButtonAction: {
                //                    withAnimation{
                //                        presentAlert.toggle()
                //                                   }
                //
                //                }).onAppear(){
                //
                //                }
                //
                //            }
            }
        }
    }
    func saveTransaction(trans:Transaction)
    {
   

    }
    func callBannerVideoInitAPI()->Void{
        SceneDelegate.onResumeCallBack = {
            homeViewModel.callAllBannerVideo(viewCallBack: {
                if((homeViewModel.getAllBannerReponseModelCount()-1) < SceneDelegate.appOpenPosition){
                    SceneDelegate.appOpenPosition = 0
                }
                
                homeViewModel.callGetVideoById(position: SceneDelegate.appOpenPosition, viewCallBack: {
                    callGetAllCategoryListAPI()
                }, viewErrorCallBack: {errorResonse in
                })
            },viewErrorCallBack:{
                errorResonse in
            })
        }
        SceneDelegate.homeViewOpened = true
        homeViewModel.callAllBannerVideo(viewCallBack: {
            if((homeViewModel.getAllBannerReponseModelCount()-1) < SceneDelegate.appOpenPosition){
                SceneDelegate.appOpenPosition = 0
            }
            
            homeViewModel.callGetVideoById(position: SceneDelegate.appOpenPosition, viewCallBack: { callGetAllCategoryListAPI() }, viewErrorCallBack: {errorResonse in
            })
        },viewErrorCallBack:{
            errorResonse in
        })
    }
    
    func callGetAllCategoryListAPI(){
        homeViewModel.callHorizontalCategoryListTitleAPI(viewCallBack: {
        },viewErrorCallBack:{
            errorResonse in
            printLog(" error values \(errorResonse)")})
    }
    
}

//extension View {
//    @ViewBuilder
//    func homeForceRotation(orientation: UIInterfaceOrientationMask) -> some View {
//        self.onAppear() {
//            AppDelegate.orientationLock = orientation
//            let currentOrientation = AppDelegate.orientationLock
//            printLog("Current orientation >> \(currentOrientation)")
//        }
//
//    }
//}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}

struct BannerImageView: View {
    @State private var isShowMovieInfo = false
    @State private var isPlayVideo = false
    @StateObject var homeViewModel: HomeViewModel
    @State var imageUrl:String = ""
    var url:URL? = URL(string: "")
    @State var isSubscribeMovieFromHome = false
    @State var isRentMovieFromHome = false
    @State var isSubscribeUrlOpened = false
    @Inject var userDefaults: UserDefaultSource?
    @State private var isLoadingWebView = false
    @State var BannerUserName:String = ""
    var paymentAlertCallback: (() -> ())
    @Inject var userDefaultsList: UserDefaultSource?
    var body: some View {
        AsyncImage(url: URL(string:homeViewModel.getBannerImage(index: SceneDelegate.appOpenPosition))){phase in
            switch phase {
            case .empty:
                ShimmerEffect()
                    .frame(width: Constants.kWidth,height: Constants.kHeight * 0.7)
                    .aspectRatio(contentMode: .fit)
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: Constants.kWidth,height: Constants.kHeight * 0.7)
            case .failure:
                ShimmerEffect()
                    .frame(width: Constants.kWidth,height: Constants.kHeight * 0.7)
                    .aspectRatio(contentMode: .fit)
            @unknown default:
                EmptyView()
            }
        }
        .overlay(
            LinearGradient(gradient: Gradient(colors: [.black, .clear]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
        )
        
        .overlay(
            HStack {
                VStack {
                    Button(action: {
                        callAddRemoveWishList()
                    }) {
                        Image(systemName:homeViewModel.isAddRemoveWish == false ? "plus" : "minus.circle")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .foregroundColor(homeViewModel.isAddRemoveWish == false ?.white : .blue)
                            .frame(width: 18,height: 18)
                    }
                    Text(LocalizedStringKey("action_my_list"))
                        .foregroundColor(.white)
                        .font(.system(size: 16,weight: .semibold))
                }
                Spacer()
                VStack {
                    Text("\(homeViewModel.getGenresName())")
                        .foregroundColor(.white)
                        .font(.system(size: 18,weight: .semibold))
                        .frame(width: 100)
//                        .background(.blue)
                    //                        .padding(.bottom,10)
                    
                    if(homeViewModel.getMoviePlayStatus(index: SceneDelegate.appOpenPosition) == true){
                        OttButtonView(
                            buttonText: LocalizedStringKey("action_play"),
                            buttonColor: Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                            buttonTextColor: .white,
                            width: Constants.kWidth * 0.30,
                            height: Constants.kHeight * 0.06,
                            onTapAction: {
                                isPlayVideo = true
                                printLog("Season Count -> \(homeViewModel.getSeasonCount(index: SceneDelegate.appOpenPosition)) >>> Episode Count -> \(homeViewModel.getEpisodeCount(index: SceneDelegate.appOpenPosition,seasonIndex: 0))")
//                                movieInfoViewModel.callSaveVideoWatchDetails(viewCallBack: {}, viewErrorCallBack: {_ in
//
//                                })
                                
                                printLog("Play button tapped..!")
                                printLog("Banner Video Watch Time -> \(homeViewModel.getMovieUrl(index: SceneDelegate.appOpenPosition))")
                            }
                        )
                    }else if(homeViewModel.getVideoContentType(index: SceneDelegate.appOpenPosition) == "PPV"){
                        OttButtonView(
                            buttonText: LocalizedStringKey("Subscribe"),
                            buttonColor: Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                            buttonTextColor: .white,
                            width: Constants.kWidth * 0.30,
                            height: Constants.kHeight * 0.06,
                            onTapAction: {
                                //isSubscribeMovieFromHome = true
                            
                                paymentAlertCallback()
                           
                            
                                printLog("URL Test -> https://www.fridaay.com/#/account/changeplan?auth=\(userDefaults?.accessToken ?? "")")
                                print("Video Rent ID -> \(homeViewModel.getBannerVideoId(index: 0)) >>> http://15.207.154.201/option1/#/payment?type=video&content_id=\(homeViewModel.getBannerVideoId(index: 0))&token=\(userDefaults?.accessToken ?? "")")
                            }
                        )
                        .fullScreenCover(isPresented: $isSubscribeMovieFromHome){
                            if(!isLoadingWebView) {
                                VStack(alignment: .leading){
                                    Button(action: {
                                        isSubscribeMovieFromHome = false
                                    }) {
                                        HStack {
                                            Image(systemName: "chevron.backward") // set image here
                                                .aspectRatio(contentMode: .fit)
                                                .foregroundColor(.blue)
                                            Text("Go back")
                                                .foregroundStyle(.blue)
                                        }
                                    }
                                    .padding(.top,10)
                                    .padding(.leading,10)
                                    
                                    WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/account/changeplan?auth=\(userDefaults?.accessToken ?? "")")!, showWebView: $isSubscribeMovieFromHome,isLoadingPayment: $isLoadingWebView,isWebCompleted: {status in
                                        print("\(status)   get the subscription trigger value event \(isLoadingWebView)")
                                        isLoadingWebView = true
                                        isSubscribeMovieFromHome = false
                                        
                                    })
                                }
                            }
                        }
                    }else if(homeViewModel.getVideoContentType(index: SceneDelegate.appOpenPosition) == "PREMIUM"){
                        OttButtonView(
                            buttonText: LocalizedStringKey("action_rent_to_watch"),
                            buttonColor: Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                            buttonTextColor: .white,
                            width: Constants.kWidth * 0.30,
                            height: Constants.kHeight * 0.06,
                            onTapAction: {
                                isRentMovieFromHome = true
                                printLog("Rent button tapped..!")
                                print("Video Rent ID -> \(homeViewModel.getBannerVideoId(index: 0)) >>> http://15.207.154.201/option1/#/payment?type=video&content_id=\(homeViewModel.getBannerVideoId(index: 0))&token=\(userDefaults?.accessToken ?? "")")
                            }
                        )
                        .fullScreenCover(isPresented: $isRentMovieFromHome){
                            VStack(alignment: .leading){
                                Button(action: {
                                    isRentMovieFromHome = false
                                }) {
                                    HStack {
                                        Image(systemName: "chevron.backward") // set image here
                                            .aspectRatio(contentMode: .fit)
                                            .foregroundColor(.white)
                                        Text("Go back")
                                            .foregroundStyle(.white)
                                    }
                                }
                                .padding(.top,10)
                                .padding(.leading,10)
                                //                                        WebViewLoadOTT(url: URL(string: "http://15.207.154.201/option1/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovie,isLoadingkumar:$isLoadingRk)
                                
                                WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/payment?type=video&content_id=\(homeViewModel.getBannerVideoId(index: 0))&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovieFromHome,isLoadingPayment: $isLoadingWebView,isWebCompleted: {status in
                                    print("\(status)   get the trigger value event \(isLoadingWebView)")
                                    isLoadingWebView = true
                                    isRentMovieFromHome = false
                                    
                                })
                            }
                        }
                    }
                    
//                    OttButtonView(
//                        buttonText: LocalizedStringKey("action_play"),
//                        buttonColor: Color(ColorPalette.ottOceanBlue),
//                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
//                        buttonTextColor: .white,
//                        width: Constants.kWidth * 0.30,
//                        height: Constants.kHeight * 0.06,
//                        onTapAction: {
//                            isPlayVideo = true
//                            printLog("Screen Total Width -> \(Constants.kWidth * 0.30) &&& Screen Total Height -> \(Constants.kHeight * 0.24)")
//                            print("Movie URL -> \(homeViewModel.getMovieUrl(index: 0)) >> Start -> \(homeViewModel.getMovieStartSkipTime(index: 0)) >> End -> \(homeViewModel.getMovieEndSkipTime(index: 0))")
//                        }
//                    )
                }.padding(.bottom,30)
                    .onReceive(NotificationCenter.default.publisher(for: UIApplication.didBecomeActiveNotification)) { value in
                   printLog("  onReceive called \(value) ")
                    if(self.isSubscribeUrlOpened){
                        self.isSubscribeUrlOpened = false
                    }
                }
                Spacer()
                NavigationLink("", destination: VideoPlayerView(isShowPortraitMode: false,videoUrl: homeViewModel.getBannerSeasonArrayCount(index: SceneDelegate.appOpenPosition, seasonIndex: 0) != 0 ?  homeViewModel.getNextEpisodeUrl(index: SceneDelegate.appOpenPosition,seasonIndex: 0,episodeIndex: 0) : homeViewModel.getMovieUrl(index: SceneDelegate.appOpenPosition)  ,skipStartTimeFromVideo: homeViewModel.getMovieStartSkipTime(index: SceneDelegate.appOpenPosition),skipEndTimeFromVideo: homeViewModel.getMovieEndSkipTime(index: SceneDelegate.appOpenPosition),nextEpisodeTimeFromVideo: homeViewModel.getBannerNextEpisodeStartTime(index: SceneDelegate.appOpenPosition),nextEpisodeEndTimeFromVideo: homeViewModel.getBannerNextEpisodeEndTime(index: SceneDelegate.appOpenPosition), showEpisodeButton: true,currentEpisodeIndex: 0,currentSeasonIndex: 0, getProfileImageFromHome: imageUrl, getCurrentTimeFromVideo: 0,getVideoId: homeViewModel.getBannerVideoId(index: SceneDelegate.appOpenPosition, sub_index: 0),getSubVideoId: homeViewModel.getBannerSubVideoId(index: SceneDelegate.appOpenPosition, sub_index: 0),getVideoWatchTime: homeViewModel.getBannerVideoWatchTime(index: SceneDelegate.appOpenPosition),isNavigateFromHomeView: true,currentIndex: SceneDelegate.appOpenPosition), isActive: $isPlayVideo)
                Button(action: {
                    isShowMovieInfo = true
                    BannerUserName = userDefaults?.selectedUserName ?? ""
                    printLog("Info Button User Name -> \(userDefaults?.userName)")
                    printLog("Info Button User Name -> \(BannerUserName)")
                }){
                    VStack {
                        Image(systemName: "info.circle")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .foregroundColor(.white)
                            .frame(width: 18,height: 18)
                        Text("Info")
                            .foregroundColor(.white)
                            .font(.system(size: 16,weight: .semibold))
                    }
                }
                NavigationLink("", destination: MovieDetailUIView(video_id: homeViewModel.video_id, sub_video_id: homeViewModel.sub_video_id, profileImage: imageUrl,selectedEpisodeIndex: 0, userName: BannerUserName), isActive: $isShowMovieInfo)
            }
                .padding(.leading,30)
                .padding(.trailing,30)
            //                .padding(.bottom,10)
            ,alignment: .bottom
        )
    }
    func callAddRemoveWishList(){
        printLog("init wishlist value \(homeViewModel.isAddRemoveWish)")
        if(homeViewModel.isAddRemoveWish == false){
            homeViewModel.callAddWishList(viewCallBack: {}, viewErrorCallBack:  {errorResponse in})
        }else{
            homeViewModel.callRemoveWishList(viewCallBack: {}, viewErrorCallBack:  {errorResponse in})
        }
        homeViewModel.isAddRemoveWish = !homeViewModel.isAddRemoveWish
    }
}

struct ShimmerEffect : View {
    
    @State var show = false
    var center = (UIScreen.main.bounds.width / 2) + 200
    var body : some View{
        ZStack{
            
            Color.black.opacity(0.09)
                .frame(height: Constants.kHeight * 0.7)
                .cornerRadius(10)
            
            Color.white
                .frame(height: Constants.kHeight * 0.7)
                .cornerRadius(10)
                .mask(
                    
                    Rectangle()
                        .fill(
                            
                            LinearGradient(gradient: .init(colors: [.clear,Color.gray.opacity(0.48),.clear]), startPoint: .top, endPoint: .bottom)
                        )
                        .rotationEffect(.init(degrees: 90))
                        .offset(x: self.show ? center : -center)
                        .frame(width: Constants.kWidth,height: Constants.kHeight * 0.5)
                    
                )
        }
        .padding(.horizontal)
        .padding(.top)
        .onAppear {
            
            withAnimation(Animation.linear.speed(0.15).delay(0).repeatForever(autoreverses: false)){
                
                self.show.toggle()
            }
        }
    }
}

struct HeaderView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var isOpenHomeOptions = false
    @State private var isOpenCategoriesOptions = false
    @State private var isNavigateSearchScreen = false
    @State private var isChangeProfile = false
    @State var profileImageUrl:String = ""
    @State var profileName:String = ""
    
    @StateObject var homeViewModel: HomeViewModel
    
    var body: some View {
        VStack {
            HStack {
                Image("logo_f_ott")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 35,height: 35)
                    .padding(.leading,10)
                Spacer()
//                Button(action: {
//                    isNavigateSearchScreen = true
//                }){
//                    Image(systemName: "magnifyingglass")
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .frame(width: 20,height: 20)
//                        .foregroundColor(.white)
//                        .padding(.trailing,15)
//                }
//                NavigationLink("", destination: SearchUIView(),isActive: $isNavigateSearchScreen)
                Button(action: {
                    isChangeProfile = true
                    printLog("Header View User Name -> \(profileName)")
                }){
                    AsyncImage(url: URL(string: profileImageUrl)){ phase in
                        
                        if let image =
                            phase.image{
                            image
                                .resizable()
                                .frame(width: 25,height: 25)
                            
                        }
                        else if phase.error != nil{
                            Text("Couldn't load image")
                                .foregroundColor(.white)
                        }
                        else{
                            
                            ProgressView()
                        }
                    }
                }
            }
            .padding(.trailing,10)
            NavigationLink("", destination: ProfileAndSignoutView(selectedProfileImageUrl: profileImageUrl,selectedProfileName: profileName),isActive: $isChangeProfile)
            HStack {
                Button(action: {
                    self.isOpenHomeOptions.toggle()
                    self.homeViewModel.callFetchVideo(viewCallBack: {},viewErrorCallBack:{
                        errorResponse in
                    })
                }){
                    HStack {
                        Text(homeViewModel.selectedGenreType)
                            .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                            .font(.system(size: 18,weight: .medium))
                        Image(systemName: "chevron.down")
                            .foregroundColor(.white)
                            .frame(width: 15,height: 16)
                    }
                    
                    
                }
                .fullScreenCover(isPresented: $isOpenHomeOptions){
                    NavigationView{
                                            HomeBottomSliderView(homeViewModel: homeViewModel)
                                                .padding(.top,Constants.kHeight * 0.15)
                                                .background(BackgroundBlurView())
                                                .ignoresSafeArea()
                                        }
                                        .background(BackgroundBlurView())
                    
                }
//                Spacer().frame(width: 10)
//                Button(action: {
//                    
//                    if(homeViewModel.getAllVideoGenresResponse().count != 0){
//                        self.isOpenCategoriesOptions.toggle()
//                        if(homeViewModel.selectedType == ""){
//                            self.homeViewModel.callAllVideoGenres(viewCallBack: {}, viewErrorCallBack: {
//                                errorResponse in
//                            })
//                        }else{
//                            self.homeViewModel.callAllVideoGenresWithType(viewCallBack: {}, viewErrorCallBack: {
//                                errorResponse in
//                            })
//                        }
//                        printLog("If Part >>>")
//                    }else if(homeViewModel.selectedType == ""){
//                        self.isOpenCategoriesOptions.toggle()
//                        self.homeViewModel.callAllVideoGenres(viewCallBack: {}, viewErrorCallBack: {
//                            errorResponse in
//                        })
//                        printLog("Else if >>>")
//                    }else{
//                        printLog("Else Part >>>")
//                    }
//                    
////                    if(homeViewModel.selectedType == ""){
////                        self.homeViewModel.callAllVideoGenres(viewCallBack: {}, viewErrorCallBack: {
////                            errorResponse in
////                        })
////                    }else{
////                        self.homeViewModel.callAllVideoGenresWithType(viewCallBack: {}, viewErrorCallBack: {
////                            errorResponse in
////                        })
////                    }
//                    
//                    print("Categories count >>> \(homeViewModel.getAllVideoGenresResponse().count)")
//                }){
//                    HStack {
//                        Text(homeViewModel.selectedCategoryType)
//                            .foregroundColor(.white)
//                            .font(.system(size: 14,weight: .bold))
//                        Image(systemName: "chevron.down")
//                            .foregroundColor(.white)
//                            .frame(width: 15,height: 16)
//                    }
//                }
//                .fullScreenCover(isPresented: $isOpenCategoriesOptions){
//                    ZStack {
//                        CategoriesBottomSliderView(homeViewModel: homeViewModel)
//                            .padding(.top,Constants.kHeight * 0.08)
//                    }
//                    .background(BackgroundBlurView())
//                    .ignoresSafeArea()
//                }
                
                Spacer()
            }
            .padding(.leading,20)
            .padding(.top,10)
        }
        .onAppear(){
            print("Image URL -> \(profileImageUrl) >>> Name -> \(profileName)")
        }
    }
}

struct HomeBottomSliderView: View {
    @StateObject var homeViewModel: HomeViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var isOpenHomeOptions = false
    @State private var isNavigateToMyList = false

    var body: some View {
        VStack {
            //                Spacer().frame(height: 50)
            ScrollView {
                
                ForEach(homeViewModel.getVideoTypeResponseItem().indices, id: \.self) { index in
                    Button(action: {
                        printLog("Navigate to my list >> \(homeViewModel.getVideoTypeResponseItemTitle(index: index))")
                        if(homeViewModel.getVideoTypeResponseItemTitle(index: index) == "My List"){
//                            presentationMode.wrappedValue.dismiss()
                            printLog("Navigate to my list >> \(homeViewModel.getVideoTypeResponseItemTitle(index: index))")
                            isNavigateToMyList = true
                            
                        }else if(homeViewModel.selectedType != ""){
                            homeViewModel.selectedGenreType = homeViewModel.updateSelectedType(index: index)
                            homeViewModel.selectedType = ""
                            homeViewModel.genres = ""
                            homeViewModel.callCategoryByFilter(index: index)
                            presentationMode.wrappedValue.dismiss()
                        }
                        else{
                            homeViewModel.selectedGenreType = homeViewModel.updateSelectedType(index: index)
                            homeViewModel.selectedType = homeViewModel.getVideoTypeResponseItemTitle(index: index)
                            homeViewModel.callCategoryByFilter(index: index)
                            presentationMode.wrappedValue.dismiss()
                        }
                        print("Selected type ->> \(homeViewModel.selectedType)")
                    }){
                        Text("\(homeViewModel.getVideoTypeResponseItemTitle(index: index))")
                            .foregroundColor(.white)
                            .font(.system(size: 20,weight: .medium))
                            .padding()
                            .padding(.leading,10)
                            .frame(width: Constants.kWidth,alignment: .leading)
                        
                    }
                }
                NavigationLink("", destination: MyWishListView(),isActive: $isNavigateToMyList)
                
            }
            .frame(width: Constants.kWidth,alignment: .leading)
            
            Button(action: {
                presentationMode.wrappedValue.dismiss()
            }) {
                Image(systemName: "multiply")
                //                        .resizable()
                    .padding(18)
                    .frame(width: Constants.kWidth * 0.25, height: Constants.kHeight * 0.06)
                    .foregroundColor(Color.black)
                    .background(Color.white)
                    .clipShape(Circle())
                    .padding(.bottom,Constants.kHeight * 0.20)
                
            }
            
        }
        .frame(width: Constants.kWidth,height: Constants.kHeight)
        
    }
}

struct CategoriesBottomSliderView: View {
    @StateObject var homeViewModel: HomeViewModel
    @Environment(\.presentationMode) var presentationMode
    var body: some View {
        
        VStack {
            ScrollView {
//                ForEach(homeViewModel.getAllVideoGenresResponse().indices, id: \.self) { index in
//                    Button(action: {
//                        homeViewModel.updateSelectedCategoryType(index: index)
//                        presentationMode.wrappedValue.dismiss()
//                    }){
//                        Text("\(homeViewModel.getAllVideoGenresTitleList(index: index))")
//                            .foregroundColor(.white)
//                            .font(.system(size: 20,weight: .medium))
//                            .padding()
//                            .padding(.leading,10)
//                            .frame(width: Constants.kWidth,alignment: .leading)
//                    }
//                }
                if(homeViewModel.selectedType == ""){
                    ForEach(homeViewModel.getAllVideoGenresResponse().indices, id: \.self) { index in
                        Button(action: {
                            homeViewModel.updateSelectedCategoryType(index: index)
                            presentationMode.wrappedValue.dismiss()
                        }){
                            Text("\(homeViewModel.getAllVideoGenresTitleList(index: index))")
                                .foregroundColor(.white)
                                .font(.system(size: 20,weight: .medium))
                                .padding()
                                .padding(.leading,10)
                                .frame(width: Constants.kWidth,alignment: .leading)
                        }
                    }
                }else{
                    ForEach(homeViewModel.getAllVideoGenresByTypeResponse().indices, id: \.self) { index in
                        Button(action: {
                            homeViewModel.updateSelectedCategory(index: index)
                            homeViewModel.genres = homeViewModel.getCategoriesId(index: index)
                            print("Category ID -> \(homeViewModel.genres)")
                            callBannerVideoInitAPITest()
                            homeViewModel.callHorizontalCategoryListTitleAPI(viewCallBack: {
                            },viewErrorCallBack:{
                                errorResonse in
                                printLog(" error values \(errorResonse)")})
                            presentationMode.wrappedValue.dismiss()
                        }){
                            if(homeViewModel.selectedType == "" && homeViewModel.genres == ""){
                                Text(homeViewModel.selectedCategoryType)
                                    .foregroundColor(.white)
                                    .font(.system(size: 20,weight: .medium))
                                    .padding()
                                    .padding(.leading,10)
                                    .frame(width: Constants.kWidth,alignment: .leading)
                            }else{
                                Text("\(homeViewModel.getAllVideoGenresTitleListByType(index: index))")
                                    .foregroundColor(.white)
                                    .font(.system(size: 20,weight: .medium))
                                    .padding()
                                    .padding(.leading,10)
                                    .frame(width: Constants.kWidth,alignment: .leading)
                            }
                            
                                
                        }
                    }
                }

                
            }
            .frame(width: Constants.kWidth,alignment: .leading)
            
            Button(action: {
                presentationMode.wrappedValue.dismiss()
            }) {
                Image(systemName: "multiply")
                //                        .resizable()
                    .padding(18)
                    .frame(width: Constants.kWidth * 0.25, height: Constants.kHeight * 0.06)
                    .foregroundColor(Color.black)
                    .background(Color.white)
                    .clipShape(Circle())
                    .padding(.bottom,Constants.kHeight * 0.06)
            }
            
        }
        
    }
    
    func callBannerVideoInitAPITest(){
        SceneDelegate.onResumeCallBack = {
            homeViewModel.callGetVideoById(position: SceneDelegate.appOpenPosition, viewCallBack: {
                                callGetAllCategoryListAPI()
                            }, viewErrorCallBack: {errorResonse in
                            })
            homeViewModel.callAllBannerVideo(viewCallBack: {
                if((homeViewModel.getAllBannerReponseModelCount()-1) < SceneDelegate.appOpenPosition){
                    SceneDelegate.appOpenPosition = 0
                }
                
                homeViewModel.callGetVideoById(position: SceneDelegate.appOpenPosition, viewCallBack: {
                    callGetAllCategoryListAPI()
                }, viewErrorCallBack: {errorResonse in
                })
            },viewErrorCallBack:{
                errorResonse in
            })
        }
        SceneDelegate.homeViewOpened = true
        homeViewModel.callGetVideoById(position: SceneDelegate.appOpenPosition, viewCallBack: {
                            callGetAllCategoryListAPI()
                        }, viewErrorCallBack: {errorResonse in
                        })
        homeViewModel.callAllBannerVideo(viewCallBack: {
            if((homeViewModel.getAllBannerReponseModelCount()-1) < SceneDelegate.appOpenPosition){
                SceneDelegate.appOpenPosition = 0
            }
            
            homeViewModel.callGetVideoById(position: SceneDelegate.appOpenPosition, viewCallBack: { callGetAllCategoryListAPI() }, viewErrorCallBack: {errorResonse in
            })
        },viewErrorCallBack:{
            errorResonse in
        })
    }
    
    func callGetAllCategoryListAPI(){
        homeViewModel.callHorizontalCategoryListTitleAPI(viewCallBack: {
        },viewErrorCallBack:{
            errorResonse in
            printLog(" error values \(errorResonse)")})
    }

}

struct BackgroundBlurView: UIViewRepresentable {
    func makeUIView(context: Context) -> UIView {
        let view = UIVisualEffectView(effect: UIBlurEffect(style: .light))
        DispatchQueue.main.async {
            view.superview?.superview?.backgroundColor = .clear
        }
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {}
}

struct BottomCategoryTitle: View {
    @StateObject var homeViewModel: HomeViewModel
    var index: Int{
        didSet{
            printLog("value of did set \(index)")
        }
    }
    
    var body: some View {
        Text("\(homeViewModel.getCategoryNamesByIndex(index: index))")
            .foregroundColor(.white)
            .multilineTextAlignment(.leading)
            .font(.system(size: 18,weight: .semibold))
            .padding(.top,10.0)
            .padding(.bottom,10.0)
            .padding(.leading,10.0)
    }
}

struct BottomCategoryImageView: View {
  @StateObject var homeViewModel: HomeViewModel
    @State private var isNaviagteMovieInfo = false

    @State  var currentChildIndex: Int?
    @State var imageUrl:String = ""
    @State private var progress: Double = 50.0
    @State var BottomImageUserName:String = ""
    @Inject var userDefaults: UserDefaultSource?


    var index: Int
    
    var body: some View {
        VStack {
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHStack {
                    ForEach(homeViewModel.getVideosListByIndex(parentIndex:index).indices, id: \.self) { childIndex in
                        Button(action: {
                            currentChildIndex = childIndex
                            isNaviagteMovieInfo = true
                            print("Image from Home -> \(imageUrl)")
                            printLog("Bottom Image list User Name -> \(BottomImageUserName)")
                            printLog("U D Image list User Name -> \(userDefaults?.selectedUserName ?? "")")
                            
                        }){
                            AsyncImage(url: URL(string:homeViewModel.getVideoByIndex(parentIndex: index, index: childIndex))){phase in
                                switch phase {
                                case .empty:
                                    ShimmerEffect()
                                        .frame(width: Constants.kWidth * 0.30 ,height: Constants.kHeight * 0.24)
                                        .scaledToFit()
                                        .padding(.leading,10)
                                        .padding(.bottom,10)
                                    
                                case .success(let image):
                                    image
                                        .resizable()
                                        .frame(width: Constants.kWidth * 0.30 ,height: Constants.kHeight * 0.24)
                                        .scaledToFit()
//                                        .padding(.leading,10)
                                        .padding(.bottom,10)
                                case .failure:
                                    ShimmerEffect()
                                        .frame(width: Constants.kWidth * 0.30 ,height: Constants.kHeight * 0.24)
                                        .scaledToFit()
                                        .padding(.leading,10)
                                        .padding(.bottom,10)
                                    
                                @unknown default:
                                    EmptyView()
                                }
                            }
                            
                        }
                        .overlay(alignment: .bottom){
                            if(homeViewModel.getCategoryNamesId(index: index) == "6699b5eb8fdfa54a8cd69173"){
                                ProgressView(value: homeViewModel.getCategoryWatchProgress(index: index, childIndex: childIndex), total: 100)
                                    .progressViewStyle(LinearProgressViewStyle(tint: .blue))
                                    .frame(width: Constants.kWidth * 0.30)
                            }
                        }
                        .onAppear(){
                            var pageCount = homeViewModel.getVideoListPageCount(position:index)
                            var videoList = homeViewModel.getCategoryByVideoListCount(position:index)
                            pageCount = pageCount == 0 ? 1 : pageCount
                            printLog(" button enter Zstack \(childIndex) \(pageCount) \(videoList) \(currentTime())")
                            if(videoList>9){
                            if(childIndex > (videoList)-2){
                                homeViewModel.updatePageCount(position: index)
                            }
                            }
                        }
                        
                    }
                }
               
            }
            .padding(.leading,10)
            .background(
                NavigationLink("", destination: MovieDetailUIView(video_id:isNaviagteMovieInfo ? homeViewModel.getVideoByIndexId(parentIndex: index, index: currentChildIndex ?? 0) : "",sub_video_id:isNaviagteMovieInfo ? homeViewModel.getSubVideoByIndexId(parentIndex: index, index: currentChildIndex ?? 0):"", profileImage: imageUrl,  selectedEpisodeIndex: 0,userName: BottomImageUserName),isActive: $isNaviagteMovieInfo) )
            //                                    .onAppear(){
            //                                        printLog(" List On Apper called \(index) id \(homeViewModel.getCategoryId(index: index))")
            //                                    let videoListPosition = index < (homeViewModel.getCategoryNames().count) - 1   ? index + 1 : index
            //                                        self.homeViewModel.callGetVideoByCategory(position:videoListPosition,viewCallBack: {}, viewErrorCallBack: { error in })
            //
            //                                    }
        }
    }
    func currentTime()->String{
        let date = Date()
        let dateFormater = DateFormatter()
        dateFormater.dateFormat =  "HH:mm:ss"
        return dateFormater.string(from: date)
    }
}

struct ScrollViewOffsetPreferenceKey: PreferenceKey {
    typealias Value = CGFloat
    static var defaultValue = CGFloat.zero
    static func reduce(value: inout Value, nextValue: () -> Value) {
        value += nextValue()
    }
}


struct BannerImageViewForiPad: View {
    @State private var isShowMovieInfo = false
    @State private var isPlayVideo = false
    @StateObject var homeViewModel: HomeViewModel
    @State var imageUrl:String = ""
    var url:URL? = URL(string: "")
    @State var isSubscribeMovieFromHome = false
    @State var isRentMovieFromHome = false
    @State var isSubscribeUrlOpened = false
    @Inject var userDefaults: UserDefaultSource?
    @State private var isLoadingWebView = false
    @State var userName:String = ""
    var paymentAlertCallback: (() -> ())
    var body: some View {
        AsyncImage(url: URL(string:homeViewModel.getBannerImage(index: SceneDelegate.appOpenPosition))){phase in
            switch phase {
            case .empty:
                ShimmerEffect()
                    .frame(width: Constants.kWidth,height: Constants.kHeight * 0.7)
                    .aspectRatio(contentMode: .fill)
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: Constants.kWidth,height: Constants.kHeight * 0.7)
                    .clipped()
            case .failure:
                ShimmerEffect()
                    .frame(width: Constants.kWidth,height: Constants.kHeight * 0.7)
                    .aspectRatio(contentMode: .fill)
            @unknown default:
                EmptyView()
            }
        }
        .overlay(
            LinearGradient(gradient: Gradient(colors: [.black, .clear]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
        )
        
        .overlay(
            HStack {
                VStack {
                    Button(action: {
                        callAddRemoveWishList()
                    }) {
                        Image(systemName:homeViewModel.isAddRemoveWish == false ? "plus" : "minus.circle")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .foregroundColor(homeViewModel.isAddRemoveWish == false ?.white : .blue)
                            .frame(width: 18,height: 18)
                    }
                    Text(LocalizedStringKey("action_my_list"))
                        .foregroundColor(.white)
                        .font(.system(size: 16,weight: .bold))
                }
                Spacer().frame(width: Constants.kWidth * 0.10)
                VStack {
                    Text("\(homeViewModel.getGenresName())")
                        .foregroundColor(.white)
                        .font(.system(size: 18,weight: .semibold))
                        .frame(width: 100)
//                        .background(.blue)
                    //                        .padding(.bottom,10)
                    
                    if(homeViewModel.getMoviePlayStatus(index: SceneDelegate.appOpenPosition) == true){
                        OttButtonView(
                            buttonText: LocalizedStringKey("action_play"),
                            buttonColor: Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                            buttonTextColor: .white,
                            width: Constants.kWidth * 0.20,
                            height: Constants.kHeight * 0.05,
                            textSize: 20,
                            onTapAction: {
                                isPlayVideo = true
                                printLog("Season Count -> \(homeViewModel.getSeasonCount(index: SceneDelegate.appOpenPosition)) >>> Episode Count -> \(homeViewModel.getEpisodeCount(index: SceneDelegate.appOpenPosition,seasonIndex: 0))")
//                                movieInfoViewModel.callSaveVideoWatchDetails(viewCallBack: {}, viewErrorCallBack: {_ in
//
//                                })
                                
                                printLog("Play button tapped..!")
                                printLog("Banner Video Watch Time -> \(homeViewModel.getMovieUrl(index: SceneDelegate.appOpenPosition))")
                            }
                        )
                    }else if(homeViewModel.getVideoContentType(index: SceneDelegate.appOpenPosition) == "PPV"){
                        OttButtonView(
                            buttonText: LocalizedStringKey("Subscribe"),
                            buttonColor: Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                            buttonTextColor: .white,
                            width: Constants.kWidth * 0.20,
                            height: Constants.kHeight * 0.05,
                            textSize: 20,
                            onTapAction: {
                                //isSubscribeMovieFromHome = true
                            
                                paymentAlertCallback()
                           
                            
                                printLog("URL Test -> https://www.fridaay.com/#/account/changeplan?auth=\(userDefaults?.accessToken ?? "")")
                                print("Video Rent ID -> \(homeViewModel.getBannerVideoId(index: 0)) >>> http://15.207.154.201/option1/#/payment?type=video&content_id=\(homeViewModel.getBannerVideoId(index: 0))&token=\(userDefaults?.accessToken ?? "")")
                            }
                        )
                        .fullScreenCover(isPresented: $isSubscribeMovieFromHome){
                            if(!isLoadingWebView) {
                                VStack(alignment: .leading){
                                    Button(action: {
                                        isSubscribeMovieFromHome = false
                                    }) {
                                        HStack {
                                            Image(systemName: "chevron.backward") // set image here
                                                .aspectRatio(contentMode: .fit)
                                                .foregroundColor(.blue)
                                            Text("Go back")
                                                .foregroundStyle(.blue)
                                        }
                                    }
                                    .padding(.top,10)
                                    .padding(.leading,10)
                                    
                                    WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/account/changeplan?auth=\(userDefaults?.accessToken ?? "")")!, showWebView: $isSubscribeMovieFromHome,isLoadingPayment: $isLoadingWebView,isWebCompleted: {status in
                                        print("\(status)   get the subscription trigger value event \(isLoadingWebView)")
                                        isLoadingWebView = true
                                        isSubscribeMovieFromHome = false
                                        
                                    })
                                }
                            }
                        }
                    }else if(homeViewModel.getVideoContentType(index: SceneDelegate.appOpenPosition) == "PREMIUM"){
                        OttButtonView(
                            buttonText: LocalizedStringKey("action_rent_to_watch"),
                            buttonColor: Color(ColorPalette.ottOceanBlue),
                            buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                            buttonTextColor: .white,
                            width: Constants.kWidth * 0.20,
                            height: Constants.kHeight * 0.05,
                            textSize: 20,
                            onTapAction: {
                                isRentMovieFromHome = true
                                printLog("Rent button tapped..!")
                                print("Video Rent ID -> \(homeViewModel.getBannerVideoId(index: 0)) >>> http://15.207.154.201/option1/#/payment?type=video&content_id=\(homeViewModel.getBannerVideoId(index: 0))&token=\(userDefaults?.accessToken ?? "")")
                            }
                        )
                        .fullScreenCover(isPresented: $isRentMovieFromHome){
                            VStack(alignment: .leading){
                                Button(action: {
                                    isRentMovieFromHome = false
                                }) {
                                    HStack {
                                        Image(systemName: "chevron.backward") // set image here
                                            .aspectRatio(contentMode: .fit)
                                            .foregroundColor(.white)
                                        Text("Go back")
                                            .foregroundStyle(.white)
                                    }
                                }
                                .padding(.top,10)
                                .padding(.leading,10)
                                //                                        WebViewLoadOTT(url: URL(string: "http://15.207.154.201/option1/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovie,isLoadingkumar:$isLoadingRk)
                                
                                WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/payment?type=video&content_id=\(homeViewModel.getBannerVideoId(index: 0))&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovieFromHome,isLoadingPayment: $isLoadingWebView,isWebCompleted: {status in
                                    print("\(status)   get the trigger value event \(isLoadingWebView)")
                                    isLoadingWebView = true
                                    isRentMovieFromHome = false
                                    
                                })
                            }
                        }
                    }
                    
//                    OttButtonView(
//                        buttonText: LocalizedStringKey("action_play"),
//                        buttonColor: Color(ColorPalette.ottOceanBlue),
//                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
//                        buttonTextColor: .white,
//                        width: Constants.kWidth * 0.30,
//                        height: Constants.kHeight * 0.06,
//                        onTapAction: {
//                            isPlayVideo = true
//                            printLog("Screen Total Width -> \(Constants.kWidth * 0.30) &&& Screen Total Height -> \(Constants.kHeight * 0.24)")
//                            print("Movie URL -> \(homeViewModel.getMovieUrl(index: 0)) >> Start -> \(homeViewModel.getMovieStartSkipTime(index: 0)) >> End -> \(homeViewModel.getMovieEndSkipTime(index: 0))")
//                        }
//                    )
                }.padding(.bottom,30)
                    .onReceive(NotificationCenter.default.publisher(for: UIApplication.didBecomeActiveNotification)) { value in
                   printLog("  onReceive called \(value) ")
                    if(self.isSubscribeUrlOpened){
                        self.isSubscribeUrlOpened = false
                    }
                }
                Spacer().frame(width: Constants.kWidth * 0.10)
                NavigationLink("", destination: VideoPlayerView(isShowPortraitMode: false,videoUrl: homeViewModel.getBannerSeasonArrayCount(index: SceneDelegate.appOpenPosition, seasonIndex: 0) != 0 ?  homeViewModel.getNextEpisodeUrl(index: SceneDelegate.appOpenPosition,seasonIndex: 0,episodeIndex: 0) : homeViewModel.getMovieUrl(index: SceneDelegate.appOpenPosition)  ,skipStartTimeFromVideo: homeViewModel.getMovieStartSkipTime(index: SceneDelegate.appOpenPosition),skipEndTimeFromVideo: homeViewModel.getMovieEndSkipTime(index: SceneDelegate.appOpenPosition),nextEpisodeTimeFromVideo: homeViewModel.getBannerNextEpisodeStartTime(index: SceneDelegate.appOpenPosition),nextEpisodeEndTimeFromVideo: homeViewModel.getBannerNextEpisodeEndTime(index: SceneDelegate.appOpenPosition), showEpisodeButton: true,currentEpisodeIndex: 0,currentSeasonIndex: 0, getProfileImageFromHome: imageUrl, getCurrentTimeFromVideo: 0,getVideoId: homeViewModel.getBannerVideoId(index: SceneDelegate.appOpenPosition, sub_index: 0),getSubVideoId: homeViewModel.getBannerSubVideoId(index: SceneDelegate.appOpenPosition, sub_index: 0),getVideoWatchTime: homeViewModel.getBannerVideoWatchTime(index: SceneDelegate.appOpenPosition),isNavigateFromHomeView: true,currentIndex: SceneDelegate.appOpenPosition), isActive: $isPlayVideo)
                Button(action: {
                    isShowMovieInfo = true
                }){
                    VStack {
                        Image(systemName: "info.circle")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .foregroundColor(.white)
                            .frame(width: 20,height: 20)
                        Text("Info")
                            .foregroundColor(.white)
                            .font(.system(size: 18,weight: .bold))
                    }
                }
                NavigationLink("", destination: MovieDetailUIView(video_id: homeViewModel.video_id, sub_video_id: homeViewModel.sub_video_id, profileImage: imageUrl, selectedEpisodeIndex: 0), isActive: $isShowMovieInfo)
            }
                .padding(.leading,30)
                .padding(.trailing,30)
            //                .padding(.bottom,10)
            ,alignment: .bottom
        )
    }
    func callAddRemoveWishList(){
        printLog("init wishlist value \(homeViewModel.isAddRemoveWish)")
        if(homeViewModel.isAddRemoveWish == false){
            homeViewModel.callAddWishList(viewCallBack: {}, viewErrorCallBack:  {errorResponse in})
        }else{
            homeViewModel.callRemoveWishList(viewCallBack: {}, viewErrorCallBack:  {errorResponse in})
        }
        homeViewModel.isAddRemoveWish = !homeViewModel.isAddRemoveWish
    }
}


struct HeaderViewForiPad: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var isOpenHomeOptions = false
    @State private var isOpenCategoriesOptions = false
    @State private var isNavigateSearchScreen = false
    @State private var isChangeProfile = false
    @State var profileImageUrl:String = ""
    @State var profileName:String = ""
    
    @StateObject var homeViewModel: HomeViewModel
    
    var body: some View {
        VStack {
            HStack {
                Image("logo_f_ott")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 40,height: 40)
                    .padding(.leading,10)
                Spacer()
//                Button(action: {
//                    isNavigateSearchScreen = true
//                }){
//                    Image(systemName: "magnifyingglass")
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .frame(width: 20,height: 20)
//                        .foregroundColor(.white)
//                        .padding(.trailing,15)
//                }
//                NavigationLink("", destination: SearchUIView(),isActive: $isNavigateSearchScreen)
                Button(action: {
                    isChangeProfile = true
                }){
                    AsyncImage(url: URL(string: profileImageUrl)){ phase in
                        
                        if let image =
                            phase.image{
                            image
                                .resizable()
                                .frame(width: 30,height: 30)
                            
                        }
                        else if phase.error != nil{
                            Text("Couldn't load image")
                                .foregroundColor(.white)
                        }
                        else{
                            
                            ProgressView()
                        }
                    }
                }
            }
            .padding(.trailing,10)
            .padding(.top,30)
            NavigationLink("", destination: ProfileAndSignoutView(selectedProfileImageUrl: profileImageUrl,selectedProfileName: profileName),isActive: $isChangeProfile)
            HStack {
                Button(action: {
                    self.isOpenHomeOptions.toggle()
                    self.homeViewModel.callFetchVideo(viewCallBack: {},viewErrorCallBack:{
                        errorResponse in
                    })
                }){
                    HStack {
                        Text(homeViewModel.selectedGenreType)
                            .foregroundColor(Color(ColorPalette.ott_palette_grey_500))
                            .font(.system(size: 24,weight: .medium))
                        Image(systemName: "chevron.down")
                            .foregroundColor(.white)
                            .frame(width: 15,height: 16)
                    }
                    
                    
                }
                .fullScreenCover(isPresented: $isOpenHomeOptions){
                    NavigationView{
                        HomeBottomSliderViewForiPad(homeViewModel: homeViewModel)
                            .padding(.top,Constants.kHeight * 0.15)
                            .background(BackgroundBlurView())
                            .ignoresSafeArea()
                    }
                    .background(BackgroundBlurView())
                    
                }
                //                Spacer().frame(width: 30)
                //                Button(action: {
                //
                //                    if(homeViewModel.getAllVideoGenresResponse().count != 0){
                //                        self.isOpenCategoriesOptions.toggle()
                //                        if(homeViewModel.selectedType == ""){
                //                            self.homeViewModel.callAllVideoGenres(viewCallBack: {}, viewErrorCallBack: {
                //                                errorResponse in
                //                            })
                //                        }else{
                //                            self.homeViewModel.callAllVideoGenresWithType(viewCallBack: {}, viewErrorCallBack: {
                //                                errorResponse in
                //                            })
                //                        }
                //                        printLog("If Part >>>")
                //                    }else if(homeViewModel.selectedType == ""){
                //                        self.isOpenCategoriesOptions.toggle()
                //                        self.homeViewModel.callAllVideoGenres(viewCallBack: {}, viewErrorCallBack: {
                //                            errorResponse in
                //                        })
                //                        printLog("Else if >>>")
                //                    }else{
                //                        printLog("Else Part >>>")
                //                    }
                //
                ////                    if(homeViewModel.selectedType == ""){
                ////                        self.homeViewModel.callAllVideoGenres(viewCallBack: {}, viewErrorCallBack: {
                ////                            errorResponse in
                ////                        })
                ////                    }else{
                ////                        self.homeViewModel.callAllVideoGenresWithType(viewCallBack: {}, viewErrorCallBack: {
                ////                            errorResponse in
                ////                        })
                ////                    }
                //
                //                    print("Categories count >>> \(homeViewModel.getAllVideoGenresResponse().count)")
                //                }){
                //                    HStack {
                //                        Text(homeViewModel.selectedCategoryType)
                //                            .foregroundColor(.white)
                //                            .font(.system(size: 20,weight: .bold))
                //                        Image(systemName: "chevron.down")
                //                            .foregroundColor(.white)
                //                            .frame(width: 15,height: 16)
                //                    }
                //                }
                //                .fullScreenCover(isPresented: $isOpenCategoriesOptions){
                //                    ZStack {
                //                        CategoriesBottomSliderViewForiPad(homeViewModel: homeViewModel)
                //                            .padding(.top,Constants.kHeight * 0.08)
                //                    }
                //                    .background(BackgroundBlurView())
                //                    .ignoresSafeArea()
                //                }
                //
                                Spacer()
                            }
                            .padding(.leading,20)
                            .padding(.top,10)
            
        }
        .onAppear(){
            print("Image URL -> \(profileImageUrl) >>> Name -> \(profileName)")
        }
    }
}

struct BottomCategoryTitleForiPad: View {
    @StateObject var homeViewModel: HomeViewModel
    var index: Int{
        didSet{
            printLog("value of did set \(index)")
        }
    }
    
    var body: some View {
        Text("\(homeViewModel.getCategoryNamesByIndex(index: index))")
            .foregroundColor(.white)
            .multilineTextAlignment(.leading)
            .font(.system(size: 20,weight: .bold))
            .padding(.top,10.0)
            .padding(.bottom,10.0)
            .padding(.leading,10.0)
    }
}

struct BottomCategoryImageViewForiPad: View {
  @StateObject var homeViewModel: HomeViewModel
    @State private var isNaviagteMovieInfo = false

    @State  var currentChildIndex: Int?
    @State var imageUrl:String = ""
    @State var userName:String = ""


    var index: Int
    
    var body: some View {
        VStack {
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHStack {
                    ForEach(homeViewModel.getVideosListByIndex(parentIndex:index).indices, id: \.self) { childIndex in
                        Button(action: {
                            currentChildIndex = childIndex
                                                        isNaviagteMovieInfo = true
                            print("Image from Home -> \(imageUrl)")
                        }){
                            AsyncImage(url: URL(string:homeViewModel.getVideoByIndex(parentIndex: index, index: childIndex))){phase in
                                switch phase {
                                case .empty:
                                    ShimmerEffect()
                                        .frame(width: Constants.kWidth * 0.24 ,height: Constants.kHeight * 0.30)
                                        .scaledToFit()
                                        .padding(.leading,10)
                                        .padding(.bottom,10)
                                    
                                case .success(let image):
                                    image
                                        .resizable()
                                        .frame(width: Constants.kWidth * 0.24 ,height: Constants.kHeight * 0.30)
                                        .scaledToFit()
//                                        .padding(.leading,10)
                                        .padding(.bottom,10)
                                case .failure:
                                    ShimmerEffect()
                                        .frame(width: Constants.kWidth * 0.24 ,height: Constants.kHeight * 0.30)
                                        .scaledToFit()
                                        .padding(.leading,10)
                                        .padding(.bottom,10)
                                    
                                @unknown default:
                                    EmptyView()
                                }
                            }
                            
                        }
                        .onAppear(){
                            var pageCount = homeViewModel.getVideoListPageCount(position:index)
                            var videoList = homeViewModel.getCategoryByVideoListCount(position:index)
                            pageCount = pageCount == 0 ? 1 : pageCount
                            printLog(" button enter Zstack \(childIndex) \(pageCount) \(videoList) \(currentTime())")
                            if(videoList>9){
                            if(childIndex > (videoList)-2){
                                homeViewModel.updatePageCount(position: index)
                            }
                            }
                        }
                        
                    }
                }
               
            }
            .padding(.leading,10)
            .background(
                NavigationLink("", destination: MovieDetailUIView(video_id:isNaviagteMovieInfo ? homeViewModel.getVideoByIndexId(parentIndex: index, index: currentChildIndex ?? 0) : "",sub_video_id:isNaviagteMovieInfo ? homeViewModel.getSubVideoByIndexId(parentIndex: index, index: currentChildIndex ?? 0):"", profileImage: imageUrl,  selectedEpisodeIndex: 0),isActive: $isNaviagteMovieInfo) )
            //                                    .onAppear(){
            //                                        printLog(" List On Apper called \(index) id \(homeViewModel.getCategoryId(index: index))")
            //                                    let videoListPosition = index < (homeViewModel.getCategoryNames().count) - 1   ? index + 1 : index
            //                                        self.homeViewModel.callGetVideoByCategory(position:videoListPosition,viewCallBack: {}, viewErrorCallBack: { error in })
            //
            //                                    }
        }
    }
    func currentTime()->String{
        let date = Date()
        let dateFormater = DateFormatter()
        dateFormater.dateFormat =  "HH:mm:ss"
        return dateFormater.string(from: date)
    }
}


struct HomeBottomSliderViewForiPad: View {
    @StateObject var homeViewModel: HomeViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var isOpenHomeOptions = false
    @State private var isNavigateToMyList = false

    var body: some View {
        VStack {
            //                Spacer().frame(height: 50)
            ScrollView {
                
                ForEach(homeViewModel.getVideoTypeResponseItem().indices, id: \.self) { index in
                    Button(action: {
                        printLog("Navigate to my list >> \(homeViewModel.getVideoTypeResponseItemTitle(index: index))")
                        if(homeViewModel.getVideoTypeResponseItemTitle(index: index) == "My List"){
//                            presentationMode.wrappedValue.dismiss()
                            printLog("Navigate to my list >> \(homeViewModel.getVideoTypeResponseItemTitle(index: index))")
                            isNavigateToMyList = true
                            
                        }else if(homeViewModel.selectedType != ""){
                            homeViewModel.selectedGenreType = homeViewModel.updateSelectedType(index: index)
                            homeViewModel.selectedType = ""
                            homeViewModel.genres = ""
                            homeViewModel.callCategoryByFilter(index: index)
                            presentationMode.wrappedValue.dismiss()
                        }
                        else{
                            homeViewModel.selectedGenreType = homeViewModel.updateSelectedType(index: index)
                            homeViewModel.selectedType = homeViewModel.getVideoTypeResponseItemTitle(index: index)
                            homeViewModel.callCategoryByFilter(index: index)
                            presentationMode.wrappedValue.dismiss()
                        }
                        print("Selected type ->> \(homeViewModel.selectedType)")
                    }){
                        Text("\(homeViewModel.getVideoTypeResponseItemTitle(index: index))")
                            .foregroundColor(.white)
                            .font(.system(size: 24,weight: .medium))
                            .padding()
                            .padding(.leading,10)
                            .frame(width: Constants.kWidth,alignment: .leading)
                        
                    }
                }
                NavigationLink("", destination: MyWishListView(),isActive: $isNavigateToMyList)
                
            }
            .frame(width: Constants.kWidth,alignment: .leading)
            
            Button(action: {
                presentationMode.wrappedValue.dismiss()
            }) {
                Image(systemName: "multiply")
                //                        .resizable()
                    .padding(18)
                    .frame(width: Constants.kWidth * 0.25, height: Constants.kHeight * 0.06)
                    .foregroundColor(Color.black)
                    .background(Color.white)
                    .clipShape(Circle())
                    .padding(.bottom,Constants.kHeight * 0.20)
                
            }
            
        }
        .frame(width: Constants.kWidth,height: Constants.kHeight)
        
    }
}

struct CategoriesBottomSliderViewForiPad: View {
    @StateObject var homeViewModel: HomeViewModel
    @Environment(\.presentationMode) var presentationMode
    var body: some View {
        
        VStack {
            ScrollView {
//                ForEach(homeViewModel.getAllVideoGenresResponse().indices, id: \.self) { index in
//                    Button(action: {
//                        homeViewModel.updateSelectedCategoryType(index: index)
//                        presentationMode.wrappedValue.dismiss()
//                    }){
//                        Text("\(homeViewModel.getAllVideoGenresTitleList(index: index))")
//                            .foregroundColor(.white)
//                            .font(.system(size: 20,weight: .medium))
//                            .padding()
//                            .padding(.leading,10)
//                            .frame(width: Constants.kWidth,alignment: .leading)
//                    }
//                }
                if(homeViewModel.selectedType == ""){
                    ForEach(homeViewModel.getAllVideoGenresResponse().indices, id: \.self) { index in
                        Button(action: {
                            homeViewModel.updateSelectedCategoryType(index: index)
                            presentationMode.wrappedValue.dismiss()
                        }){
                            Text("\(homeViewModel.getAllVideoGenresTitleList(index: index))")
                                .foregroundColor(.white)
                                .font(.system(size: 20,weight: .medium))
                                .padding()
                                .padding(.leading,10)
                                .frame(width: Constants.kWidth,alignment: .leading)
                        }
                    }
                }else{
                    ForEach(homeViewModel.getAllVideoGenresByTypeResponse().indices, id: \.self) { index in
                        Button(action: {
                            homeViewModel.updateSelectedCategory(index: index)
                            homeViewModel.genres = homeViewModel.getCategoriesId(index: index)
                            print("Category ID -> \(homeViewModel.genres)")
                            callBannerVideoInitAPITest()
                            homeViewModel.callHorizontalCategoryListTitleAPI(viewCallBack: {
                            },viewErrorCallBack:{
                                errorResonse in
                                printLog(" error values \(errorResonse)")})
                            presentationMode.wrappedValue.dismiss()
                        }){
                            if(homeViewModel.selectedType == "" && homeViewModel.genres == ""){
                                Text(homeViewModel.selectedCategoryType)
                                    .foregroundColor(.white)
                                    .font(.system(size: 20,weight: .medium))
                                    .padding()
                                    .padding(.leading,10)
                                    .frame(width: Constants.kWidth,alignment: .leading)
                            }else{
                                Text("\(homeViewModel.getAllVideoGenresTitleListByType(index: index))")
                                    .foregroundColor(.white)
                                    .font(.system(size: 20,weight: .medium))
                                    .padding()
                                    .padding(.leading,10)
                                    .frame(width: Constants.kWidth,alignment: .leading)
                            }
                            
                                
                        }
                    }
                }

                
            }
            .frame(width: Constants.kWidth,alignment: .leading)
            
            Button(action: {
                presentationMode.wrappedValue.dismiss()
            }) {
                Image(systemName: "multiply")
                //                        .resizable()
                    .padding(18)
                    .frame(width: Constants.kWidth * 0.25, height: Constants.kHeight * 0.06)
                    .foregroundColor(Color.black)
                    .background(Color.white)
                    .clipShape(Circle())
                    .padding(.bottom,Constants.kHeight * 0.06)
            }
            
        }
        
    }
    
    func callBannerVideoInitAPITest(){
        SceneDelegate.onResumeCallBack = {
            homeViewModel.callGetVideoById(position: SceneDelegate.appOpenPosition, viewCallBack: {
                                callGetAllCategoryListAPI()
                            }, viewErrorCallBack: {errorResonse in
                            })
            homeViewModel.callAllBannerVideo(viewCallBack: {
                if((homeViewModel.getAllBannerReponseModelCount()-1) < SceneDelegate.appOpenPosition){
                    SceneDelegate.appOpenPosition = 0
                }
                
                homeViewModel.callGetVideoById(position: SceneDelegate.appOpenPosition, viewCallBack: {
                    callGetAllCategoryListAPI()
                }, viewErrorCallBack: {errorResonse in
                })
            },viewErrorCallBack:{
                errorResonse in
            })
        }
        SceneDelegate.homeViewOpened = true
        homeViewModel.callGetVideoById(position: SceneDelegate.appOpenPosition, viewCallBack: {
                            callGetAllCategoryListAPI()
                        }, viewErrorCallBack: {errorResonse in
                        })
        homeViewModel.callAllBannerVideo(viewCallBack: {
            if((homeViewModel.getAllBannerReponseModelCount()-1) < SceneDelegate.appOpenPosition){
                SceneDelegate.appOpenPosition = 0
            }
            
            homeViewModel.callGetVideoById(position: SceneDelegate.appOpenPosition, viewCallBack: { callGetAllCategoryListAPI() }, viewErrorCallBack: {errorResonse in
            })
        },viewErrorCallBack:{
            errorResonse in
        })
    }
    
    func callGetAllCategoryListAPI(){
        homeViewModel.callHorizontalCategoryListTitleAPI(viewCallBack: {
        },viewErrorCallBack:{
            errorResonse in
            printLog(" error values \(errorResonse)")})
    }

}
