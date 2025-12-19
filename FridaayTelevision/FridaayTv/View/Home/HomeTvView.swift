//
//  HomeTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 31/10/23.
//

import SwiftUI
import FridaayOttCore
import SDWebImage
//import SDWebImageWebPCoder


struct HomeTvView: View {
    @StateObject var homeViewModel: HomeViewModel = HomeViewModel()
    @State var isShowMovieInfo: Bool = false
    @State var isNavigateToSearch: Bool = false
    @State var isNavigateMoreInfo: Bool = false
    @State  var currentChildIndex: Int?
    @State  var currentHomeIndex: Int?
    @State  var currentHomeVerticalIndex: Int?
    @FocusState private var isFocusedHorizontal:Int?
    @FocusState private var isFocusedVertical:Int?
    @State  var selectedImageUrl:String = ""
    @State var isNavigateToCategories: Bool = false
    @State public var isOverlayView:Bool = false
    @State  var getImageUrl:String = ""
    @State  var getProfileName:String = ""
    @StateObject var signOutViewModel: SignOutViewModel = SignOutViewModel()
    @State var isNavigateToVideoPlayer: Bool = false
    @State private var videoURL: URL? = nil
    @StateObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    @State var isNavigateToSignIn: Bool = false
    @FocusState private var nameInFocus: Bool
    @FocusState private var isPlayButtonFocused: Bool // Add a FocusState for the Play button
    
    var body: some View {
        NavigationStack{
            ZStack(alignment: .leading){
                Color.black
                    .ignoresSafeArea()
                HStack(alignment: .center) {
                    VStack{
                        Button(action: {
                            isNavigateToSearch = true
                        }){
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 50,height: 50)
                            .padding(.bottom,15)
                        }
                        .buttonStyle(PlainButtonStyle())
                        .navigationDestination(isPresented: $isNavigateToSearch, destination: {
                            SearchTvView(imageUrlFromHome: getImageUrl, userNameFromHome: getProfileName)
                        })
//                        .focusSection()
                        Button(action: {
                            printLog("Home Icon Clicked ...!")
                            callBannerVideoInitAPI()
                        }){
                            Image(systemName: "house")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 50,height: 50)
                                .padding(.bottom,15)
                        }
                        .buttonStyle(PlainButtonStyle())
                        Button(action: {
                            printLog("Tv Shows Icon Clicked ...!")
                        }){
                            Image(systemName: "tv")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 50,height: 50)
                                .padding(.bottom,15)
                        }
                        .buttonStyle(PlainButtonStyle())
                        Button(action: {
                            printLog("Movies Icon Clicked ...!")
                        }){
                            Image(systemName: "contact.sensor")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 50,height: 50)
                                .padding(.bottom,15)
                        }
                        .buttonStyle(PlainButtonStyle())
                        Button(action: {
                            printLog("Web series Icon Clicked ...!")
                        }){
                            Image(systemName: "rectangle.3.offgrid")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 50,height: 50)
                                .padding(.bottom,15)
                        }
                        .buttonStyle(PlainButtonStyle())
                        Button(action: {
                            isNavigateToCategories = true
                            printLog("All Categories Icon Clicked ...!")
                        }){
                            Image(systemName: "square.3.layers.3d.down.forward")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 50,height: 50)
                        }
                        .padding(.bottom,15)
                        .buttonStyle(PlainButtonStyle())
                        .navigationDestination(isPresented: $isNavigateToCategories, destination: {
                                CategoriesTvView()
                            })
                        Button(action: {
                            printLog("My List Icon Clicked ...!")
                        }){
                            Image(systemName: "plus")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 50,height: 50)
                        }
                        .padding(.bottom,15)
                        .buttonStyle(PlainButtonStyle())
                        Button(action: {
                            signOutViewModel.callSignOut(viewCallBack: {
                                getUserDefaultModel.removeSessionInfo()
                                isNavigateToSignIn = true
                                printLog("Success Callback signout")
                            }, viewErrorCallBack: {
                                errorResponse in
                                printLog("Error Callback signout -> \(errorResponse)")
                            })
                            printLog("Logout Icon Clicked ...!")
                        }){
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 50,height: 50)
                        }
                        .buttonStyle(PlainButtonStyle())
                        .navigationDestination(isPresented: $isNavigateToSignIn, destination: {
                            SignInTvView()
                        })
                    }
                    .padding(.leading,80)
                    .onMoveCommand { direction  in
                        handleMoveCommand(direction: direction)
                        printLog("Edge of the screen reached >>>>")
                    }
                    
                    AsyncImage(url: URL(string: "\(homeViewModel.getMovieBannerImage(index: 0))")){ phase in
                        switch phase {
                        case .empty:
                            HomeShimmerEffect()
                                .frame(width: UIScreen.main.bounds.width * 0.90,height: UIScreen.main.bounds.height)
                                .padding(.leading,10)
                            
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: UIScreen.main.bounds.width * 0.90,height: UIScreen.main.bounds.height)
                                .foregroundColor(.white)
                                .padding(.leading,100)
                            
                        case .failure:
                            HomeShimmerEffect()
                                .frame(width: UIScreen.main.bounds.width * 0.90,height: UIScreen.main.bounds.height)
                                .padding(.leading,10)
                                .padding(.bottom,10)
                        @unknown default:
                            EmptyView()
                        }
                    }
