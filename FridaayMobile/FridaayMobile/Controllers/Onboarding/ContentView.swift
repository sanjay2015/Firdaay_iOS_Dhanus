//
//  ContentView.swift
//  OnBoardSwiftUI - Netflix
//

import SwiftUI
import FridaayOttCore
import FirebaseMessaging

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

struct ContentView: View {
    @Inject
    var userDefaults: UserDefaultSource?
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    @StateObject var saveDeviceTokenViewModel: SaveDeviceTokenViewModel = SaveDeviceTokenViewModel()
    
    @ObservedObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    @State var isNavigateToProfileView = false
    
    @State var splashScreen  = true
    var body: some View {
        ZStack {
            Group {
                if splashScreen {
                    LottieSplashScreen()
                }
                else {
                    MainView()
                }
            }
            .onAppear {
                appDelegate.appNotificationManager().navigateToScreen = nil
                UIApplication.shared.applicationIconBadgeNumber = 0
                Task{
                    printLog(" Notification request called")

                                    await appDelegate.appNotificationManager().request()
                    
                }
                printLog("User default FCM -> \(userDefaults?.fcmToken ?? "Not passed")")
                
                DispatchQueue
                    .main
                    .asyncAfter(deadline:
                            .now() + 7) {
                                if( getUserDefaultModel.getToken().isEmpty )
                                {
                                    
                                    self.splashScreen = false
                                    
                                }else{
                                    isNavigateToProfileView = true
                                }
                            }
            }
            .task {
                await appDelegate.appNotificationManager().getAuthStatus()  
            }
            NavigationLink("", destination: SelectProfileView(),isActive: $isNavigateToProfileView)
        }
        
    }
}

struct MainView: View {
    
    @Inject
    var userDefaults: UserDefaultSource?
    @ObservedObject var showCaseViewModel:GetUserDefaultModel = GetUserDefaultModel()
    @State private var isSignUp: Bool = false
    @StateObject var saveDeviceTokenViewModel: SaveDeviceTokenViewModel = SaveDeviceTokenViewModel()
    
    @StateObject var showcaseImageUrlListViewModel: ShowcaseViewModel = ShowcaseViewModel()
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    weak var navigationController: UINavigationController?
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    init() {
        
        UIPageControl.appearance().currentPageIndicatorTintColor = ColorTheme.buttonGettingStart
        UIPageControl.appearance().pageIndicatorTintColor = UIColor.white.withAlphaComponent(1.0)
        if showCaseViewModel.getUserVisitOnboardingStatus() {
            mainNavigationController.popViewController(animated: false)
        }
    }
    
    @State var selectedPage = 0
    var body: some View {
        ZStack{
            Color.black
                .edgesIgnoringSafeArea(.all)
            
            VStack{
                
                ZStack{
                    TabView(selection: $selectedPage)
                    {
                        ForEach(0..<showcaseImageUrlListViewModel.getShowcaseImageUrlListCount(),id: \.self){
                            index in AsyncImage(url:
                                                    URL(string: showcaseImageUrlListViewModel.getShowcaseImageURL(index: index))
                            ) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                
                            } placeholder: {
                                ProgressView()
                            }
                        }
                    }
                    .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
                }.offset(x: 0, y: 20)
                
                if UIDevice.current.userInterfaceIdiom == .pad {
                    OttButtonView(
                        buttonText: LocalizedStringKey("action_getting_started"),
                        buttonColor: Color(ColorPalette.ottOceanBlue),
                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                        buttonTextColor: .white,
                        width: Constants.kWidth,
                        height: Constants.kHeight * 0.06,
                        textSize: 24,
                        onTapAction: {
                            isSignUp = true
                            //                      showCaseViewModel.setUserVisitOnboardingStatus()
                        }
                    )
                    .padding(.top,10)
                }else if horizontalSizeClass == .compact {
                    OttButtonView(
                        buttonText: LocalizedStringKey("action_getting_started"),
                        buttonColor: Color(ColorPalette.ottOceanBlue),
                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                        buttonTextColor: .white,
                        width: Constants.kWidth,
                        height: Constants.kHeight * 0.06,
                        onTapAction: {
                            isSignUp = true
                            //                      showCaseViewModel.setUserVisitOnboardingStatus()
                        }
                    )
                    .padding(.top,10)
                }
                NavigationLink("", destination: LoginView(),isActive: $isSignUp)
            }
            
            //            if (selectedPage == 0){
            //                SwipeViewContainer()
            //            }
            //            if (selectedPage == 1){
            //                SwipeViewContainer()
            //            }
            //            if (selectedPage == 2){
            //                SwipeViewContainer()
            //            }
            //            if (selectedPage == 3){
            //                SwipeViewContainer()
            //            }
            //            if (selectedPage == 4){
            //                SwipeViewContainer()
            //            }
        }
        .overlay(){
            if UIDevice.current.userInterfaceIdiom == .pad {
                SwipeViewContainerForiPad()
            }else if horizontalSizeClass == .compact {
                SwipeViewContainer()
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear(){
            printLog("Main View FCM -> \(userDefaults?.fcmToken ?? "")")
            showcaseImageUrlListViewModel.callShowcaseImageUrlList(viewCallBack: {}, viewErrorCallBack: {
                errorResponse in
                printLog("Error Response >>> \(errorResponse)")
            })
            printLog("Showcase Image onAppear called >>>>")
            saveDeviceTokenViewModel.callSaveDeviceToken(FcmToken: userDefaults?.fcmToken ?? "", device: "ios", user_token: "", viewCallBack: {}, viewErrorCallBack: {
                errorResponse in
                printLog("Save Device Token -> \(errorResponse)")
            })
        }
    }
}


//MARK: Netflix Splash Screen
struct SplashScreen: View {
    var body: some View {
        ZStack{
            Image("splash_ott")
                .resizable()
                .aspectRatio(contentMode: .fill)
            
                .edgesIgnoringSafeArea(.all)
            
            Image("logo_ott")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 150.0, height: 150.0, alignment: .center)
            
        }
    }
}


