//
//  ProfileAndSignoutView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 27/09/23.
//

import SwiftUI
import FridaayOttCore
import WebKit

struct ProfileAndSignoutView: View {
    @StateObject var profileViewModel: ProfileViewModel = ProfileViewModel()
    @State var isNavigateToNotifications = false
    @State var isNavigateToSignOut = false
    @State var isNavigateToSelectProfile = false
    @StateObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    @State var selectedProfileImageUrl:String = ""
    @Environment(\.dismiss) private var dismiss
    @State var isNavigateToAccounts = false
    @State var isNavigateToPrivacyPolicy = false
    @State var isNavigateToTermsOfService = false
    @State var isNavigateToCancellationPolicy = false
    @State var selectedProfileName:String = ""
    @State var errorCode:Int = 0
    @State var isNavigateToContentScreen = false
    @State var isOpenSelectedUrl = false
    @State var selectedIndex: Int = 0
    @State var isShowLoaderView:Bool = true
    @State var selectedWebViewURL: String = ""
    @State var loadedURL: URL? = URL(string: "https://www.fridaay.com/#/home/home")
    @Inject
    var userDefaults: UserDefaultSource?
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    @StateObject var cmsListViewModel: CmsListViewModel = CmsListViewModel()
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            ZStack(){
                Color.black
                    .ignoresSafeArea()
                if(!isShowLoaderView){
                    ScrollView(showsIndicators: false){
                        VStack {
                            //                ScrollView(.horizontal,showsIndicators: false) {
                            //                    HStack(spacing: 20) {
                            //                        ForEach(profileViewModel.getProfileMemberItemListOne().indices,id: \.self) {profile in
                            //                            Button(action: {
                            //                                isNavigateToSelectProfile = true
                            //                            }){
                            //                                VStack(alignment: .center)
                            //                                {
                            //                                    AsyncImage(url: URL(string: "\(profileViewModel.getProfileMemberIcon(index: profile))")){phase in
                            //                                        switch phase {
                            //                                        case .empty:
                            //                                            CardShimmerProfileSelection()
                            //                                                .clipShape(RoundedRectangle(cornerRadius: 6))
                            //                                                .frame(width: 20,height: 20)
                            //                                                .padding(.leading,10)
                            ////                                                    .padding(.bottom,10)
                            //
                            //                                        case .success(let image):
                            //                                            image
                            //                                                .resizable()
                            //                                                .aspectRatio(contentMode: .fit)
                            //                                                .frame(width: 50,height: 50)
                            //                                                .foregroundColor(.white)
                            ////                                                .padding(.all,2)
                            ////                                                .background(Color(ColorPalette.ott_palette_grey_600))
                            //                                                .clipShape(RoundedRectangle(cornerRadius: 6))
                            //
                            //                                        case .failure:
                            //                                            CardShimmerProfileSelection()
                            //                                                .clipShape(RoundedRectangle(cornerRadius: 6))
                            //                                                .frame(width: 20,height: 20)
                            //                                                .padding(.leading,10)
                            //                                                .padding(.bottom,10)
                            //                                        @unknown default:
                            //                                            EmptyView()
                            //                                        }
                            //                                    }
                            //                                }
                            //                            }
                            //                        }
                            //                        .padding(.leading,20)
                            //                        .padding(.bottom,40)
                            //                        .padding(.top,40)
                            //                    }
                            NavigationLink("", destination: SelectProfileView(),isActive: $isNavigateToSelectProfile)
                            //                }
                            //                .overlay(
                            //                    Button(action: {
                            //                        isNavigateToSelectProfile = true
                            //                    }){
                            //                        ChevronRightIcon()
                            //                    },alignment: .trailing
                            //                )
                            
                            AsyncImage(url: URL(string: selectedProfileImageUrl)){phase in
                                switch phase {
                                case .empty:
                                    CardShimmer()
                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                                        .frame(width: 100,height: 100)
                                    
                                    
                                case .success(let image):
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 100,height: 100)
                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                                    
                                case .failure:
                                    CardShimmer()
                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                                        .frame(width: 100,height: 100)
                                    
                                @unknown default:
                                    EmptyView()
                                }
                            }
                            .padding(.top,Constants.kHeight * 0.05)
                            
                            Text("\(selectedProfileName)")
                                .foregroundStyle(.white)
                                .font(.system(size: 30,weight: .bold))
                                .padding(.bottom,30)
                            
                            //Manage Profile
                            Button(action: {
                                isNavigateToSelectProfile = true
                            }){
                                HStack{
                                    Image(systemName: "square.and.pencil.circle")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 25,height: 25,alignment: .center)
                                        .padding(.all,7)
                                        .scaledToFit()
                                        .clipShape(Circle())
                                        .padding(.trailing,10)
                                        .padding(.leading,10)
                                    
                                    Text(LocalizedStringKey("action_manage_profile"))
                                        .foregroundColor(.white)
                                        .font(.system(size: 18,weight: .semibold))
                                    Spacer()
                                    Image(systemName: "chevron.forward")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 10,height: 17)
                                        .scaledToFit()
                                        .padding()
                                        .padding(.trailing,10)
                                }
                                .frame(height: Constants.kHeight * 0.05)
                            }
                            .background(Color(ColorPalette.ott_palette_grey_600))
                            .padding(.leading,20)
                            .padding(.trailing,20)
                            .padding(.bottom,10)
                            
                            
                            
                            //Notifications
                            Button(action: {
                                isNavigateToNotifications = true
                            }){
                                HStack{
                                    Image(systemName: "bell.fill")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 15,height: 17,alignment: .center)
                                        .padding(.all,7)
                                        .background(.red)
                                        .scaledToFit()
                                        .clipShape(Circle())
                                        .padding(.trailing,10)
                                        .padding(.leading,15)
                                    
                                    Text(LocalizedStringKey("action_notifications"))
                                        .foregroundColor(.white)
                                        .font(.system(size: 18,weight: .semibold))
                                    Spacer()
                                    Image(systemName: "chevron.forward")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 10,height: 17)
                                        .scaledToFit()
                                        .padding()
                                        .padding(.trailing,10)
                                }
                                .frame(height: Constants.kHeight * 0.05)
                            }
                            .background(Color(ColorPalette.ott_palette_grey_600))
                            .padding(.leading,20)
                            .padding(.trailing,20)
                            .padding(.bottom,10)
                            
                            //Accounts
                            Button(action: {
                                isNavigateToAccounts = true
                                print("Account -> https://www.fridaay.com/#/account/dashboard?auth=\(userDefaults?.accessToken ?? "")")
                            }){
                                HStack{
                                    Image(systemName: "person.circle")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 25,height: 25,alignment: .center)
                                        .padding(.all,7)
                                        .scaledToFit()
                                        .clipShape(Circle())
                                        .padding(.trailing,5)
                                        .padding(.leading,10)
                                    
                                    Text(LocalizedStringKey("action_accounts"))
                                        .foregroundColor(.white)
                                        .font(.system(size: 18,weight: .semibold))
                                    Spacer()
                                    Image(systemName: "chevron.forward")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 10,height: 17)
                                        .scaledToFit()
                                        .padding()
                                        .padding(.trailing,10)
                                }
                                .frame(height: Constants.kHeight * 0.05)
                            }
                            .background(Color(ColorPalette.ott_palette_grey_600))
                            .padding(.leading,20)
                            .padding(.trailing,20)
                            .padding(.bottom,10)
                            .fullScreenCover(isPresented: $isNavigateToAccounts) {
                                VStack(alignment: .leading){
                                    HStack {
                                        Button(action: {
                                            isNavigateToAccounts = false
                                        }){
                                            Image(systemName: "chevron.backward")
                                                .aspectRatio(contentMode: .fit)
                                                .foregroundColor(.white)
                                                .padding(.all,10)
                                                .background(.gray.opacity(0.6))
                                                .clipShape(Circle())
                                        }
                                        Spacer()
                                        Button(action: {
                                            isNavigateToAccounts = false
                                        }){
                                            Image(systemName: "multiply")
                                                .aspectRatio(contentMode: .fit)
                                                .foregroundColor(.white)
                                                .padding(.all,10)
                                                .background(.gray.opacity(0.6))
                                                .clipShape(Circle())
                                                .padding(.trailing,10)
                                        }
                                    }
                                    .padding(.top,10)
                                    .padding(.leading,10)
                                    SwiftUIWebView(url: URL(string: "https://www.fridaay.com/#/account/dashboard?auth=\(userDefaults?.accessToken ?? "")")!)
                                }
                                .background(.black)
                            }
                            
                            
                            //CMS TITLES LIST
                            ForEach(0..<cmsListViewModel.getCmsListCount(),id: \.self){
                                titleIndex in
                                VStack(spacing: 0){
                                    Button(action: {
                                        selectedIndex = titleIndex
                                        selectedWebViewURL = cmsListViewModel.getCmsListUrls(index: titleIndex)
                                        isOpenSelectedUrl = true
                                        printLog("Selected Index -> \(selectedIndex) imageurl \(cmsListViewModel.getCmsListIconUrls(index: titleIndex))")
                                        printLog("Web View -> \(cmsListViewModel.getCmsListUrls(index: selectedIndex)) >> \(selectedWebViewURL)")
                                    }){
                                        HStack {
                                            if(!cmsListViewModel.getCmsListIconUrls(index: titleIndex).isEmpty ) {
                                                AsyncImage(url: URL(string: cmsListViewModel.getCmsListIconUrls(index: titleIndex))){phase in
                                                    
                                                    switch phase {
                                                    case .empty:
                                                        CardShimmer()
                                                            .frame(width: 25,height: 25,alignment: .center)
                                                            .padding(.all,7)
                                                            .clipShape(Circle())
                                                            .padding(.trailing,5)
                                                            .padding(.leading,10)
                                                        
                                                    case .success(let image):
                                                        image
                                                            .resizable()
                                                            .foregroundColor(.white)
                                                            .frame(width: 25,height: 25,alignment: .center)
                                                            .padding(.all,7)
                                                            .scaledToFit()
                                                            .clipShape(Circle())
                                                            .padding(.trailing,5)
                                                            .padding(.leading,10)
                                                        
                                                    case .failure:
                                                        CardShimmer()
                                                            .frame(width: 25,height: 25,alignment: .center)
                                                            .padding(.all,7)
                                                            .clipShape(Circle())
                                                            .padding(.trailing,5)
                                                            .padding(.leading,10)
                                                    @unknown default:
                                                        EmptyView()
                                                    }
                                                }
                                            }else{
                                                
                                                Image(systemName: "circle.fill")
                                                    .resizable()
                                                    .foregroundColor(.white)
                                                    .frame(width: 10,height: 10)
                                                    .scaledToFit()
                                                    .padding()
                                                
                                            }
                                            
                                            Text(cmsListViewModel.getCmsListTitles(index: titleIndex))
                                                .foregroundColor(.white)
                                                .font(.system(size: 18,weight: .semibold))
                                                .lineLimit(1)
                                            Spacer()
                                            
                                            Image(systemName: "chevron.forward")
                                                .resizable()
                                                .foregroundColor(.white)
                                                .frame(width: 10,height: 17)
                                                .scaledToFit()
                                                .padding()
                                                .padding(.trailing,10)
                                        }
                                        .frame(height: Constants.kHeight * 0.05)
                                    }
                                    .background(Color(ColorPalette.ott_palette_grey_600))
                                    .padding(.leading,20)
                                    .padding(.trailing,20)
                                    .padding(.bottom,10)
                                    .sheet(isPresented: $isOpenSelectedUrl) {
                                        VStack(alignment: .leading){
                                            HStack {
                                                Button(action: {
                                                    isOpenSelectedUrl = false
                                                }){
                                                    Image(systemName: "chevron.backward")
                                                        .aspectRatio(contentMode: .fit)
                                                        .foregroundColor(.white)
                                                        .padding(.all,10)
                                                        .background(.gray.opacity(0.6))
                                                        .clipShape(Circle())
                                                }
                                                
                                                //                                    Text("Go back")
                                                //                                        .foregroundStyle(.white)
                                                Spacer()
                                                Button(action: {
                                                    isOpenSelectedUrl = false
                                                }){
                                                    Image(systemName: "multiply")
                                                        .aspectRatio(contentMode: .fit)
                                                        .foregroundColor(.white)
                                                        .padding(.all,10)
                                                        .background(.gray.opacity(0.6))
                                                        .clipShape(Circle())
                                                        .padding(.trailing,10)
                                                }
                                            }
                                            .padding(.top,10)
                                            .padding(.leading,10)
                                            if(selectedWebViewURL != ""){
                                                SwiftUIWebView(url: URL(string:selectedWebViewURL)!)
                                                    .edgesIgnoringSafeArea(.all)
                                            }
                                        }
                                        .background(.black)
                                    }
                                }
                                
                                
                                //                                .padding(.bottom,10)
                            }
                            
                            
                            
                            NavigationLink("", destination: NotificationsListView(getImageFromProfile: selectedProfileImageUrl),isActive: $isNavigateToNotifications)
                            
                            NavigationLink("", destination: ContentView(),isActive: $isNavigateToContentScreen)
                            
                            OttButtonView(
                                buttonText: LocalizedStringKey("action_sign_out"),
                                buttonColor: Color(ColorPalette.ottOceanBlue),
                                buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                buttonTextColor: .white,
                                width: Constants.kWidth * 0.96,
                                height: Constants.kHeight * 0.05,
                                textSize: 16,
                                onTapAction: {
                                    isNavigateToSignOut = true
                                    printLog("ProfileAndSignoutView Button Tapped>>> ")
                                }
                            )
                            .padding(.top,30)
                            .padding(.bottom,30)
                            NavigationLink("", destination: SignOutView(),isActive: $isNavigateToSignOut)
                            
                            
                            //                    Button(action: {
                            //                        isNavigateToPrivacyPolicy = true
                            //                    }){
                            //                        Text("Privacy Policy")
                            //                            .font(.system(size: 14,weight: .semibold))
                            //                            .foregroundStyle(.white)
                            //                    }
                            //                    .padding(.bottom,40)
                            //                    .padding(.top,50)
                            //                    .sheet(isPresented: $isNavigateToPrivacyPolicy) {
                            //                        SwiftUIWebView(url: URL(string:"https://www.fridaay.com/#/in/cms/privacy-policy?source=webview")!)
                            //                    }.frame(height: 45)
                            //                        .foregroundColor(.white)
                            //
                            //
                            //                    Button(action: {
                            //                        isNavigateToTermsOfService = true
                            //                    }){
                            //                        Text("Terms of service")
                            //                            .font(.system(size: 14,weight: .semibold))
                            //                            .foregroundStyle(.white)
                            //                    }
                            //                    //                .padding(.bottom,20)
                            //                    .sheet(isPresented: $isNavigateToTermsOfService) {
                            //                        SwiftUIWebView(url: URL(string:"https://www.fridaay.com/#/in/cms/terms-of-service?source=webview")!)
                            //                    }.frame(height: 45)
                            //                        .foregroundColor(.white)
                            //
                            //
                            //                    Button(action: {
                            //                        isNavigateToCancellationPolicy = true
                            //                    }){
                            //                        Text("Cancellation Policy")
                            //                            .font(.system(size: 14,weight: .semibold))
                            //                            .foregroundStyle(.white)
                            //                    }
                            //                    .sheet(isPresented: $isNavigateToCancellationPolicy) {
                            //                        SwiftUIWebView(url: URL(string:"https://www.fridaay.com/#/in/cms/cancellation-policy?source=webview")!)
                            //                    }.frame(height: 45)
                            //                        .foregroundColor(.white)
                        }
                    }
                }else{
                    ProgressView()
                        .tint(.white)
                        .scaleEffect(1.5)
                }
            }
            .tabItem {
                //            ZStack {
                //                AsyncImage(url: URL(string: selectedProfileImageUrl),scale: 10){phase in
                //                    switch phase {
                //                    case .empty:
                //                        CardShimmer()
                //                            .clipShape(RoundedRectangle(cornerRadius: 8))
                //                            .frame(width: 5,height: 5)
                //    //                        .padding(.leading,10)
                //                        //.padding(.bottom,10)
                //
                //                    case .success(let image):
                //                        image
                //    //                        .resizable()
                //                            .aspectRatio(contentMode: .fit)
                //                            .frame(width: 5,height: 5)
                //                            .clipShape(RoundedRectangle(cornerRadius: 8))
                //    //                        .padding(.leading,10)
                //    //                        .padding(.bottom,40)
                //    //                        .padding(.top,15)
                //
                //                    case .failure:
                //                        CardShimmer()
                //                        .clipShape(RoundedRectangle(cornerRadius: 8))
                //                            .frame(width: 5,height: 5)
                //    //                        .padding(.leading,10)
                //                        // .padding(.bottom,10)
                //                    @unknown default:
                //                        EmptyView()
                //                    }
                //                }
                //            }
                Image(systemName: "person.crop.circle")
                Text("My Fridaay")
            }
            .onAppear(){
                profileViewModel.callGetProfile(viewCallBack: {}, viewErrorCallBack: {
                    errorResponse in
                    printLog("Error Response>>> \(errorResponse)")
                })
                
                cmsListViewModel.callCmsList(viewCallBack: {}, viewErrorCallBack: {
                    errorResponse in
                    printLog("Error Response >>> \(errorResponse)")
                })
                
                DispatchQueue
                    .main
                    .asyncAfter(deadline:
                            .now() + 2) {
                                isShowLoaderView = false
                                printLog("Count -> \(cmsListViewModel.getCmsListCount()) >>>> CMS Titles -> \(cmsListViewModel.getCmsListTitles(index: selectedIndex)) >>>> CMS URL'S -> \(cmsListViewModel.getCmsListUrls(index: selectedIndex))")
                            }
            }
            .navigationBarTitle("Profiles and more")
            .navigationBarHidden(false)
            //        .navigationBarBackButtonHidden(true)
            //        .navigationBarItems(leading: ProfileAndSignOutNavBackButton(dismiss: self.dismiss))
        }else if horizontalSizeClass == .compact{
            ZStack(){
                Color.black
                    .ignoresSafeArea()
                if(!isShowLoaderView){
                    ScrollView(showsIndicators: false){
                        VStack {
                            //                ScrollView(.horizontal,showsIndicators: false) {
                            //                    HStack(spacing: 20) {
                            //                        ForEach(profileViewModel.getProfileMemberItemListOne().indices,id: \.self) {profile in
                            //                            Button(action: {
                            //                                isNavigateToSelectProfile = true
                            //                            }){
                            //                                VStack(alignment: .center)
                            //                                {
                            //                                    AsyncImage(url: URL(string: "\(profileViewModel.getProfileMemberIcon(index: profile))")){phase in
                            //                                        switch phase {
                            //                                        case .empty:
                            //                                            CardShimmerProfileSelection()
                            //                                                .clipShape(RoundedRectangle(cornerRadius: 6))
                            //                                                .frame(width: 20,height: 20)
                            //                                                .padding(.leading,10)
                            ////                                                    .padding(.bottom,10)
                            //
                            //                                        case .success(let image):
                            //                                            image
                            //                                                .resizable()
                            //                                                .aspectRatio(contentMode: .fit)
                            //                                                .frame(width: 50,height: 50)
                            //                                                .foregroundColor(.white)
                            ////                                                .padding(.all,2)
                            ////                                                .background(Color(ColorPalette.ott_palette_grey_600))
                            //                                                .clipShape(RoundedRectangle(cornerRadius: 6))
                            //
                            //                                        case .failure:
                            //                                            CardShimmerProfileSelection()
                            //                                                .clipShape(RoundedRectangle(cornerRadius: 6))
                            //                                                .frame(width: 20,height: 20)
                            //                                                .padding(.leading,10)
                            //                                                .padding(.bottom,10)
                            //                                        @unknown default:
                            //                                            EmptyView()
                            //                                        }
                            //                                    }
                            //                                }
                            //                            }
                            //                        }
                            //                        .padding(.leading,20)
                            //                        .padding(.bottom,40)
                            //                        .padding(.top,40)
                            //                    }
                            NavigationLink("", destination: SelectProfileView(),isActive: $isNavigateToSelectProfile)
                            //                }
                            //                .overlay(
                            //                    Button(action: {
                            //                        isNavigateToSelectProfile = true
                            //                    }){
                            //                        ChevronRightIcon()
                            //                    },alignment: .trailing
                            //                )
                            
                            AsyncImage(url: URL(string: selectedProfileImageUrl)){phase in
                                switch phase {
                                case .empty:
                                    CardShimmer()
                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                                        .frame(width: 100,height: 100)
                                    
                                    
                                case .success(let image):
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 100,height: 100)
                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                                    
                                case .failure:
                                    CardShimmer()
                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                                        .frame(width: 100,height: 100)
                                    
                                @unknown default:
                                    EmptyView()
                                }
                            }
                            .padding(.top,20)
                            
                            Text("\(selectedProfileName)")
                                .foregroundStyle(.white)
                                .font(.system(size: 30,weight: .bold))
                                .padding(.bottom,30)
                            
                            //Manage Profile
                            Button(action: {
                                isNavigateToSelectProfile = true
                            }){
                                HStack{
                                    Image(systemName: "square.and.pencil.circle")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 25,height: 25,alignment: .center)
                                        .padding(.all,7)
                                        .scaledToFit()
                                        .clipShape(Circle())
                                        .padding(.trailing,10)
                                        .padding(.leading,5)
                                    
                                    Text(LocalizedStringKey("action_manage_profile"))
                                        .foregroundColor(.white)
                                        .font(.system(size: 18,weight: .semibold))
                                    Spacer()
                                    Image(systemName: "chevron.forward")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 10,height: 17)
                                        .scaledToFit()
                                        .padding()
                                        .padding(.trailing,10)
                                }
                            }
                            .background(Color(ColorPalette.ott_palette_grey_600))
                            .padding(.leading,20)
                            .padding(.trailing,20)
                            .padding(.bottom,10)
                            
                            
                            
                            //Notifications
                            Button(action: {
                                isNavigateToNotifications = true
                            }){
                                HStack{
                                    Image(systemName: "bell.fill")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 15,height: 17,alignment: .center)
                                        .padding(.all,7)
                                        .background(.red)
                                        .scaledToFit()
                                        .clipShape(Circle())
                                        .padding(.trailing,10)
                                        .padding(.leading,10)
                                    
                                    Text(LocalizedStringKey("action_notifications"))
                                        .foregroundColor(.white)
                                        .font(.system(size: 18,weight: .semibold))
                                    Spacer()
                                    Image(systemName: "chevron.forward")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 10,height: 17)
                                        .scaledToFit()
                                        .padding()
                                        .padding(.trailing,10)
                                }
                            }
                            .background(Color(ColorPalette.ott_palette_grey_600))
                            .padding(.leading,20)
                            .padding(.trailing,20)
                            .padding(.bottom,10)
                            
                            //Accounts
                            Button(action: {
                                isNavigateToAccounts = true
                                print("Account -> https://www.fridaay.com/#/account/dashboard?auth=\(userDefaults?.accessToken ?? "")")
                            }){
                                HStack{
                                    Image(systemName: "person.circle")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 25,height: 25,alignment: .center)
                                        .padding(.all,7)
                                        .scaledToFit()
                                        .clipShape(Circle())
                                        .padding(.trailing,5)
                                        .padding(.leading,5)
                                    
                                    Text(LocalizedStringKey("action_accounts"))
                                        .foregroundColor(.white)
                                        .font(.system(size: 18,weight: .semibold))
                                    Spacer()
                                    Image(systemName: "chevron.forward")
                                        .resizable()
                                        .foregroundColor(.white)
                                        .frame(width: 10,height: 17)
                                        .scaledToFit()
                                        .padding()
                                        .padding(.trailing,10)
                                }
                            }
                            .background(Color(ColorPalette.ott_palette_grey_600))
                            .padding(.leading,20)
                            .padding(.trailing,20)
                            .padding(.bottom,10)
                            .fullScreenCover(isPresented: $isNavigateToAccounts) {
                                VStack(alignment: .leading){
                                    HStack {
                                        Button(action: {
                                            isNavigateToAccounts = false
                                        }){
                                            Image(systemName: "chevron.backward")
                                                .aspectRatio(contentMode: .fit)
                                                .foregroundColor(.white)
                                                .padding(.all,10)
                                                .background(.gray.opacity(0.6))
                                                .clipShape(Circle())
                                        }
                                        Spacer()
                                        Button(action: {
                                            isNavigateToAccounts = false
                                        }){
                                            Image(systemName: "multiply")
                                                .aspectRatio(contentMode: .fit)
                                                .foregroundColor(.white)
                                                .padding(.all,10)
                                                .background(.gray.opacity(0.6))
                                                .clipShape(Circle())
                                                .padding(.trailing,10)
                                        }
                                    }
                                    .padding(.top,10)
                                    .padding(.leading,10)
                                    SwiftUIWebView(url: URL(string: "https://www.fridaay.com/#/account/dashboard?auth=\(userDefaults?.accessToken ?? "")")!)
                                }
                                .background(.black)
                            }
                            
                            
                            //CMS TITLES LIST
                            ForEach(0..<cmsListViewModel.getCmsListCount(),id: \.self){
                                titleIndex in
                                VStack(spacing: 0){
                                    Button(action: {
                                        selectedIndex = titleIndex
                                        selectedWebViewURL = cmsListViewModel.getCmsListUrls(index: titleIndex)
                                        isOpenSelectedUrl = true
                                        printLog("Selected Index -> \(selectedIndex) imageurl \(cmsListViewModel.getCmsListIconUrls(index: titleIndex))")
                                        printLog("Web View -> \(cmsListViewModel.getCmsListUrls(index: selectedIndex)) >> \(selectedWebViewURL)")
                                    }){
                                        HStack {
                                            if(!cmsListViewModel.getCmsListIconUrls(index: titleIndex).isEmpty ) {
                                                AsyncImage(url: URL(string: cmsListViewModel.getCmsListIconUrls(index: titleIndex))){phase in
                                                    
                                                    switch phase {
                                                    case .empty:
                                                        CardShimmer()
                                                            .frame(width: 25,height: 25,alignment: .center)
                                                            .padding(.all,7)
                                                            .clipShape(Circle())
                                                            .padding(.trailing,5)
                                                            .padding(.leading,5)
                                                        
                                                    case .success(let image):
                                                        image
                                                            .resizable()
                                                            .foregroundColor(.white)
                                                            .frame(width: 25,height: 25,alignment: .center)
                                                            .padding(.all,7)
                                                            .scaledToFit()
                                                            .clipShape(Circle())
                                                            .padding(.trailing,5)
                                                            .padding(.leading,5)
                                                        
                                                    case .failure:
                                                        CardShimmer()
                                                            .frame(width: 25,height: 25,alignment: .center)
                                                            .padding(.all,7)
                                                            .clipShape(Circle())
                                                            .padding(.trailing,5)
                                                            .padding(.leading,5)
                                                    @unknown default:
                                                        EmptyView()
                                                    }
                                                }
                                            }else{
                                                
                                                Image(systemName: "circle.fill")
                                                    .resizable()
                                                    .foregroundColor(.white)
                                                    .frame(width: 10,height: 10)
                                                    .scaledToFit()
                                                    .padding()
                                                
                                            }
                                            
                                            Text(cmsListViewModel.getCmsListTitles(index: titleIndex))
                                                .foregroundColor(.white)
                                                .font(.system(size: 18,weight: .semibold))
                                                .lineLimit(1)
                                            Spacer()
                                            
                                            Image(systemName: "chevron.forward")
                                                .resizable()
                                                .foregroundColor(.white)
                                                .frame(width: 10,height: 17)
                                                .scaledToFit()
                                                .padding()
                                                .padding(.trailing,10)
                                        }
                                    }
                                    .background(Color(ColorPalette.ott_palette_grey_600))
                                    .padding(.leading,20)
                                    .padding(.trailing,20)
                                    .padding(.bottom,10)
                                    .sheet(isPresented: $isOpenSelectedUrl) {
                                        VStack(alignment: .leading){
                                            HStack {
                                                Button(action: {
                                                    isOpenSelectedUrl = false
                                                }){
                                                    Image(systemName: "chevron.backward")
                                                        .aspectRatio(contentMode: .fit)
                                                        .foregroundColor(.white)
                                                        .padding(.all,10)
                                                        .background(.gray.opacity(0.6))
                                                        .clipShape(Circle())
                                                }
                                                
                                                //                                    Text("Go back")
                                                //                                        .foregroundStyle(.white)
                                                Spacer()
                                                Button(action: {
                                                    isOpenSelectedUrl = false
                                                }){
                                                    Image(systemName: "multiply")
                                                        .aspectRatio(contentMode: .fit)
                                                        .foregroundColor(.white)
                                                        .padding(.all,10)
                                                        .background(.gray.opacity(0.6))
                                                        .clipShape(Circle())
                                                        .padding(.trailing,10)
                                                }
                                            }
                                            .padding(.top,10)
                                            .padding(.leading,10)
                                            if(selectedWebViewURL != ""){
                                                SwiftUIWebView(url: URL(string:selectedWebViewURL)!) .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
                                                
                                            }
                                        }
                                        .background(.black)
                                    }
                                }
                                
                                
                                //                                .padding(.bottom,10)
                            }
                            
                            
                            
                            NavigationLink("", destination: NotificationsListView(getImageFromProfile: selectedProfileImageUrl),isActive: $isNavigateToNotifications)
                            
                            NavigationLink("", destination: ContentView(),isActive: $isNavigateToContentScreen)
                            
                            OttButtonView(
                                buttonText: LocalizedStringKey("action_sign_out"),
                                buttonColor: Color(ColorPalette.ottOceanBlue),
                                buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                buttonTextColor: .white,
                                width: Constants.kWidth * 0.90,
                                height: Constants.kHeight * 0.06,
                                onTapAction: {
                                    isNavigateToSignOut = true
                                    printLog("ProfileAndSignoutView Button Tapped>>> ")
                                }
                            )
                            .padding(.bottom,30)
                            NavigationLink("", destination: SignOutView(),isActive: $isNavigateToSignOut)
                            
                            
                            //                    Button(action: {
                            //                        isNavigateToPrivacyPolicy = true
                            //                    }){
                            //                        Text("Privacy Policy")
                            //                            .font(.system(size: 14,weight: .semibold))
                            //                            .foregroundStyle(.white)
                            //                    }
                            //                    .padding(.bottom,40)
                            //                    .padding(.top,50)
                            //                    .sheet(isPresented: $isNavigateToPrivacyPolicy) {
                            //                        SwiftUIWebView(url: URL(string:"https://www.fridaay.com/#/in/cms/privacy-policy?source=webview")!)
                            //                    }.frame(height: 45)
                            //                        .foregroundColor(.white)
                            //
                            //
                            //                    Button(action: {
                            //                        isNavigateToTermsOfService = true
                            //                    }){
                            //                        Text("Terms of service")
                            //                            .font(.system(size: 14,weight: .semibold))
                            //                            .foregroundStyle(.white)
                            //                    }
                            //                    //                .padding(.bottom,20)
                            //                    .sheet(isPresented: $isNavigateToTermsOfService) {
                            //                        SwiftUIWebView(url: URL(string:"https://www.fridaay.com/#/in/cms/terms-of-service?source=webview")!)
                            //                    }.frame(height: 45)
                            //                        .foregroundColor(.white)
                            //
                            //
                            //                    Button(action: {
                            //                        isNavigateToCancellationPolicy = true
                            //                    }){
                            //                        Text("Cancellation Policy")
                            //                            .font(.system(size: 14,weight: .semibold))
                            //                            .foregroundStyle(.white)
                            //                    }
                            //                    .sheet(isPresented: $isNavigateToCancellationPolicy) {
                            //                        SwiftUIWebView(url: URL(string:"https://www.fridaay.com/#/in/cms/cancellation-policy?source=webview")!)
                            //                    }.frame(height: 45)
                            //                        .foregroundColor(.white)
                        }
                    }
                }else{
                    ProgressView()
                        .tint(.white)
                        .scaleEffect(1.5)
                }
            }
            .tabItem {
                //            ZStack {
                //                AsyncImage(url: URL(string: selectedProfileImageUrl),scale: 10){phase in
                //                    switch phase {
                //                    case .empty:
                //                        CardShimmer()
                //                            .clipShape(RoundedRectangle(cornerRadius: 8))
                //                            .frame(width: 5,height: 5)
                //    //                        .padding(.leading,10)
                //                        //.padding(.bottom,10)
                //
                //                    case .success(let image):
                //                        image
                //    //                        .resizable()
                //                            .aspectRatio(contentMode: .fit)
                //                            .frame(width: 5,height: 5)
                //                            .clipShape(RoundedRectangle(cornerRadius: 8))
                //    //                        .padding(.leading,10)
                //    //                        .padding(.bottom,40)
                //    //                        .padding(.top,15)
                //
                //                    case .failure:
                //                        CardShimmer()
                //                        .clipShape(RoundedRectangle(cornerRadius: 8))
                //                            .frame(width: 5,height: 5)
                //    //                        .padding(.leading,10)
                //                        // .padding(.bottom,10)
                //                    @unknown default:
                //                        EmptyView()
                //                    }
                //                }
                //            }
                Image(systemName: "person.crop.circle")
                Text("My Fridaay")
            }
            .onAppear(){
                printLog("User name for Home -> \(selectedProfileName)")
                profileViewModel.callGetProfile(viewCallBack: {}, viewErrorCallBack: {
                    errorResponse in
                    printLog("Error Response>>> \(errorResponse)")
                })
                
                cmsListViewModel.callCmsList(viewCallBack: {}, viewErrorCallBack: {
                    errorResponse in
                    printLog("Error Response >>> \(errorResponse)")
                })
                
                DispatchQueue
                    .main
                    .asyncAfter(deadline:
                            .now() + 2) {
                                isShowLoaderView = false
                                printLog("Inside DispatchQueue User name for Home -> \(selectedProfileName)")
                                printLog("Count -> \(cmsListViewModel.getCmsListCount()) >>>> CMS Titles -> \(cmsListViewModel.getCmsListTitles(index: selectedIndex)) >>>> CMS URL'S -> \(cmsListViewModel.getCmsListUrls(index: selectedIndex))")
                            }
            }
            .navigationBarTitle("Profiles and more")
            .navigationBarHidden(false)
        }
    }
}

struct ProfileAndSignOutNavBackButton: View {
    let dismiss: DismissAction
    
    var body: some View {
        Button(action: {
            dismiss()
        }) {
            HStack{
                Image(systemName: "chevron.backward")
                    .resizable()
                    .foregroundColor(.white)
                    .frame(width: 12,height: 18)
                    .scaledToFit()
                    .padding(.trailing,5)
                    .font(Font.title.weight(.bold))
                Text("Profiles and more")
                    .foregroundColor(.white)
                    .font(.system(size: 16,weight: .semibold))
                
            }
            
        }
    }
}

struct ProfileAndSignoutView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileAndSignoutView()
    }
}

struct ChevronRightIcon: View {
    var body: some View {
        Image(systemName: "chevron.forward")
            .resizable()
            .foregroundColor(.white)
            .frame(width: 20,height: 24)
            .scaledToFit()
            .padding()
            .padding(.trailing,10)
    }
}