//                    .background(.green)
                    .overlay(
                        //                        LinearGradient(gradient: Gradient(colors: [.black, .clear]),
                        //                                       startPoint: .topLeading,
                        //                                       endPoint: .bottomTrailing)
                        LinearGradient(gradient: Gradient(colors: [.black, .black, .clear]), startPoint: .bottomLeading, endPoint: .top)
                    )
                    .overlay(
                        VStack(alignment: .leading) {
                            Text("\(homeViewModel.getMovieName(index: 0))")
//                            Text("Movie Title")
                                .font(.system(size: 50,weight: .bold))
                                .padding(.top,UIScreen.main.bounds.height * 0.05)
                            HStack(spacing: 0) {
                                Text("73 % match")
                                    .font(.system(size: 23,weight: .bold))
                                    .foregroundColor(.green)
                                    .padding(.trailing,10)
                                Text("2022")
                                    .foregroundColor(.white)
                                    .font(.system(size: 23,weight: .bold))
//                                Text(homeViewModel.getMovieReleasedYear())
//                                    .foregroundColor(.white)
//                                    .font(.system(size: 23,weight: .bold))
                                    .padding(.trailing,10)
//                                Text(homeViewModel.getMovieDuration(parentIndex: currentHomeIndex ?? 0, index: currentChildIndex ?? 0))
//                                    .foregroundColor(.white)
//                                    .font(.system(size: 23,weight: .bold))
//                                    .padding(.trailing,10)
                                Text("HD")
                                    .foregroundColor(.white)
                                    .font(.system(size: 23,weight: .bold))
                                    .padding(.horizontal,10)
                                    .padding(.vertical,5)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color.white, lineWidth: 3)
                                    )
                                    .padding(.trailing,15)
                                Text("5.1")
                                    .foregroundColor(.white)
                                    .font(.system(size: 23,weight: .bold))
                                    .padding(.horizontal,10)
                                    .padding(.vertical,5)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color.white, lineWidth: 3)
                                    )
                                    .padding(.trailing,15)
                                Text("\(homeViewModel.getMaturityRatings(index: 0))")
//                                Text("Check MR")
                                    .foregroundColor(.white)
                                    .padding(.horizontal,10)
                                    .padding(.vertical,5)
                                    .background(Color(ColorPalette.textfield_gradient_end))
                                    .font(.system(size: 23  ,weight: .bold))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color(ColorPalette.textfield_gradient_end), lineWidth: 3)
                                    )
                            }
                            .padding(.bottom,30)
                            Text("\(homeViewModel.getMovieDescription(index: 0))")