///iPhone View

struct LottieSplashScreen: View {
    var body: some View {
        ZStack{
            LottieView(filename: "fridaay_logo")
                .background(Color.black
                    .ignoresSafeArea())
        }
    }
}

//MARK: Top Navigation Bar for Pages 1 , 2 , 3
struct SwipeViewContainer: View {
    @State private var isShowingWebView: Bool = false
    @State private var isShowSignInView: Bool = false
    var body: some View {
        GeometryReader { geometry in
            ZStack{
                HStack{
                    Image("logo_f_ott")
                        .resizable()
                        .frame(width: 36, height: 36)
                    Spacer()
                    
                    //                Button(action: {
                    //                    isShowingWebView = true
                    //                })
                    //                {
                    //                    Text(action_privacy).fontWeight(.bold)
                    //                        .font(.system(size: 14))
                    //                }
                    //
                    //                .foregroundColor(.white)
                    //
                    //                Spacer().frame(width : 20)
                    
                    
                    Button(action: {
                        isShowSignInView = true
                    })
                    {
                        Text("action_sign_up_button").fontWeight(.bold)
                            .font(.system(size: 14))
                    }
                    .foregroundColor(.white)
                    NavigationLink("", destination: SignUpView(), isActive: $isShowSignInView)
                    
                    Spacer().frame(width : 10)
                    
                    //                Menu{
                    //                    Button("action_privacy", action: {
                    //                        isShowingWebView = true
                    //                    })
                    //                    Button("action_faq", action: {
                    //                        isShowingWebView = true
                    //                    })
                    //                    Button("action_help", action: {
                    //                        isShowingWebView = true
                    //                    })
                    //                }label: {
                    //                    Image(systemName: "ellipsis")
                    //
                    //                        .foregroundColor(.white)
                    //
                    //                }
                    //                .sheet(isPresented: $isShowingWebView) {
                    //                    SwiftUIWebView(url: URL(string:"https://help.fridaay.com")!)
                    //                }.frame(height: 45)
                    //                    .foregroundColor(.white)
                }
                .offset(x: 10, y: 20)
                .padding()
                //            .padding(.top,10)
                .padding(.trailing,20)
            }
        }
    }
}


///iPad View

struct SwipeViewContainerForiPad: View {
    @State private var isShowingWebView: Bool = false
    @State private var isShowSignInView: Bool = false
    var body: some View {
        GeometryReader { geometry in
            ZStack{
                HStack{
                    Image("logo_f_ott")
                        .resizable()
                        .frame(width: 50, height: 50)
                    Spacer()
                    
                    //                Button(action: {
                    //                    isShowingWebView = true
                    //                })
                    //                {
                    //                    Text(action_privacy).fontWeight(.bold)
                    //                        .font(.system(size: 14))
                    //                }
                    //
                    //                .foregroundColor(.white)
                    //
                    //                Spacer().frame(width : 20)
                    
                    
                    Button(action: {
                        isShowSignInView = true
                    })
                    {
                        Text("action_sign_up_button").fontWeight(.bold)
                            .font(.system(size: 20))
                    }
                    .foregroundColor(.white)
                    NavigationLink("", destination: SignUpView(), isActive: $isShowSignInView)
                    
                    Spacer().frame(width : 10)
                    
                    //                Menu{
                    //                    Button("action_privacy", action: {
                    //                        isShowingWebView = true
                    //                    })
                    //                    Button("action_faq", action: {
                    //                        isShowingWebView = true
                    //                    })
                    //                    Button("action_help", action: {
                    //                        isShowingWebView = true
                    //                    })
                    //                }label: {
                    //                    Image(systemName: "ellipsis")
                    //                        .foregroundColor(.white)
                    //                    frame(width: 50, height: 30)
                    //
                    //                }
                    //                .sheet(isPresented: $isShowingWebView) {
                    //                    SwiftUIWebView(url: URL(string:"https://help.fridaay.com")!)
                    //                }.frame(height: 45)
                    //                    .foregroundColor(.white)
                }
                .offset(x: 10, y: 40)
                .padding()
                //            .padding(.top,10)
                .padding(.trailing,20)
            }
        }
    }
}