//                            Text("Check MD")
                                .foregroundColor(.white)
                                .font(.system(size: 30,weight: .semibold))
                                .frame(width: UIScreen.main.bounds.width * 0.38,alignment: .topLeading)
                                .lineLimit(2)
                                .padding(.bottom,40)
                            HStack{
                                Button(action:{
                                    videoURL = URL(string: "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4")
                                    isNavigateToVideoPlayer = true
                                    print("Simulator width >>>> \(UIScreen.main.bounds.size.width)")
                                }){
                                    Text("Play")
                                        .foregroundColor(.black.opacity(0.5))
                                        .font(.system(size: 20,weight: .bold))
                                        .frame(width: UIScreen.main.bounds.size.width * 0.08, height: 60, alignment: .center)
                                }
                                .buttonStyle(PlainButtonStyle())
                                .background(Color(ColorPalette.ottOceanBlue))
                                .cornerRadius(10)
                                .padding(.leading,5)
                                .navigationDestination(isPresented: $isNavigateToVideoPlayer) {
                                    if let videoURL = videoURL {
                                        VideoPlayerTvView(videoURL: videoURL)
                                    } else {
                                        Text("Invalid URL")
                                            .foregroundColor(.white)
                                    }
                                }
//                                .focusable(nameInFocus)
                                .focused($isPlayButtonFocused) // Bind the FocusState to the Play button
                                Button(action: {
                                    self.homeViewModel.callAllVideoGenres(viewCallBack: {}, viewErrorCallBack: {
                                        errorResponse in
                                    })
                                    isShowMovieInfo = true
                                }){
                                    Text("More Info")
                                        .foregroundColor(.white)
                                        .font(.system(size: 20,weight: .bold))
                                        .frame(width: UIScreen.main.bounds.size.width * 0.08, height: 60, alignment: .center)
                                }
                                .buttonStyle(PlainButtonStyle())
                                .background(.clear)
                                .cornerRadius(10)
                                .navigationDestination(isPresented: $isShowMovieInfo){
                                    MovieInfoTvView(video_id: homeViewModel.video_id,sub_video_id: homeViewModel.sub_video_id,getImageUrl: getImageUrl, getProfileName: getProfileName)
                                }
                                Spacer()
                            }
                            .focusSection()
                            .padding(.bottom, 30)
                            //                           Spacer()
                            ScrollView(showsIndicators: false){
                                VStack(alignment: .leading){
                                    ForEach(homeViewModel.getCategoryNames().indices, id: \.self) { index in
                                        CategoryTitleList(homeViewModel: homeViewModel,index: index)
                                        ScrollView(.horizontal,showsIndicators: false) {
                                            LazyHStack(alignment: .top,spacing: 15) {
                                                ForEach(homeViewModel.getVideosListByIndex(parentIndex:index).indices, id: \.self) { horizontalIndex in
                                                    Button(action: {
                                                        currentHomeIndex = index
                                                        currentChildIndex = horizontalIndex
                                                        isNavigateMoreInfo = true
                                                    
                                                        print("Video ID <<<\(isNavigateMoreInfo ? homeViewModel.getVideoByIndexId(parentIndex: index, index: currentChildIndex ?? 0) : "") >>> SubVideo ID <<< \(isNavigateMoreInfo ? homeViewModel.getSubVideoByIndexId(parentIndex: index, index: currentChildIndex ?? 0):"") >> CurrentChildIndex \(currentChildIndex ?? 0)")
                                                    }){
                                                        AsyncImage(url: URL(string: homeViewModel.getVideoByIndex(parentIndex: index, index: horizontalIndex))){phase in
                                                            switch phase {
                                                            case .empty:
                                                                CardShimmerChooseIcon()
                                                                    .frame(width: UIScreen.main.bounds.width * 0.15,height: UIScreen.main.bounds.height * 0.33)
                                                            case .success(let image):
                                                                image
                                                                    .resizable()
                                                                    .frame(width: UIScreen.main.bounds.width * 0.15,height: UIScreen.main.bounds.height * 0.33)
                                                                    .scaledToFit()
                                                                    .background(Color(ColorPalette.ottOceanBlue))
                                                            case .failure:
                                                                CardShimmerChooseIcon()
                                                                    .frame(width: UIScreen.main.bounds.width * 0.15,height: UIScreen.main.bounds.height * 0.33)
                                                                    .scaledToFit()
                                                                    .padding(.leading,10)
                                                                    .padding(.bottom,10)
                                                            @unknown default:
                                                                EmptyView()
                                                            }
                                                        }
                                                    }
//                                                    .buttonStyle(PlainButtonStyle())
                                                    .focused($isFocusedHorizontal, equals: horizontalIndex)
                                                    .animation(.easeInOut, value: isFocusedHorizontal == horizontalIndex)
                                                    .onChange(of: isFocusedHorizontal){ homeValue in
                                                        if(homeValue == horizontalIndex){
                                                            currentHomeIndex = homeValue
                                                            selectedImageUrl = homeViewModel.getVideoByIndex(parentIndex: index, index: horizontalIndex)
                                                            printLog("Horizontal Index -> \(currentHomeIndex ?? 0) >> Home Value -> \(homeValue ?? 0)")
                                                            printLog("Image Url - > \(selectedImageUrl)")
                                                        }
                                                    }
                                                }
                                            }.padding()
                                                .padding(.trailing,Constants.kWidth * 0.05)
                                        }
                                        .focused($isFocusedVertical, equals: index)
                                        .onChange(of: isFocusedVertical){verticalValue in
                                            if(verticalValue == index){
                                                currentHomeVerticalIndex = verticalValue
                                                printLog("Vertical Index -> \(currentHomeVerticalIndex ?? 0)")
                                            }
                                        }
                                        .navigationDestination(isPresented: $isNavigateMoreInfo, destination: {
                                            MovieInfoTvView(video_id:isNavigateMoreInfo ? homeViewModel.getVideoByIndexId(parentIndex: currentHomeIndex ?? 0, index: currentChildIndex ?? 0) : "",sub_video_id:isNavigateMoreInfo ? homeViewModel.getSubVideoByIndexId(parentIndex: currentHomeIndex ?? 0, index: currentChildIndex ?? 0):"",getImageUrl: getImageUrl, getProfileName: getProfileName)
                                        })
                                        .focused($nameInFocus)
                                    }
                                    //                                                        Text("Action Movies")
                                    //                                                            .foregroundColor(.white)
                                    //                                                            .font(.system(size: 35,weight: .bold))
                                    //                                                            .padding(.top,10)
                                    
                                }
                                .padding(.bottom,30)
                            }
                        }
                            .focusSection()
                    )
                    
                }
            }
            //            .overlay(alignment: .bottomTrailing){
            //                HStack{
            //                    Rectangle()
            //                        .fill(.blue)
            //                        .frame(width: 15, height: 60)
            //                    Text("Home")
            //                        .font(.system(size: 40,weight: .bold))
            //                }
            //                .padding(.trailing,Constants.kWidth * 0.06)
            //                .padding(.bottom,Constants.kWidth * 0.04)
            //            }
            .onAppear(){
                isPlayButtonFocused = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.75) {
                    printLog("Banner Image URL -> \(homeViewModel.getBannerImage(index: currentHomeIndex ?? 0))")
                    printLog("Current Home Index -> \(String(describing: currentHomeIndex))")
                }
                callBannerVideoInitAPI()
                printLog("Image Home -> \(getImageUrl) & Name -> \(getProfileName)")
               
            }
            .onExitCommand {
                self.homeViewModel.callFetchVideo(viewCallBack: {},viewErrorCallBack:{
                    errorResponse in
                })
                isOverlayView.toggle()
                printLog("Toggled >>> \(isOverlayView) >>> \(getImageUrl)")
            }
        }
        .fullScreenCover(isPresented: $isOverlayView, content: {
            OverlayView(profileImageUrl: getImageUrl,profileName: getProfileName, homeViewModel: homeViewModel)
        })
    }
    
    
    
    func handleMoveCommand(direction: MoveCommandDirection) {
            // Handle move command, and show the overlay when needed
            if (direction == .left ) {
                self.homeViewModel.callFetchVideo(viewCallBack: {},viewErrorCallBack:{
                    errorResponse in
                })
                isOverlayView.toggle()
                printLog("Toggled >>> \(isOverlayView)")
            }
        }
    
    func callBannerVideoInitAPI(){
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

#Preview {
    HomeTvView()
}


struct OverlayView: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @State var isNavigateToSearch: Bool = false
    @State var isNavigateToNotifications: Bool = false
    @State var isNavigateToProfileSelection: Bool = false
    @State var profileImageUrl: String = ""
    @State var profileName: String = ""
    @State var isNavigateToCategories: Bool = false
    @State var isNavigateToContent: Bool = false
    
    @StateObject var homeViewModel: HomeViewModel = HomeViewModel()
    @StateObject var signOutViewModel: SignOutViewModel = SignOutViewModel()
    @StateObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    
    var menuIcons = ["house","tv","contact.sensor","rectangle.3.offgrid","square.3.layers.3d.down.forward","rectangle.portrait.and.arrow.right"]
    
    
    var body: some View {
        NavigationStack{
        ZStack(alignment: .leading){
            LinearGradient(gradient: Gradient(colors: [.black, .black.opacity(0.9), .black.opacity(0.6)]), startPoint: .leading, endPoint: .top)
                .ignoresSafeArea()
            VStack(alignment: .leading){
                HStack{
                    Button(action:{
                        isNavigateToProfileSelection = true
                    }){
                        AsyncImage(url: URL(string: profileImageUrl)){ phase in
                            
                            if let image =
                                phase.image{
                                image
                                    .resizable()
                                    .frame(width: 50,height: 50)
                                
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
                    .padding(.trailing,20)
                    .buttonStyle(PlainButtonStyle())
                    .navigationDestination(isPresented: $isNavigateToProfileSelection, destination: {
                        ChooseProfileView()
                    })
                    VStack(alignment: .leading){
                        Text(profileName)
                            .foregroundColor(.white)
                            .font(.system(size: 24,weight: .semibold))
                        Text("Switch User")
                            .foregroundColor(.white)
                            .font(.system(size: 22))
                    }
                }
                .padding(.bottom,50)
                
                Button(action: {
                    isNavigateToSearch = true
                }){
                    HStack(spacing: 0){
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 50,height: 50)
                            .padding(.bottom,15)
                        
                        Text("Search")
                            .foregroundColor(.white)
                        //                            .font(.system(size: 20,weight: .medium))
                            .padding()
                            .padding(.leading,10)
                            .frame(width: Constants.kWidth,alignment: .leading)
                    }
                    .frame(width: 250,alignment: .leading)
                }
                .buttonStyle(PlainButtonStyle())
                .navigationDestination(isPresented: $isNavigateToSearch, destination: {
                    SearchTvView(imageUrlFromHome: profileImageUrl,userNameFromHome: profileName)
                })
                
                ForEach(homeViewModel.getVideoTypeResponseItem().indices, id: \.self) { index in
                    Button(action: {
                        printLog("Navigate to my list >> \(homeViewModel.getVideoTypeResponseItemTitle(index: index))")
                                                if(homeViewModel.getVideoTypeResponseItemTitle(index: index) == "My List"){
                                                    printLog("Navigate to my list >> \(homeViewModel.getVideoTypeResponseItemTitle(index: index))")
                                                    presentationMode.wrappedValue.dismiss()
                                                }else if(homeViewModel.getVideoTypeResponseItemTitle(index: index) == "Categories"){
                                                    printLog("Navigate to Categories >> \(homeViewModel.getVideoTypeResponseItemTitle(index: index))")
                                                    isNavigateToCategories = true
                                                }else if(homeViewModel.getVideoTypeResponseItemTitle(index: index) == "Logout"){
                                                    printLog("Navigate to Logout >> \(homeViewModel.getVideoTypeResponseItemTitle(index: index))")
                                                    signOutViewModel.callSignOut(viewCallBack: {
                                                        getUserDefaultModel.removeSessionInfo()
                                                        isNavigateToContent = true
                                                        printLog("Success Callback signout")
                                                    }, viewErrorCallBack: {
                                                        errorResponse in
                                                        printLog("Error Callback signout -> \(errorResponse)")
                                                    })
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
                        HStack(spacing: 0){
                                Image(systemName: menuIcons[index])
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 50,height: 50)
                                
                                Text("\(homeViewModel.getVideoTypeResponseItemTitle(index: index))")
                                    .foregroundColor(.white)
                                //                            .font(.system(size: 20,weight: .medium))
                                    .padding()
                                    .padding(.leading,10)
                                    .frame(width: Constants.kWidth,alignment: .leading)
                        }
                        .frame(width: 250,alignment: .leading)
                    }
                    .focusSection()
                    .buttonStyle(PlainButtonStyle())
                    .navigationDestination(isPresented: $isNavigateToCategories, destination: {
                        CategoriesTvView()
                    })
                    .navigationDestination(isPresented: $isNavigateToContent, destination: {
                        SignInTvView()
                    })
                }
//                  Spacer()
//                HStack(){
////                    Spacer()
//                    Button(action: {
//                        isNavigateToNotifications = true
//                    }){
//                        HStack{
//                            Image(systemName: "bell")
//                                .resizable()
//                                .foregroundStyle(.white)
//                                .frame(width: 30,height: 30)
//                            Text("Notifications")
//                                .foregroundStyle(.white)
//                                .font(.system(size: 24,weight: .semibold))
//                        }
//                    }
//                    .navigationDestination(isPresented: $isNavigateToNotifications, destination: {
//                        NotificationsTvView()
//                    })
//                    Button(action: {}){
//                        HStack{
//                            Image(systemName: "questionmark.circle")
//                                .resizable()
//                                .foregroundStyle(.white)
//                                .frame(width: 30,height: 30)
//                            Text("Help")
//                                .foregroundStyle(.white)
//                                .font(.system(size: 24,weight: .semibold))
//                        }
//                    }
//                    Button(action: {
//                        isNavigateToContent = true
//                    }){
//                        HStack{
//                            Image(systemName: "rectangle.portrait.and.arrow.right")
//                                .resizable()
//                                .foregroundStyle(.white)
//                                .frame(width: 30,height: 30)
//                            Text("Exit")
//                                .foregroundStyle(.white)
//                                .font(.system(size: 24,weight: .semibold))
//                        }
//                    }
//                    .navigationDestination(isPresented: $isNavigateToContent, destination: {
//                        ContentTvView()
//                    })
//                }
//                .padding(.leading,Constants.kWidth * 0.45)
                .focusSection()
                
            }
            .padding(.leading,20)
        }
    }
    }
}
 

struct CategoryTitleList: View {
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
            .font(.system(size: 35,weight: .bold))
            .padding(.top,10.0)
            .padding(.bottom,10.0)
            .padding(.leading,10.0)
    }
}

struct HomeShimmerEffect : View {
    
    @State var show = false
    var center = (UIScreen.main.bounds.width / 2) + 110
    
    var body : some View{
        
        ZStack{
            
            //            Color.white.opacity(0.5)
            //                .frame(width: Constants.kWidth * 0.20,height: Constants.kHeight * 0.10)
            //                .cornerRadius(10)
            
            Rectangle()
                .fill(
                    
                    LinearGradient(gradient: .init(colors: [.clear,Color.gray.opacity(0.48),.clear]), startPoint: .top, endPoint: .bottom)
                )
                .rotationEffect(.init(degrees: 90))
                .offset(x: self.show ? center : -center)
                .frame(width: UIScreen.main.bounds.width * 0.90,height: UIScreen.main.bounds.height)
        }
        .padding(.vertical,20)
        //        .padding(.horizontal)
        //        .padding(.top)
        .onAppear {
            
            withAnimation(Animation.linear.speed(0.10).delay(0).repeatForever(autoreverses: false)){
                
                self.show.toggle()
            }
        }
    }
}
