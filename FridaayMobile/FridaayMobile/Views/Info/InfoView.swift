//
//  MovieDetailUIView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 01/09/23.
//

import SwiftUI
import FridaayOttCore
import AVKit

struct MovieDetailTabs<Label: View>: View {
    @Binding var tabs: [String] // The tab titles
    @Binding var selection: Int // Currently selected tab
    let underlineColor: Color // Color of the underline of the selected tab
    // Tab label rendering closure - provides the current title and if it's the currently selected tab
    let label: (String, Bool) -> Label
    
    var body: some View {
        // Pack the tabs horizontally and allow them to be scrolled
        //        ScrollView(.horizontal, showsIndicators: false) {
        HStack(alignment: .center, spacing: 30) {
            ForEach(tabs, id: \.self) {
                self.tab(title: $0)
            }
        }.padding(.horizontal, 3) // Tuck the out-most elements in a bit
        //        }
    }
    
    public func tab(title: String) -> some View {
        let index = self.tabs.firstIndex(of: title)!
        let isSelected = index == selection
        return Button(action: {
            // Allows for animated transitions of the underline,
            // as well as other views on the same screen
            withAnimation {
                self.selection = index
            }
        }) {
            label(title, isSelected)
                .overlay(RoundedRectangle(cornerRadius: 20) // The line under the tab
                    .frame(height: 4)
                         // The underline is visible only for the currently selected tab
                    .foregroundColor(isSelected ? underlineColor : .clear)
                    .padding(.top, 2)
                         // Animates the tab selection
                    .transition(.move(edge: .bottom)) ,alignment: .bottomLeading)
        }
    }
}



struct MovieDetailUIView: View {
    @State private var selectedTab = 0
    @Environment(\.presentationMode) var presentationMode
    let items = 1...4
    
    let rows = [
        GridItem(.fixed(150)),
        GridItem(.fixed(100))
    ]
    private let url = URL(string: "https://www.appcoda.com")!
    @StateObject var movieInfoViewModel: MovieInfoViewModel = MovieInfoViewModel()
    @StateObject var videoPlayerViewModel: VideoPlayerViewModel = VideoPlayerViewModel()
    @Inject
    var userDefaults: UserDefaultSource?
    @StateObject var storeVideoWatchTimeViewModel: StoreVideoWatchViewModel = StoreVideoWatchViewModel()
    
    var defaultMessage :String {"Hi \(userName) is watching \"\(movieInfoViewModel.getInfoMovieTitle())\" on Fridaay.\n \nDownload Fridaay App - https://apps.apple.com/in/app/fridaay/id6483252754 or open https://www.fridaay.com/ in browser"}
    
    @State var video_id:String = ""
    @State var sub_video_id:String = ""
    @State var isNavigateToInfoView = false
    @State var currentInfoIndex: Int?
    @State var isShowSeasonList = false
    @State var isNavigateToVideoPlayer = false
    @State var testVideo = false
    @State var seasonCount = 0
    @State var isNavigateToHome = false
    @State var isUnmuteAudio = true
    @State private var scrollViewID = 0
    @State var profileImage:String = ""
    @State var testSeasonCount = false
    //    @State var player : AVPlayer
    @State var playerTest = AVPlayer()
    @State var isSubscribeMovie = false
    
    @State var isRentMovie = false
    @State var isNavigateToNewScreen = false
    @State private var isLoadingRk = false
    @State var selectedEpisodeIndex: Int
    @State var currentSessonIndex: Int = 0
    @State private var isPlayerPlaying = true
    @StateObject private var playerManager = PlayerManager()
    @State private var isMuted = true
    @State var presentAlert = false
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @State private var showShareSheet = false

    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
//    @State var profileName:String = ""

    @State var movieName:String = ""
    @State var userName:String = ""    
    @State var isNavigateToVideoPlayerFromPlay = false
    
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            GeometryReader { geometry in
            ZStack(alignment: .top){
                Color.black
                    .ignoresSafeArea()
                ScrollViewReader{ scrollView in
                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .leading){
                            Group{
                                if(testVideo == true ){
                                    PlayerView(isMuted: $isUnmuteAudio,player: playerManager.activePlayer ?? playerTest,videoURL: URL(string: movieInfoViewModel.getMovieInfoTrailer()) ?? URL(string: "https://demo.unified-streamin/Users/inovatrik/Desktop/Dhanush/Ios-Projects/Issue_fixing/firdaay_ios_apps/FridaayMobile/FridaayMobile/Views/PlayerView/VideoPlayerView.swiftg.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8")!, playerManager: playerManager)
                                        .frame(width: Constants.kWidth,height: Constants.kHeight * 0.30)
                                        .scaledToFill()
                                    //                                    .onAppear(){
                                    //                                        playerTest.replaceCurrentItem(with: AVPlayerItem(url: URL(string: movieInfoViewModel.getMovieInfoTrailer())!))
                                    ////                                        playerManager.play(player: playerTest)
                                    //                                        // Observe the AVPlayerItem's status
                                    //                                        NotificationCenter.default.addObserver(forName: .AVPlayerItemNewAccessLogEntry, object: nil, queue: nil) { _ in
                                    //                                            if let item = playerManager.activePlayer?.currentItem, item.status == .readyToPlay {
                                    //                                                // Unmute the player when the video is ready to play
                                    //                                                playerManager.activePlayer?.isMuted = false
                                    //                                            }
                                    //                                        }
                                    //
                                    //                                        // Observe the AVPlayer's timeControlStatus
                                    //                                        playerManager.activePlayer?.addPeriodicTimeObserver(forInterval: CMTime(seconds: 1, preferredTimescale: 1), queue: DispatchQueue.main) { _ in
                                    //                                            if playerManager.activePlayer?.timeControlStatus == .playing {
                                    //                                                // Handle video playing
                                    //                                            }
                                    //                                        }
                                    ////                                        playerTest.isMuted = isMuted
                                    //                                    }
                                        .onDisappear {
                                            printLog("enter if part onDisappear >>>> ")
                                            playerManager.stop()
                                            playerTest.pause()
                                            playerTest.seek(to: CMTime.zero)
                                            //                                        isPlayerPlaying = false
                                            NotificationCenter.default.post(name: Notification.Name("ViewDidDisappearNotification"), object: nil)
                                            printLog("<< AV PLayer ViewDidDisappearNotification On Disappear >>")
                                        }
                                        .onReceive(playerTest.publisher(for: \.timeControlStatus)) { status in
                                            printLog("Entered On Receive >>>>")
                                            if status == .playing {
                                                // Unmute when playing
                                                isMuted = true
                                                playerTest.isMuted = isMuted
                                                printLog("Entered If part On receive >>>>")
                                            }
                                        }
                                    //                        VideoPlayerView(isShowPortraitMode: true,videoUrl: movieInfoViewModel.getMovieInfoTrailer())
                                    //                                    .onAppear(){
                                    //                                        print("Mute State -> \(isUnmuteAudio)")
                                    //                                        player = AVPlayer()
                                    //                                        isUnmuteAudio = player.isMuted
                                    //                                    }
                                        .overlay(alignment: .top){
                                            VStack{
                                                HStack{
                                                    Button(action: {
                                                        if(appDelegate.appNotificationManager().notificationCode == 101){
                                                            isNavigateToHome = true
                                                        }else{
                                                            presentationMode.wrappedValue.dismiss()
                                                        }
                                                        printLog("Naviagte to screen Value -> \(appDelegate.appNotificationManager().navigateToScreen ?? "No screen")")
                                                    }){
                                                        Image(systemName: "chevron.backward")
                                                            .resizable()
                                                            .scaledToFit()
                                                            .foregroundColor(.white)
                                                            .frame(width: 15,height: 15)
                                                            .padding(.all,10)
                                                            .background(.black.opacity(0.6))
                                                            .clipShape(Circle())
                                                            .padding(.leading,10)
                                                    }
                                                    Spacer()
                                                    Button(action: {
                                                        // Toggle player state
                                                        isPlayerPlaying.toggle()
                                                        if isPlayerPlaying {
                                                            playerTest.pause()
                                                        } else {
                                                            playerTest.play()
                                                        }
                                                        isNavigateToHome = true
                                                        //                                                    presentationMode.wrappedValue.dismiss()
                                                        print("Cancel Button clicked >> \(isPlayerPlaying)")
                                                    }){
                                                        Image(systemName: "multiply")
                                                            .resizable()
                                                            .scaledToFit()
                                                            .foregroundColor(.white)
                                                            .frame(width: 15,height: 15)
                                                            .padding(.all,10)
                                                            .background(.black.opacity(0.6))
                                                            .clipShape(Circle())
                                                            .padding(.trailing,10)
                                                    }
                                                }
                                                Spacer()
                                                HStack{
                                                    Spacer()
                                                    Button(action: {
                                                        isUnmuteAudio.toggle()
                                                        if isUnmuteAudio {
                                                            playerTest.isMuted = true
                                                        } else {
                                                            playerTest.isMuted = false
                                                        }
                                                        print("On Tap Mute State -> \(isUnmuteAudio)")
                                                    }){
                                                        Image(systemName: isUnmuteAudio ? "speaker.slash.fill" : "speaker.wave.2.fill")
                                                            .resizable()
                                                            .scaledToFit()
                                                            .foregroundColor(.white)
                                                            .frame(width: 20,height: 20)
                                                            .padding(.all,10)
                                                            .background(.black.opacity(0.6))
                                                            .clipShape(Circle())
                                                            .padding(.trailing,10)
                                                    }
                                                }
                                                .padding(.bottom,30)
                                            }
                                        }
                                    
                                }
                                else{
                                    ProgressView()
                                        .scaleEffect(1)
                                        .tint(.white)
                                        .frame(width: Constants.kWidth,height: Constants.kHeight * 0.30)
                                }
                                //                            else{
                                //
                                //                                PlayerView(isMuted: $isUnmuteAudio,player: $playerTest,videoURL: URL(string: movieInfoViewModel.getMovieInfoTrailer()) ?? URL(string: "https://fridaay.s3.ap-south-1.amazonaws.com/trailer/MAYAKUMARI_TRAILER.mp4")!)
                                //                                    .onDisappear(){
                                //                                        playerTest.pause()
                                //                                        printLog("Entered else part >>>>")
                                //                                    }
                                //                                //                        VideoPlayerView(isShowPortraitMode: true,videoUrl: "https://bangla1stapp.s3.ap-south-1.amazonaws.com/1.jpg")
                                //                                //                                    .onAppear(){
                                //                                ////                                        print("Mute State -> \(isUnmuteAudio)")
                                //                                ////                                        player = AVPlayer()
                                //                                ////                                        isUnmuteAudio = player.isMuted
                                //                                //                                        player.play()
                                //                                //                                        player.isMuted = isUnmuteAudio
                                //                                //                                        player.accessibilityElementsHidden = true
                                //                                //
                                //                                //                                    }
                                //                                    .frame(width: Constants.kWidth,height: Constants.kHeight * 0.30)
                                //                                    .overlay(alignment: .top){
                                //                                        VStack{
                                //                                            HStack{
                                //                                                Button(action: {
                                //                                                    presentationMode.wrappedValue.dismiss()
                                //                                                }){
                                //                                                    Image(systemName: "chevron.backward")
                                //                                                        .resizable()
                                //                                                        .scaledToFit()
                                //                                                        .foregroundColor(.white)
                                //                                                        .frame(width: 15,height: 15)
                                //                                                        .padding(.all,10)
                                //                                                        .background(.black.opacity(0.6))
                                //                                                        .clipShape(Circle())
                                //                                                        .padding(.leading,10)
                                //                                                }
                                //                                                Spacer()
                                //                                                Button(action: {
                                ////                                                    isNavigateToHome = true
                                //                                                    playerTest.pause()
                                //                                                    print("Cancel Button clicked >>")
                                //                                                }){
                                //                                                    Image(systemName: "multiply")
                                //                                                        .resizable()
                                //                                                        .scaledToFit()
                                //                                                        .foregroundColor(.white)
                                //                                                        .frame(width: 15,height: 15)
                                //                                                        .padding(.all,10)
                                //                                                        .background(.black.opacity(0.6))
                                //                                                        .clipShape(Circle())
                                //                                                        .padding(.trailing,10)
                                //                                                }
                                //                                            }
                                //                                            Spacer()
                                //                                            HStack{
                                //                                                Spacer()
                                //                                                Button(action: {
                                //                                                    isUnmuteAudio.toggle()
                                //                                                    if isUnmuteAudio {
                                //                                                        playerTest.isMuted = true
                                //                                                    } else {
                                //                                                        playerTest.isMuted = false
                                //                                                    }
                                //                                                    print("On Tap Mute State -> \(isUnmuteAudio)")
                                //                                                }){
                                //                                                    Image(systemName: isUnmuteAudio ? "speaker" : "speaker.slash")
                                //                                                        .resizable()
                                //                                                        .scaledToFit()
                                //                                                        .foregroundColor(.white)
                                //                                                        .frame(width: 15,height: 15)
                                //                                                        .padding(.all,10)
                                //                                                        .background(.black.opacity(0.6))
                                //                                                        .clipShape(Circle())
                                //                                                        .padding(.trailing,10)
                                //                                                }
                                //                                            }
                                //                                            .padding(.bottom,30)
                                //                                        }
                                //                                    }
                                //                            }
                                NavigationLink("",destination: LandingUIView(profileImage,userName),isActive: $isNavigateToHome)
                                HStack{
                                    Text(movieInfoViewModel.getMainMovieTitle())
                                        .foregroundColor(.white)
                                        .font(.system(size: 30,weight: .bold))
                                        .padding(.leading,5)
                                        .padding(.top,20)
                                    Spacer()
                                }
                                HStack {
                                    Text(movieInfoViewModel.getMainMovieMaturityRating())
                                        .foregroundColor(.white)
                                        .font(.system(size: 14,weight: .bold))
                                        .padding(.horizontal,5)
                                        .padding(.vertical,5)
                                        .background(Color(ColorPalette.textfield_gradient_end))
                                        .clipShape(RoundedRectangle(cornerRadius: 4))
                                        .padding(.leading,10)
                                                            Text(movieInfoViewModel.getmovieInfoReleaseYear())
                                                            Text(Date.now, format: .dateTime.year())
                                                                    Text("2022")
                                                                        .foregroundColor(.white)
                                                                        .font(.system(size: 10,weight: .bold))
                                    Text(movieInfoViewModel.getMovieReleasedYear())
                                        .foregroundColor(.white)
                                        .font(.system(size: 14,weight: .bold))
                                    //                            .padding(.leading,2)
                                    //                                Text("2h 43m")
                                    //                                    .foregroundColor(.white)
                                    //                                    .font(.system(size: 10,weight: .bold))
                                    //                                //                            .padding(.leading,2)
                                    //                                Text(movieInfoViewModel.getMovieDuration(index: currentSessonIndex))
                                    //                                    .foregroundColor(.white)
                                    //                                    .font(.system(size: 10,weight: .bold))
                                    
                                    Text("HD")
                                        .foregroundColor(.white)
                                        .font(.system(size: 14,weight: .bold))
                                        .padding(.horizontal,3.5)
                                        .padding(.vertical,5)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 5)
                                                .stroke(Color.white, lineWidth: 1)
                                        )
                                    //                                Text("5.1")
                                    //                                    .foregroundColor(.white)
                                    //                                    .font(.system(size: 10,weight: .bold))
                                    //                                    .padding(.horizontal,3.5)
                                    //                                    .padding(.vertical,5)
                                    //                                    .overlay(
                                    //                                        RoundedRectangle(cornerRadius: 5)
                                    //                                            .stroke(Color.white, lineWidth: 1)
                                    //                                    )
                                    //                                    .padding(.leading,5)
                                    
                                    Text(movieInfoViewModel.getMainMovieGenre())
                                        .foregroundColor(.white)
                                        .font(.system(size: 14,weight: .bold))
                                        .padding(.leading,4)
                                    Spacer()
                                    if(movieInfoViewModel.getVideoContentType() == "PREMIUM" && movieInfoViewModel.getVideoPlayStatus() == false){
                                        HStack{
                                            Image(systemName: "indianrupeesign")
                                                .resizable()
                                                .foregroundColor(.white)
                                                .frame(width: 8,height: 8)
                                                .scaledToFit()
                                            //                                            .padding(.trailing,2)
                                            Text(movieInfoViewModel.getVideoRentPrice())
                                                .foregroundColor(.white)
                                                .font(.system(size: 10,weight: .bold))
                                            
                                        }
                                        .padding(.horizontal,5)
                                        .padding(.vertical,5)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 5)
                                                .stroke(Color.white, lineWidth: 1)
                                        )
                                        .padding(.trailing,5)
                                    }
                                }
                                .padding(.bottom,10)
                                if(movieInfoViewModel.getVideoPlayStatus() == true){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_play"),
                                        buttonColor: Color(ColorPalette.ottOceanBlue),
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        textSize: 20,
                                        onTapAction: {
                                            isNavigateToVideoPlayerFromPlay = true
                                            movieInfoViewModel.callSaveVideoWatchDetails(viewCallBack: {}, viewErrorCallBack: {_ in
                                                
                                            })
                                            printLog("Video ID CHECK -> \(movieInfoViewModel.getMainMovieVideoId()) >>> Sub video id -> \(movieInfoViewModel.getMainMovieSubVideoId()) >>>> -> \(movieInfoViewModel.getVideoByIdWatchTime())")
                                            //                                        storeVideoWatchTimeViewModel.callStoreVideoWatchTime(video_id: video_id,sub_video_id: sub_video_id,viewCallBack: {}, viewErrorCallBack: {_ in })
                                            printLog("Play button tapped..!")
                                            //                                        print("StartSkipTime -> \(movieInfoViewModel.getVideoByIdStartSkipTime(index: 0)) >> EndSkipTime \(movieInfoViewModel.getVideoByIdEndSkipTime(index: 0)) >> URL -> \(movieInfoViewModel.getVideoByIdMovieUrl(index: 0))")
                                        }
                                    )
                                }else if(movieInfoViewModel.getVideoContentType() == "PPV"){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_subscribe_to_watch"),
                                        buttonColor: Color(ColorPalette.ottOceanBlue),
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        onTapAction: {
                                            //isSubscribeMovie = true
                                            //                                        withAnimation{
                                            //                                            presentAlert.toggle()
                                            //                                        }
                                            //                                        Task{
                                            //                                            await AppPaymentUtils().getProducts(callBack: {trans in
                                            //
                                            //                                            })
                                            //                                        }
                                            presentAlert.toggle()
                                            playerManager.stop()
                                            printLog("Subscribe button tapped..!")
                                        }
                                    )
                                    .fullScreenCover(isPresented: $isSubscribeMovie){
                                        if(!isLoadingRk) {
                                            VStack(alignment: .leading){
                                                Button(action: {
                                                    isSubscribeMovie = false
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
                                                
                                                WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/account/changeplan?auth=\(userDefaults?.accessToken ?? "")")!, showWebView: $isSubscribeMovie,isLoadingPayment: $isLoadingRk,isWebCompleted: {status in
                                                    print("\(status)   get the subscription trigger value event \(isLoadingRk)")
                                                    isLoadingRk = true
                                                    isSubscribeMovie = false
                                                    
                                                })
                                            }
                                        }
                                    }
                                }else if(movieInfoViewModel.getVideoContentType() == "PREMIUM"){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_rent_to_watch"),
                                        buttonColor: Color(ColorPalette.ottOceanBlue),
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        onTapAction: {
                                            isRentMovie = true
                                            playerManager.stop()
                                            printLog("Rent button tapped..!")
                                            print("Video Rent ID -> \(movieInfoViewModel.getVideoRentId()) >>> http://15.207.154.201/option1/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")
                                        }
                                    )
                                    .fullScreenCover(isPresented: $isRentMovie){
                                        VStack(alignment: .leading){
                                            Button(action: {
                                                isRentMovie = false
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
                                            //                                        WebViewLoadOTT(url: URL(string: "http://15.207.154.201/option1/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovie,isLoadingkumar:$isLoadingRk)
                                            
                                            WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovie,isLoadingPayment: $isLoadingRk,isWebCompleted: {status in
                                                print("\(status)   get the trigger value event \(isLoadingRk)")
                                                isLoadingRk = true
                                                isRentMovie = false
                                                
                                            })
                                        }
                                    }
                                }
                                
                                if(movieInfoViewModel.getVideoPlayStatus() == true){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_continue_watching"),
                                        buttonColor: Color.black,
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        textSize: 20,
                                        onTapAction: {
                                            isNavigateToVideoPlayer = true
                                            movieInfoViewModel.callSaveVideoWatchDetails(viewCallBack: {}, viewErrorCallBack: {_ in
                                                
                                            })
                                            printLog("Video ID CHECK -> \(movieInfoViewModel.getMainMovieVideoId()) >>> Sub video id -> \(movieInfoViewModel.getMainMovieSubVideoId()) >>>> -> \(movieInfoViewModel.getVideoByIdWatchTime())")
                                            //                                        storeVideoWatchTimeViewModel.callStoreVideoWatchTime(video_id: video_id,sub_video_id: sub_video_id,viewCallBack: {}, viewErrorCallBack: {_ in })
                                            printLog("Play button tapped..!")
                                            //                                        print("StartSkipTime -> \(movieInfoViewModel.getVideoByIdStartSkipTime(index: 0)) >> EndSkipTime \(movieInfoViewModel.getVideoByIdEndSkipTime(index: 0)) >> URL -> \(movieInfoViewModel.getVideoByIdMovieUrl(index: 0))")
                                        }
                                    )
                                    .padding(.top,10)
                                }else if(movieInfoViewModel.getVideoContentType() == "PPV"){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_continue_watching"),
                                        buttonColor: Color.black,
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        onTapAction: {
                                            //isSubscribeMovie = true
                                            //                                        withAnimation{
                                            //                                            presentAlert.toggle()
                                            //                                        }
                                            //                                        Task{
                                            //                                            await AppPaymentUtils().getProducts(callBack: {trans in
                                            //
                                            //                                            })
                                            //                                        }
                                            presentAlert.toggle()
                                            playerManager.stop()
                                            printLog("Subscribe button tapped..!")
                                        }
                                    )
                                    .padding(.top,10)
                                    .fullScreenCover(isPresented: $isSubscribeMovie){
                                        if(!isLoadingRk) {
                                            VStack(alignment: .leading){
                                                Button(action: {
                                                    isSubscribeMovie = false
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
                                                
                                                WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/account/changeplan?auth=\(userDefaults?.accessToken ?? "")")!, showWebView: $isSubscribeMovie,isLoadingPayment: $isLoadingRk,isWebCompleted: {status in
                                                    print("\(status)   get the subscription trigger value event \(isLoadingRk)")
                                                    isLoadingRk = true
                                                    isSubscribeMovie = false
                                                    
                                                })
                                            }
                                        }
                                    }
                                }else if(movieInfoViewModel.getVideoContentType() == "PREMIUM"){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_continue_watching"),
                                        buttonColor: Color.black,
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        onTapAction: {
                                            isRentMovie = true
                                            playerManager.stop()
                                            printLog("Rent button tapped..!")
                                            print("Video Rent ID -> \(movieInfoViewModel.getVideoRentId()) >>> http://15.207.154.201/option1/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")
                                        }
                                    )
                                    .padding(.top,10)
                                    .fullScreenCover(isPresented: $isRentMovie){
                                        VStack(alignment: .leading){
                                            Button(action: {
                                                isRentMovie = false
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
                                            //                                        WebViewLoadOTT(url: URL(string: "http://15.207.154.201/option1/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovie,isLoadingkumar:$isLoadingRk)
                                            
                                            WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovie,isLoadingPayment: $isLoadingRk,isWebCompleted: {status in
                                                print("\(status)   get the trigger value event \(isLoadingRk)")
                                                isLoadingRk = true
                                                isRentMovie = false
                                                
                                            })
                                        }
                                    }
                                }
                                
                                NavigationLink("",destination: VideoPlayerView(isShowPortraitMode: false,videoUrl: (movieInfoViewModel.getSeasonsArray() != 0) && (selectedTab == 0) ? movieInfoViewModel.getSeasonEpisodeUrl(seassion: currentSessonIndex, episodeIndex:selectedEpisodeIndex) : movieInfoViewModel.getVideoByIdMovieUrl(index: 0),skipStartTimeFromVideo: movieInfoViewModel.getVideoByIdStartSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),skipEndTimeFromVideo: movieInfoViewModel.getVideoByIdEndSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),nextEpisodeTimeFromVideo: movieInfoViewModel.getNextEpisodeStartTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex), nextEpisodeEndTimeFromVideo: movieInfoViewModel.getNextEpisodeEndTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex ),showEpisodeButton: true,currentEpisodeIndex: selectedEpisodeIndex,currentSeasonIndex: currentSessonIndex,getProfileImageFromHome: profileImage,getCurrentTimeFromVideo: 0,getVideoId: video_id,getSubVideoId: sub_video_id,getVideoWatchTime: 0,isNavigateFromHomeView: false, multiLanguage: movieInfoViewModel.getMultiLanguage()),isActive: $isNavigateToVideoPlayerFromPlay)
                                
                                NavigationLink("",destination: VideoPlayerView(isShowPortraitMode: false,videoUrl: (movieInfoViewModel.getSeasonsArray() != 0) && (selectedTab == 0) ? movieInfoViewModel.getSeasonEpisodeUrl(seassion: currentSessonIndex, episodeIndex:selectedEpisodeIndex) : movieInfoViewModel.getVideoByIdMovieUrl(index: 0),skipStartTimeFromVideo: movieInfoViewModel.getVideoByIdStartSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),skipEndTimeFromVideo: movieInfoViewModel.getVideoByIdEndSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),nextEpisodeTimeFromVideo: movieInfoViewModel.getNextEpisodeStartTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex), nextEpisodeEndTimeFromVideo: movieInfoViewModel.getNextEpisodeEndTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex ),showEpisodeButton: true,currentEpisodeIndex: selectedEpisodeIndex,currentSeasonIndex: currentSessonIndex,getProfileImageFromHome: profileImage,getCurrentTimeFromVideo: 0,getVideoId: video_id,getSubVideoId: sub_video_id,getVideoWatchTime: movieInfoViewModel.getVideoByIdWatchTime(),isNavigateFromHomeView: false, multiLanguage: movieInfoViewModel.getMultiLanguage()),isActive: $isNavigateToVideoPlayer)
                                
                                NavigationLink("",destination: SubscriptionView(getProfPic: profileImage,selectedCurrency: .usd
                                                                               ),isActive: $presentAlert)
                                NavigationLink("",destination: PaymentSuccessView(isWebviewStatus: true,getSelectedIconFromSuccess: profileImage),isActive: $isLoadingRk)
                                //                    .frame(maxWidth: Constants.kWidth,maxHeight: Constants.kHeight * 0.05)
                                //                    Button {} label: {
                                //                        Text(LocalizedStringKey("action_play"))
                                //                            .foregroundColor(.white)
                                //                            .frame(maxWidth: Constants.kWidth,maxHeight: Constants.kHeight * 0.05)
                                //                            .font(.system(size: 18,weight: .bold))
                                //                    }
                                //                    .buttonStyle(.borderedProminent)
                                //                    .padding(.top,10)
                                //                    .padding(.bottom,10)
                                //                    .padding(.leading,10)
                                //                    .padding(.trailing,10)
                                //                    .background(.blue)
                                VStack(alignment: .leading){
                                    Text(movieInfoViewModel.getMainMovieDescription())
                                        .foregroundColor(.white)
                                        .font(.system(size: 20,weight: .bold))
                                        .padding(.top,5 )
                                        .multilineTextAlignment(.leading)
                                        .padding(.leading,5)
                                        .lineLimit(3)
                                    HStack {
                                        Text(LocalizedStringKey("action_cast"))
                                            .foregroundColor(.white)
                                            .font(.system(size: 18,weight: .semibold))
                                            .padding(.leading,5)
                                        Text(movieInfoViewModel.getMainMovieCast())
                                            .foregroundColor(.white)
                                            .font(.system(size: 18,weight: .bold))
                                            .multilineTextAlignment(.leading)
                                            .lineLimit(3)
                                    }
                                    .padding(.top,3)
                                    HStack {
                                        Text(LocalizedStringKey("action_director"))
                                            .foregroundColor(.white)
                                            .font(.system(size: 18,weight: .semibold))
                                            .padding(.leading,5)
                                        Text(movieInfoViewModel.getMainMovieDirector())
                                            .foregroundColor(.white)
                                            .font(.system(size: 18,weight: .bold))
                                    }
                                    .padding(.top,1)
                                    Text(movieInfoViewModel.getMainMovieAudioLanguage())
                                        .foregroundColor(.white)
                                        .font(.system(size: 18,weight: .bold))
                                        .padding(.leading,5)
                                        .padding(.top,1)
                                }
                            }.frame(width: Constants.kWidth)
                            HStack {
                                Button(action: {
                                    callAddRemoveWishListFromMovieInfo()
                                    printLog("Add wishlist icon tapped")
                                }){
                                    Image(systemName: movieInfoViewModel.isAddRemoveWishFromMovieInfo == false ? "plus" : "minus.circle")
                                        .resizable()
                                        .frame(width: 20,height: 20)
                                        .foregroundColor(movieInfoViewModel.isAddRemoveWishFromMovieInfo == false ? .white : .blue)
                                        .padding()
                                        .padding(.leading,Constants.kWidth * 0.06)
                                }
                                Spacer().frame(width: Constants.kWidth * 0.15)
                                Button(action: {
                                    movieInfoViewModel.action_type = "unlike"
                                    if(movieInfoViewModel.getMainMovieUnLiked() == false){
                                        movieInfoViewModel.callLikeUnlikeLove(viewCallBack: {
                                            movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {
                                                errorResponse in
                                            })
                                        }, viewErrorCallBack: {errorResponse in})
                                    }
                                    printLog("UnLike icon tapped")
                                }){
                                    Image(systemName: movieInfoViewModel.getMainMovieUnLiked() == true ? "hand.thumbsdown.fill": "hand.thumbsdown")
                                        .resizable()
                                        .frame(width: 20,height: 20)
                                        .foregroundColor(movieInfoViewModel.getMainMovieUnLiked() == true ?.blue
                                                         :.white)
                                        .padding()
                                        .padding(.trailing,10)
                                }
                                Spacer().frame(width: Constants.kWidth * 0.15)
                                Button(action:{
                                    movieInfoViewModel.action_type = "like"
                                    if(movieInfoViewModel.getMainMovieLiked() == false){
                                        movieInfoViewModel.callLikeUnlikeLove(viewCallBack: {
                                            movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {
                                                errorResponse in
                                            })
                                        }, viewErrorCallBack: {errorResponse in})
                                    }
                                    printLog("Like icon tapped")
                                }){
                                    Image(systemName: movieInfoViewModel.getMainMovieLiked() == true ? "hand.thumbsup.fill": "hand.thumbsup")
                                        .resizable()
                                        .frame(width: 20,height: 20)
                                        .foregroundColor(movieInfoViewModel.getMainMovieLiked() == true ?.blue
                                                         :.white)
                                        .padding()
                                        .padding(.trailing,10)
                                }
                                Spacer().frame(width: Constants.kWidth * 0.15)
                                Button(action: {
                                    movieInfoViewModel.action_type = "love"
                                    if(movieInfoViewModel.getMainMovieWishLove() == false){
                                        movieInfoViewModel.callLikeUnlikeLove(viewCallBack: {
                                            movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {
                                                errorResponse in
                                            })
                                        }, viewErrorCallBack: {errorResponse in})
                                    }
                                    printLog("Heart icon tapped")
                                }){
                                    Image(systemName: movieInfoViewModel.getMainMovieWishLove() == true ?"suit.heart.fill" : "suit.heart")
                                        .resizable()
                                        .frame(width: 20,height: 20)
                                        .foregroundColor(movieInfoViewModel.getMainMovieWishLove() == true ?.blue
                                                         :.white)
                                        .padding()
                                        .padding(.trailing,10)
                                }
                                Spacer().frame(width: Constants.kWidth * 0.15)
                                Button(action: {
//                                    shareLink(message: defaultMessage)
                                    showShareSheet = true
                                    printLog("Share icon tapped")
                                }){
                                    Image(systemName: "square.and.arrow.up")
                                        .resizable()
                                        .frame(width: 20,height: 20)
                                        .foregroundColor(.white)
                                        .padding()
                                        .padding(.trailing,10)
                                }
                                .sheet(isPresented: $showShareSheet){
                                    ActivityView(activityItems: [defaultMessage])
                                }
                                Spacer().frame(width: Constants.kWidth * 0.15)
                                //                        Link(destination: url, label: {
                                //                            Image(systemName: "square.and.arrow.up")
                                //                                                            .resizable()
                                //                                                            .frame(width: 20,height: 20)
                                //                                                            .foregroundColor(.white)
                                //                                                            .padding()
                                //                                                            .padding(.trailing,10)
                                //                        })
                            }
                            //                    MovieDatailTabs(tabs: movieInfoViewModel.getSeasonValue(index: currentInfoIndex ?? 0) > 0 ?     .constant(["Episodes","Trailers & More","More Like This"]) : .constant(["More Like This"]),
                            //                                    selection: $selectedTab,
                            //                                    underlineColor: .blue) { title, isSelected in
                            //                        Text(title)
                            //                            .font(.system(size: 14))
                            //                            .fontWeight(.semibold)
                            //                            .foregroundColor(isSelected ? .white : .gray)
                            //                            .padding(.bottom,10)
                            //                    }
                            //                                    .padding(.leading,10)
                            MovieDetailTabs(tabs: (movieInfoViewModel.getSeasonsArray() != 0) ? .constant(["Episodes","More Like This"]) : .constant(["More Like This"]) ,
                                            selection: $selectedTab,
                                            underlineColor: .blue) { title, isSelected in
                                Text(title)
                                    .font(.system(size: 18))
                                    .fontWeight(.semibold)
                                    .foregroundColor(isSelected ? .white : .gray)
                                    .padding(.bottom,10)
                                    .padding(.top,20)
                            }
                                            .padding(.leading,Constants.kWidth * 0.27)
                            
                            if((movieInfoViewModel.getSeasonsArray() != 0) && (selectedTab == 0)){
                                Button(action: {
                                    self.isShowSeasonList.toggle()
                                    movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {
                                        errorResponse in
                                        printLog("Get Similar video \(errorResponse)")
                                    })
                                    seasonCount = movieInfoViewModel.getSeasonCount()
                                    
                                    print("Season count >>> \(movieInfoViewModel.getSeasonCount())")
                                }){
                                    HStack() {
                                        Text(movieInfoViewModel.getSeasonNames(index: currentInfoIndex ?? 0))
                                            .foregroundColor(.white)
                                            .font(.system(size: 20,weight: .bold))
                                            .padding(.trailing,5)
                                        Image(systemName: "chevron.down")
                                            .resizable()
                                            .foregroundColor(.white)
                                        
                                            .frame(width: 12,height: 8)
                                        //                        .padding(.top,10)
                                    }
                                }
                                .multilineTextAlignment(.leading)
                                .padding(.horizontal,12)
                                .padding(.vertical,10)
                                .background(Color(ColorPalette.ott_palette_grey_600))
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                .padding(.top,10)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.leading,10)
                                .fullScreenCover(isPresented: $isShowSeasonList){
                                    NavigationView{
                                        
                                        InfoSeasonList(videoIdToSeason: video_id,subVideoIdToSeason: sub_video_id,seasonCount:seasonCount,seasonCountInfoList: testSeasonCount
                                        )
                                        .frame(width: Constants.kWidth)
                                        .background(BackgroundBlurView())
                                        .ignoresSafeArea()
                                    }
                                    .background(BackgroundBlurView())
                                    //
                                    
                                }
                            }
                            else{}
                            
                            
                            if((movieInfoViewModel.getSeasonsArray() > 0) && (selectedTab == 0) ){
                                LazyVStack(alignment: .leading){
                                    ForEach(0..<movieInfoViewModel.getSeasonsArray(), id: \.self) { parentIndex in
                                        ForEach(0..<movieInfoViewModel.getEpisodeCount(index: parentIndex), id: \.self) { childIndex in
                                            Button(action: {
                                                self.currentSessonIndex = parentIndex
                                                selectedEpisodeIndex = childIndex
                                                print(" data values values \(movieInfoViewModel.getEpisodeCount(index: movieInfoViewModel.getEpisodeCount(index: parentIndex)))  test data  cont ")
                                                print("selectedEpisodeIndex \(selectedEpisodeIndex<movieInfoViewModel.getEpisodeCount(index: movieInfoViewModel.getEpisodeCount(index: currentSessonIndex))) ")
                                                if(movieInfoViewModel.getVideoPlayStatus() == true){
                                                    isNavigateToInfoView = true
                                                }else{
                                                    isSubscribeMovie = true
                                                }
                                                print("Index -> \(selectedEpisodeIndex)")
                                            }){
                                                HStack {
                                                    AsyncImage(url: URL(string: movieInfoViewModel.getSeasonEpisodeThumbnailImage(parentIndex: parentIndex, childIndex: childIndex))){phase in
                                                        switch phase {
                                                        case .empty:
                                                            ShimmerEffectForiPad()
                                                                .aspectRatio(contentMode: .fit)
                                                                .frame(width: Constants.kWidth * 0.20 ,height: Constants.kHeight * 0.25,alignment: .leading)
                                                                .padding(.leading,10)
                                                                .padding(.bottom,10)
                                                            
                                                        case .success(let image):
                                                            image
                                                                .resizable()
                                                                .scaledToFit()
                                                                .frame(width: Constants.kWidth * 0.20 ,height: Constants.kHeight * 0.25,alignment: .leading)
                                                            //                                        .background(.gray)
                                                                .padding(.bottom,10)
                                                        case .failure:
                                                            ShimmerEffectForiPad()
                                                                .frame(width: Constants.kWidth * 0.20 ,height: Constants.kHeight * 0.25,alignment: .leading)
                                                                .padding(.leading,10)
                                                                .padding(.bottom,10)
                                                        @unknown default:
                                                            EmptyView()
                                                        }
                                                    }
                                                    VStack(alignment: .leading) {
                                                        Text(movieInfoViewModel.getSeasonEpisodeTitles(parentIndex: parentIndex, childIndex: childIndex))
                                                            .foregroundColor(.white)
                                                            .font(.system(size: 26,weight: .bold))
                                                            .padding(.leading,5)
                                                            .padding(.bottom,3)
                                                            .multilineTextAlignment(.leading)
                                                        
                                                        Text(movieInfoViewModel.getSeasonEpisodeDescriptions(parentIndex: parentIndex, childIndex: childIndex))
                                                            .foregroundColor(.white)
                                                            .font(.system(size: 18,weight: .semibold))
                                                            .padding(.leading,5)
                                                            .multilineTextAlignment(.leading)
                                                            .lineLimit(3)
                                                        //
                                                        //                                                    Text("( \(movieInfoViewModel.getSeasonEpisodeDuration(parentIndex: parentIndex, childIndex: childIndex)) )")
                                                        //                                                        .foregroundColor(.white)
                                                        //                                                        .font(.system(size: 14,weight: .bold))
                                                        //                                                        .padding(.leading,5)
                                                        //                                                        .padding(.top,3)
                                                    }
                                                    
                                                }
                                            }
                                        }}
                                }
                                .padding(.top,5)
//                                .padding(.trailing,10)
//                                .padding(.leading,10)
                                //                            NavigationLink("", destination: MovieDetailUIView(video_id:movieInfoViewModel.getVideoByIndexId(index: currentInfoIndex ?? 0),sub_video_id:movieInfoViewModel.getSubVideoByIndexId(index: currentInfoIndex ?? 0), profileImage: profileImage, player: AVPlayer()),isActive: $isNavigateToInfoView)
                                
                                NavigationLink("",destination: VideoPlayerView(isShowPortraitMode: false,videoUrl: movieInfoViewModel.getSeasonEpisodeUrl(seassion: currentSessonIndex, episodeIndex:selectedEpisodeIndex),skipStartTimeFromVideo: movieInfoViewModel.getVideoByIdStartSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),skipEndTimeFromVideo: movieInfoViewModel.getVideoByIdEndSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),nextEpisodeTimeFromVideo: movieInfoViewModel.getNextEpisodeStartTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex),nextEpisodeEndTimeFromVideo: movieInfoViewModel.getNextEpisodeEndTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex), showEpisodeButton: true,currentEpisodeIndex: selectedEpisodeIndex,currentSeasonIndex: currentSessonIndex, getCurrentTimeFromVideo: 0, multiLanguage: movieInfoViewModel.getMultiLanguage()),isActive: $isNavigateToInfoView)
                                
                            }
                            //                        else if((movieInfoViewModel.getSeasonsArray() > 0) && (selectedTab == 1)){
                            //                            LazyVStack {
                            //                                ForEach(0..<1, id: \.self) { index in
                            //                                    Button(action: {
                            //                                        currentInfoIndex = index
                            //                                        //                                self.isNavigateToInfoView  = true
                            //                                        print(" >>> Sub Video id -> \(movieInfoViewModel.getSubVideoByIndexId(index: currentInfoIndex ?? 0))")
                            //                                    }){
                            //                                        HStack {
                            //                                            AsyncImage(url: URL(string: movieInfoViewModel.getTrailerThumbnailImage())){phase in
                            //                                                switch phase {
                            //                                                case .empty:
                            //                                                    CardShimmer()
                            //                                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                            //                                                        .aspectRatio(contentMode: .fill)
                            //                                                        .frame(width: 120,height: 160)
                            //                                                        .padding(.leading,10)
                            //                                                        .padding(.bottom,10)
                            //
                            //                                                case .success(let image):
                            //                                                    image
                            //                                                        .resizable()
                            //                                                        .aspectRatio(contentMode: .fill)
                            //                                                        .frame(width: 120,height: 120)
                            //                                                        .padding(.leading,10)
                            //                                                        .padding(.bottom,40)
                            //                                                        .padding(.top,15)
                            //
                            //                                                case .failure:
                            //                                                    CardShimmer()
                            //                                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                            //                                                        .frame(width: 120,height: 120)
                            //                                                        .padding(.leading,10)
                            //                                                        .padding(.bottom,10)
                            //                                                @unknown default:
                            //                                                    EmptyView()
                            //                                                }
                            //                                            }
                            //                                            VStack(alignment: .leading) {
                            //                                                Text("Trailer : Sample title until API send trailer object")
                            //                                                    .foregroundColor(.white)
                            //                                                    .font(.system(size: 24,weight: .bold))
                            //                                                    .padding(.leading,5)
                            //                                                    .padding(.bottom,3)
                            //                                                    .lineLimit(1)
                            //                                                    .multilineTextAlignment(.leading)
                            //
                            //                                                Text("This is a sample description acting as place holder until API responds with a trailer object.")
                            //                                                    .foregroundColor(.white)
                            //                                                    .font(.system(size: 14,weight: .semibold))
                            //                                                    .padding(.leading,5)
                            //                                                    .multilineTextAlignment(.leading)
                            //                                                    .lineLimit(3)
                            //                                                    .multilineTextAlignment(.leading)
                            //
                            //                                                Text("(3m 20s)")
                            //                                                    .foregroundColor(.white)
                            //                                                    .font(.system(size: 14,weight: .bold))
                            //                                                    .padding(.leading,5)
                            //                                                    .padding(.top,3)
                            //                                            }
                            //
                            //                                        }
                            //                                        .padding(.trailing,30)
                            //                                    }
                            //                                    .onAppear(){
                            //                                        printLog("similiar >> \(index)")
                            //                                    }
                            //                                }
                            //
                            //                            }
                            //                            .padding()
                            //                            .padding(.top,30)
                            //                        }
                            else {
                                LazyVStack(alignment: .leading) {
                                    ForEach(movieInfoViewModel.getMovieInfoList().indices, id: \.self) { index in
                                        Button(action: {
                                            currentInfoIndex = index
                                            self.isNavigateToInfoView  = true
                                            self.scrollViewID = 1
                                            print("Sub Video id -> \(movieInfoViewModel.getSubVideoByIndexId(index: index))")
                                        }){
                                            HStack {
                                                AsyncImage(url: URL(string: movieInfoViewModel.getMovieInfoThumbnailImage(index: index))){phase in
                                                    switch phase {
                                                    case .empty:
                                                        ShimmerEffectForiPad()
                                                            .frame(width: Constants.kWidth * 0.20 ,height: Constants.kHeight * 0.25,alignment: .leading)
                                                            .padding(.leading,10)
                                                            .padding(.bottom,10)
                                                        
                                                    case .success(let image):
                                                        image
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: Constants.kWidth * 0.20 ,height: Constants.kHeight * 0.25,alignment: .leading)
                                                        
                                                    case .failure:
                                                        ShimmerEffectForiPad()
                                                            .frame(width: Constants.kWidth * 0.20 ,height: Constants.kHeight * 0.25,alignment: .leading)
                                                            .padding(.leading,10)
                                                            .padding(.bottom,10)
                                                    @unknown default:
                                                        EmptyView()
                                                    }
                                                }
                                                VStack(alignment: .leading) {
                                                    Text(movieInfoViewModel.getMovieInfoTitle(index: index))
                                                        .foregroundColor(.white)
                                                        .font(.system(size: 26,weight: .bold))
                                                        .padding(.leading,5)
                                                        .padding(.bottom,3)
                                                        .multilineTextAlignment(.leading)
                                                    
                                                    Text(movieInfoViewModel.getMovieInfoDescription(index: index))
                                                        .foregroundColor(.white)
                                                        .font(.system(size: 18,weight: .semibold))
                                                        .padding(.leading,5)
                                                        .multilineTextAlignment(.leading)
                                                        .lineLimit(3)
                                                    //                                Text("(1h 2m)")
                                                    //                                    .foregroundColor(.white)
                                                    //                                    .font(.system(size: 14,weight: .bold))
                                                    //                                    .padding(.leading,5)
                                                    //                                    .padding(.top,3)
                                                }
                                                
                                            }
                                            //                                        .padding(.top,15)
                                            .padding(.bottom,15)
                                        }
                                        .onAppear(){
                                            
                                            printLog("similiar >> \(index)")
                                        }
                                    }
                                    
                                }
                                .padding()
                                NavigationLink("", destination: MovieDetailUIView(video_id:movieInfoViewModel.getVideoByIndexId(index: currentInfoIndex ?? 0),sub_video_id:movieInfoViewModel.getSubVideoByIndexId(index: currentInfoIndex ?? 0), profileImage: profileImage, selectedEpisodeIndex: 0),isActive: $isNavigateToInfoView)
                            }
                        }
                        //                    .onAppear(){
                        //                        scrollView.scrollTo(0)
                        //                    }
                    }
                }.id(self.scrollViewID)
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
                //                })
                //
                //            }
            }
            
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden(true)
            .onAppear(){
                printLog("Info on appear -> \(appDelegate.appNotificationManager().navigateToScreen ?? "No data")")
                printLog("Movie Title from home -> \(userDefaults?.selectedUserName ?? "Before")")
                DispatchQueue
                    .main
                    .asyncAfter(deadline:
                            .now() + 1) {
                                testVideo = true
                                //                            isPlayerPlaying = true
                                testSeasonCount = true
                                printLog("Season array count -> \(movieInfoViewModel.getSeasonsArray())")
                            }
                movieInfoViewModel.sub_video_id = sub_video_id
                //            printLog("Trailer url >>> \(movieInfoViewModel.getMainMovieTitle()) >>> Video Content type -> \(movieInfoViewModel.getVideoContentType())")
                //            print("Season video count -> \(movieInfoViewModel.getSeaseonVideoCount(index: currentInfoIndex ?? 0))")
                //            printLog("Get Video by ID >> \(movieInfoViewModel.getVideoId(index: SceneDelegate.appOpenPosition))")
                if(movieInfoViewModel.getSeasonsArray() != 0){
                    movieInfoViewModel.callMovieInfoGetVideoById(video_id:video_id,sub_video_id: sub_video_id,viewCallBack: {
                        //                movieInfoViewModel.callGetSimiliar(viewCallBack: {}, viewErrorCallBack: {
                        //                    errorResponse in
                        //                    printLog("Get Similar video \(errorResponse)")
                        //                })
                    }, viewErrorCallBack: {
                        errorResponse in
                        printLog("Get Video by id \(errorResponse)")
                    })
                    printLog("Video by ID API call IF part >>>> \(movieInfoViewModel.getSeasonsArray())")
                }
                else{
                    movieInfoViewModel.callMovieInfoGetVideoById(video_id:video_id,sub_video_id: sub_video_id,viewCallBack: {
                        movieInfoViewModel.callGetSimiliar(viewCallBack: {}, viewErrorCallBack: {
                            errorResponse in
                            printLog("Get Similar video \(errorResponse)")
                        })
                    }, viewErrorCallBack: {
                        errorResponse in
                        printLog("Get Video by id \(errorResponse)")
                    })
                    printLog("Video by ID API call ELSE part >>>> \(movieInfoViewModel.getSeasonsArray())")
                }
            }
            .onDisappear {
                printLog("Movie Title from home on disappear-> \(userDefaults?.selectedUserName ?? "On disappear")")
                //            isPlayerPlaying = false
                NotificationCenter.default.post(name: Notification.Name("ViewDidDisappearNotification"), object: nil)
                printLog("<< ViewDidDisappearNotification On Disappear >>")
                appDelegate.appNotificationManager().clearNotificationDetails()
                appDelegate.appNotificationManager().notificationCode = 0
                if appDelegate.appNotificationManager().isProfileSelected {
                    appDelegate.appNotificationManager().navigateToScreen = nil  // Reset to prevent auto-pop
                }
                printLog("Info screen On Disappear -> \(appDelegate.appNotificationManager().navigateToScreen ?? "none") >>> \(appDelegate.appNotificationManager().videoId ?? "No id got")")
            }
        }
        } else if horizontalSizeClass == .compact{
            ZStack(alignment: .top){
                Color.black
                    .ignoresSafeArea()
                ScrollViewReader{ scrollView in
                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .leading){
                            Group{
                                if(testVideo == true ){
                                    PlayerView(isMuted: $isUnmuteAudio,player: playerManager.activePlayer ?? playerTest,videoURL: URL(string: movieInfoViewModel.getMovieInfoTrailer()) ?? URL(string: "https://demo.unified-streamin/Users/inovatrik/Desktop/Dhanush/Ios-Projects/Issue_fixing/firdaay_ios_apps/FridaayMobile/FridaayMobile/Views/PlayerView/VideoPlayerView.swiftg.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8")!, playerManager: playerManager)
                                    //                                    .onAppear(){
                                    //                                        playerTest.replaceCurrentItem(with: AVPlayerItem(url: URL(string: movieInfoViewModel.getMovieInfoTrailer())!))
                                    ////                                        playerManager.play(player: playerTest)
                                    //                                        // Observe the AVPlayerItem's status
                                    //                                        NotificationCenter.default.addObserver(forName: .AVPlayerItemNewAccessLogEntry, object: nil, queue: nil) { _ in
                                    //                                            if let item = playerManager.activePlayer?.currentItem, item.status == .readyToPlay {
                                    //                                                // Unmute the player when the video is ready to play
                                    //                                                playerManager.activePlayer?.isMuted = false
                                    //                                            }
                                    //                                        }
                                    //
                                    //                                        // Observe the AVPlayer's timeControlStatus
                                    //                                        playerManager.activePlayer?.addPeriodicTimeObserver(forInterval: CMTime(seconds: 1, preferredTimescale: 1), queue: DispatchQueue.main) { _ in
                                    //                                            if playerManager.activePlayer?.timeControlStatus == .playing {
                                    //                                                // Handle video playing
                                    //                                            }
                                    //                                        }
                                    ////                                        playerTest.isMuted = isMuted
                                    //                                    }
                                        .onDisappear {
                                            printLog("enter if part onDisappear >>>> ")
                                            playerManager.stop()
                                            playerTest.pause()
                                            playerTest.seek(to: CMTime.zero)
                                            //                                        isPlayerPlaying = false
                                            NotificationCenter.default.post(name: Notification.Name("ViewDidDisappearNotification"), object: nil)
                                            printLog("<< AV PLayer ViewDidDisappearNotification On Disappear >>")
                                        }
                                        .onReceive(playerTest.publisher(for: \.timeControlStatus)) { status in
                                            printLog("Entered On Receive >>>>")
                                            if status == .playing {
                                                // Unmute when playing
                                                isMuted = true
                                                playerTest.isMuted = isMuted
                                                printLog("Entered If part On receive >>>>")
                                            }
                                        }
                                    //                        VideoPlayerView(isShowPortraitMode: true,videoUrl: movieInfoViewModel.getMovieInfoTrailer())
                                    //                                    .onAppear(){
                                    //                                        print("Mute State -> \(isUnmuteAudio)")
                                    //                                        player = AVPlayer()
                                    //                                        isUnmuteAudio = player.isMuted
                                    //                                    }
                                        .frame(width: Constants.kWidth,height: Constants.kHeight * 0.30)
                                        .overlay(alignment: .top){
                                            VStack{
                                                HStack{
                                                    Button(action: {
                                                        if(appDelegate.appNotificationManager().notificationCode == 101){
                                                            isNavigateToHome = true
                                                        }else{
                                                            presentationMode.wrappedValue.dismiss()
                                                        }
                                                        printLog("Naviagte to screen Value -> \(appDelegate.appNotificationManager().navigateToScreen ?? "No screen")")
                                                    }){
                                                        Image(systemName: "chevron.backward")
                                                            .resizable()
                                                            .scaledToFit()
                                                            .foregroundColor(.white)
                                                            .frame(width: 15,height: 15)
                                                            .padding(.all,10)
                                                            .background(.black.opacity(0.6))
                                                            .clipShape(Circle())
                                                            .padding(.leading,10)
                                                    }
                                                    Spacer()
                                                    Button(action: {
                                                        // Toggle player state
                                                        isPlayerPlaying.toggle()
                                                        if isPlayerPlaying {
                                                            playerTest.pause()
                                                        } else {
                                                            playerTest.play()
                                                        }
                                                        isNavigateToHome = true
                                                        //                                                    presentationMode.wrappedValue.dismiss()
                                                        print("Cancel Button clicked >> \(isPlayerPlaying)")
                                                    }){
                                                        Image(systemName: "multiply")
                                                            .resizable()
                                                            .scaledToFit()
                                                            .foregroundColor(.white)
                                                            .frame(width: 15,height: 15)
                                                            .padding(.all,10)
                                                            .background(.black.opacity(0.6))
                                                            .clipShape(Circle())
                                                            .padding(.trailing,10)
                                                    }
                                                }
                                                Spacer()
                                                HStack{
                                                    Spacer()
                                                    Button(action: {
                                                        isUnmuteAudio.toggle()
                                                        if isUnmuteAudio {
                                                            playerTest.isMuted = true
                                                        } else {
                                                            playerTest.isMuted = false
                                                        }
                                                        print("On Tap Mute State -> \(isUnmuteAudio)")
                                                    }){
                                                        Image(systemName: isUnmuteAudio ? "speaker.slash.fill" : "speaker.wave.2.fill")
                                                            .resizable()
                                                            .scaledToFit()
                                                            .foregroundColor(.white)
                                                            .frame(width: 15,height: 15)
                                                            .padding(.all,10)
                                                            .background(.black.opacity(0.6))
                                                            .clipShape(Circle())
                                                            .padding(.trailing,10)
                                                    }
                                                }
                                                .padding(.bottom,30)
                                            }
                                        }
                                    
                                }
                                else{
                                    ProgressView()
                                        .scaleEffect(1)
                                        .tint(.white)
                                        .frame(width: Constants.kWidth,height: Constants.kHeight * 0.30)
                                }
                                //                            else{
                                //
                                //                                PlayerView(isMuted: $isUnmuteAudio,player: $playerTest,videoURL: URL(string: movieInfoViewModel.getMovieInfoTrailer()) ?? URL(string: "https://fridaay.s3.ap-south-1.amazonaws.com/trailer/MAYAKUMARI_TRAILER.mp4")!)
                                //                                    .onDisappear(){
                                //                                        playerTest.pause()
                                //                                        printLog("Entered else part >>>>")
                                //                                    }
                                //                                //                        VideoPlayerView(isShowPortraitMode: true,videoUrl: "https://bangla1stapp.s3.ap-south-1.amazonaws.com/1.jpg")
                                //                                //                                    .onAppear(){
                                //                                ////                                        print("Mute State -> \(isUnmuteAudio)")
                                //                                ////                                        player = AVPlayer()
                                //                                ////                                        isUnmuteAudio = player.isMuted
                                //                                //                                        player.play()
                                //                                //                                        player.isMuted = isUnmuteAudio
                                //                                //                                        player.accessibilityElementsHidden = true
                                //                                //
                                //                                //                                    }
                                //                                    .frame(width: Constants.kWidth,height: Constants.kHeight * 0.30)
                                //                                    .overlay(alignment: .top){
                                //                                        VStack{
                                //                                            HStack{
                                //                                                Button(action: {
                                //                                                    presentationMode.wrappedValue.dismiss()
                                //                                                }){
                                //                                                    Image(systemName: "chevron.backward")
                                //                                                        .resizable()
                                //                                                        .scaledToFit()
                                //                                                        .foregroundColor(.white)
                                //                                                        .frame(width: 15,height: 15)
                                //                                                        .padding(.all,10)
                                //                                                        .background(.black.opacity(0.6))
                                //                                                        .clipShape(Circle())
                                //                                                        .padding(.leading,10)
                                //                                                }
                                //                                                Spacer()
                                //                                                Button(action: {
                                ////                                                    isNavigateToHome = true
                                //                                                    playerTest.pause()
                                //                                                    print("Cancel Button clicked >>")
                                //                                                }){
                                //                                                    Image(systemName: "multiply")
                                //                                                        .resizable()
                                //                                                        .scaledToFit()
                                //                                                        .foregroundColor(.white)
                                //                                                        .frame(width: 15,height: 15)
                                //                                                        .padding(.all,10)
                                //                                                        .background(.black.opacity(0.6))
                                //                                                        .clipShape(Circle())
                                //                                                        .padding(.trailing,10)
                                //                                                }
                                //                                            }
                                //                                            Spacer()
                                //                                            HStack{
                                //                                                Spacer()
                                //                                                Button(action: {
                                //                                                    isUnmuteAudio.toggle()
                                //                                                    if isUnmuteAudio {
                                //                                                        playerTest.isMuted = true
                                //                                                    } else {
                                //                                                        playerTest.isMuted = false
                                //                                                    }
                                //                                                    print("On Tap Mute State -> \(isUnmuteAudio)")
                                //                                                }){
                                //                                                    Image(systemName: isUnmuteAudio ? "speaker" : "speaker.slash")
                                //                                                        .resizable()
                                //                                                        .scaledToFit()
                                //                                                        .foregroundColor(.white)
                                //                                                        .frame(width: 15,height: 15)
                                //                                                        .padding(.all,10)
                                //                                                        .background(.black.opacity(0.6))
                                //                                                        .clipShape(Circle())
                                //                                                        .padding(.trailing,10)
                                //                                                }
                                //                                            }
                                //                                            .padding(.bottom,30)
                                //                                        }
                                //                                    }
                                //                            }
                                NavigationLink("",destination: LandingUIView(profileImage,userName),isActive: $isNavigateToHome)
                                HStack{
                                    Text(movieInfoViewModel.getMainMovieTitle())
                                        .foregroundColor(.white)
                                        .font(.system(size: 30,weight: .bold))
                                        .padding(.leading,5)
                                        .padding(.top,20)
                                    Spacer()
                                }
                                HStack {
                                    Text(movieInfoViewModel.getMainMovieMaturityRating())
                                        .foregroundColor(.white)
                                        .font(.system(size: 10,weight: .bold))
                                        .padding(.horizontal,5)
                                        .padding(.vertical,5)
                                        .background(Color(ColorPalette.textfield_gradient_end))
                                        .clipShape(RoundedRectangle(cornerRadius: 4))
                                        .padding(.leading,10)
                                    //                        Text(movieInfoViewModel.getmovieInfoReleaseYear())
                                    //                        Text(Date.now, format: .dateTime.year())
                                    //                                Text("2022")
                                    //                                    .foregroundColor(.white)
                                    //                                    .font(.system(size: 10,weight: .bold))
                                    Text(movieInfoViewModel.getMovieReleasedYear())
                                        .foregroundColor(.white)
                                        .font(.system(size: 10,weight: .bold))
                                    //                            .padding(.leading,2)
                                    //                                Text("2h 43m")
                                    //                                    .foregroundColor(.white)
                                    //                                    .font(.system(size: 10,weight: .bold))
                                    //                                //                            .padding(.leading,2)
                                    //                                Text(movieInfoViewModel.getMovieDuration(index: currentSessonIndex))
                                    //                                    .foregroundColor(.white)
                                    //                                    .font(.system(size: 10,weight: .bold))
                                    
                                    Text("HD")
                                        .foregroundColor(.white)
                                        .font(.system(size: 10,weight: .bold))
                                        .padding(.horizontal,3.5)
                                        .padding(.vertical,5)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 5)
                                                .stroke(Color.white, lineWidth: 1)
                                        )
                                    //                                Text("5.1")
                                    //                                    .foregroundColor(.white)
                                    //                                    .font(.system(size: 10,weight: .bold))
                                    //                                    .padding(.horizontal,3.5)
                                    //                                    .padding(.vertical,5)
                                    //                                    .overlay(
                                    //                                        RoundedRectangle(cornerRadius: 5)
                                    //                                            .stroke(Color.white, lineWidth: 1)
                                    //                                    )
                                    //                                    .padding(.leading,5)
                                    
                                    Text(movieInfoViewModel.getMainMovieGenre())
                                        .foregroundColor(.white)
                                        .font(.system(size: 10,weight: .bold))
                                        .padding(.leading,4)
                                    Spacer()
                                    if(movieInfoViewModel.getVideoContentType() == "PREMIUM" && movieInfoViewModel.getVideoPlayStatus() == false){
                                        HStack{
                                            Image(systemName: "indianrupeesign")
                                                .resizable()
                                                .foregroundColor(.white)
                                                .frame(width: 8,height: 8)
                                                .scaledToFit()
                                            //                                            .padding(.trailing,2)
                                            Text(movieInfoViewModel.getVideoRentPrice())
                                                .foregroundColor(.white)
                                                .font(.system(size: 10,weight: .bold))
                                            
                                        }
                                        .padding(.horizontal,5)
                                        .padding(.vertical,5)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 5)
                                                .stroke(Color.white, lineWidth: 1)
                                        )
                                        .padding(.trailing,5)
                                    }
                                }
                                .padding(.bottom,10)
                                if(movieInfoViewModel.getVideoPlayStatus() == true){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_play"),
                                        buttonColor: Color(ColorPalette.ottOceanBlue),
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        onTapAction: {
                                            isNavigateToVideoPlayerFromPlay = true
                                            movieInfoViewModel.callSaveVideoWatchDetails(viewCallBack: {}, viewErrorCallBack: {_ in
                                                
                                            })
                                            printLog("Video ID CHECK -> \(movieInfoViewModel.getMainMovieVideoId()) >>> Sub video id -> \(movieInfoViewModel.getMainMovieSubVideoId()) >>>> -> \(movieInfoViewModel.getVideoByIdWatchTime())")
                                            //                                        storeVideoWatchTimeViewModel.callStoreVideoWatchTime(video_id: video_id,sub_video_id: sub_video_id,viewCallBack: {}, viewErrorCallBack: {_ in })
                                            printLog("Play button tapped..!")
                                            //                                        print("StartSkipTime -> \(movieInfoViewModel.getVideoByIdStartSkipTime(index: 0)) >> EndSkipTime \(movieInfoViewModel.getVideoByIdEndSkipTime(index: 0)) >> URL -> \(movieInfoViewModel.getVideoByIdMovieUrl(index: 0))")
                                        }
                                    )
                                }else if(movieInfoViewModel.getVideoContentType() == "PPV"){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_subscribe_to_watch"),
                                        buttonColor: Color(ColorPalette.ottOceanBlue),
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        onTapAction: {
                                            //isSubscribeMovie = true
                                            //                                        withAnimation{
                                            //                                            presentAlert.toggle()
                                            //                                        }
                                            //                                        Task{
                                            //                                            await AppPaymentUtils().getProducts(callBack: {trans in
                                            //
                                            //                                            })
                                            //                                        }
                                            presentAlert.toggle()
                                            playerManager.stop()
                                            printLog("Subscribe button tapped..!")
                                        }
                                    )
                                    .fullScreenCover(isPresented: $isSubscribeMovie){
                                        if(!isLoadingRk) {
                                            VStack(alignment: .leading){
                                                Button(action: {
                                                    isSubscribeMovie = false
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
                                                
                                                WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/account/changeplan?auth=\(userDefaults?.accessToken ?? "")")!, showWebView: $isSubscribeMovie,isLoadingPayment: $isLoadingRk,isWebCompleted: {status in
                                                    print("\(status)   get the subscription trigger value event \(isLoadingRk)")
                                                    isLoadingRk = true
                                                    isSubscribeMovie = false
                                                    
                                                })
                                            }
                                        }
                                    }
                                }else if(movieInfoViewModel.getVideoContentType() == "PREMIUM"){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_rent_to_watch"),
                                        buttonColor: Color(ColorPalette.ottOceanBlue),
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        onTapAction: {
                                            isRentMovie = true
                                            playerManager.stop()
                                            printLog("Rent button tapped..!")
                                            print("Video Rent ID -> \(movieInfoViewModel.getVideoRentId()) >>> http://15.207.154.201/option1/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")
                                        }
                                    )
                                    .fullScreenCover(isPresented: $isRentMovie){
                                        VStack(alignment: .leading){
                                            Button(action: {
                                                isRentMovie = false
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
                                            //                                        WebViewLoadOTT(url: URL(string: "http://15.207.154.201/option1/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovie,isLoadingkumar:$isLoadingRk)
                                            
                                            WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovie,isLoadingPayment: $isLoadingRk,isWebCompleted: {status in
                                                print("\(status)   get the trigger value event \(isLoadingRk)")
                                                isLoadingRk = true
                                                isRentMovie = false
                                                
                                            })
                                        }
                                    }
                                }
                                
                                if(movieInfoViewModel.getVideoPlayStatus() == true){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_continue_watching"),
                                        buttonColor: Color.black,
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        onTapAction: {
                                            isNavigateToVideoPlayer = true
                                            movieInfoViewModel.callSaveVideoWatchDetails(viewCallBack: {}, viewErrorCallBack: {_ in
                                                
                                            })
                                            printLog("Video ID CHECK -> \(movieInfoViewModel.getMainMovieVideoId()) >>> Sub video id -> \(movieInfoViewModel.getMainMovieSubVideoId()) >>>> -> \(movieInfoViewModel.getVideoByIdWatchTime())")
                                            //                                        storeVideoWatchTimeViewModel.callStoreVideoWatchTime(video_id: video_id,sub_video_id: sub_video_id,viewCallBack: {}, viewErrorCallBack: {_ in })
                                            printLog("Play button tapped..!")
                                            //                                        print("StartSkipTime -> \(movieInfoViewModel.getVideoByIdStartSkipTime(index: 0)) >> EndSkipTime \(movieInfoViewModel.getVideoByIdEndSkipTime(index: 0)) >> URL -> \(movieInfoViewModel.getVideoByIdMovieUrl(index: 0))")
                                        }
                                    )
                                    .padding(.top, 10)
                                }else if(movieInfoViewModel.getVideoContentType() == "PPV"){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_continue_watching"),
                                        buttonColor: Color.black,
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        onTapAction: {
                                            //isSubscribeMovie = true
                                            //                                        withAnimation{
                                            //                                            presentAlert.toggle()
                                            //                                        }
                                            //                                        Task{
                                            //                                            await AppPaymentUtils().getProducts(callBack: {trans in
                                            //
                                            //                                            })
                                            //                                        }
                                            presentAlert.toggle()
                                            playerManager.stop()
                                            printLog("Subscribe button tapped..!")
                                        }
                                    )
                                    .padding(.top, 10)
                                    .fullScreenCover(isPresented: $isSubscribeMovie){
                                        if(!isLoadingRk) {
                                            VStack(alignment: .leading){
                                                Button(action: {
                                                    isSubscribeMovie = false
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
                                                
                                                WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/account/changeplan?auth=\(userDefaults?.accessToken ?? "")")!, showWebView: $isSubscribeMovie,isLoadingPayment: $isLoadingRk,isWebCompleted: {status in
                                                    print("\(status)   get the subscription trigger value event \(isLoadingRk)")
                                                    isLoadingRk = true
                                                    isSubscribeMovie = false
                                                    
                                                })
                                            }
                                        }
                                    }
                                }else if(movieInfoViewModel.getVideoContentType() == "PREMIUM"){
                                    OttButtonView(
                                        buttonText: LocalizedStringKey("action_continue_watching"),
                                        buttonColor: Color.black,
                                        buttonBorderColor: Color(ColorPalette.ottOceanBlue),
                                        buttonTextColor: .white,
                                        width: Constants.kWidth,
                                        height: Constants.kHeight * 0.05,
                                        onTapAction: {
                                            isRentMovie = true
                                            playerManager.stop()
                                            printLog("Rent button tapped..!")
                                            print("Video Rent ID -> \(movieInfoViewModel.getVideoRentId()) >>> http://15.207.154.201/option1/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")
                                        }
                                    )
                                    .padding(.top, 10)
                                    .fullScreenCover(isPresented: $isRentMovie){
                                        VStack(alignment: .leading){
                                            Button(action: {
                                                isRentMovie = false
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
                                            //                                        WebViewLoadOTT(url: URL(string: "http://15.207.154.201/option1/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovie,isLoadingkumar:$isLoadingRk)
                                            
                                            WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/payment?type=video&content_id=\(movieInfoViewModel.getVideoRentId())&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isRentMovie,isLoadingPayment: $isLoadingRk,isWebCompleted: {status in
                                                print("\(status)   get the trigger value event \(isLoadingRk)")
                                                isLoadingRk = true
                                                isRentMovie = false
                                                
                                            })
                                        }
                                    }
                                }
                                
                                NavigationLink("",destination: VideoPlayerView(isShowPortraitMode: false,videoUrl: (movieInfoViewModel.getSeasonsArray() != 0) && (selectedTab == 0) ? movieInfoViewModel.getSeasonEpisodeUrl(seassion: currentSessonIndex, episodeIndex:selectedEpisodeIndex) : movieInfoViewModel.getVideoByIdMovieUrl(index: 0),skipStartTimeFromVideo: movieInfoViewModel.getVideoByIdStartSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),skipEndTimeFromVideo: movieInfoViewModel.getVideoByIdEndSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),nextEpisodeTimeFromVideo: movieInfoViewModel.getNextEpisodeStartTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex), nextEpisodeEndTimeFromVideo: movieInfoViewModel.getNextEpisodeEndTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex ),showEpisodeButton: true,currentEpisodeIndex: selectedEpisodeIndex,currentSeasonIndex: currentSessonIndex,getProfileImageFromHome: profileImage,getCurrentTimeFromVideo: 0,getVideoId: video_id,getSubVideoId: sub_video_id,getVideoWatchTime: movieInfoViewModel.getVideoByIdWatchTime(),isNavigateFromHomeView: false,multiLanguage: movieInfoViewModel.getMultiLanguage()),isActive: $isNavigateToVideoPlayer)
                                
                                NavigationLink("",destination: VideoPlayerView(isShowPortraitMode: false,videoUrl: (movieInfoViewModel.getSeasonsArray() != 0) && (selectedTab == 0) ? movieInfoViewModel.getSeasonEpisodeUrl(seassion: currentSessonIndex, episodeIndex:selectedEpisodeIndex) : movieInfoViewModel.getVideoByIdMovieUrl(index: 0),skipStartTimeFromVideo: movieInfoViewModel.getVideoByIdStartSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),skipEndTimeFromVideo: movieInfoViewModel.getVideoByIdEndSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),nextEpisodeTimeFromVideo: movieInfoViewModel.getNextEpisodeStartTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex), nextEpisodeEndTimeFromVideo: movieInfoViewModel.getNextEpisodeEndTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex ),showEpisodeButton: true,currentEpisodeIndex: selectedEpisodeIndex,currentSeasonIndex: currentSessonIndex,getProfileImageFromHome: profileImage,getCurrentTimeFromVideo: 0,getVideoId: video_id,getSubVideoId: sub_video_id,getVideoWatchTime: 0,isNavigateFromHomeView: false,multiLanguage: movieInfoViewModel.getMultiLanguage()),isActive: $isNavigateToVideoPlayerFromPlay)
                                
                                NavigationLink("",destination: SubscriptionView(getProfPic: profileImage,selectedCurrency: .usd
                                                                               ),isActive: $presentAlert)
                                NavigationLink("",destination: PaymentSuccessView(isWebviewStatus: true,getSelectedIconFromSuccess: profileImage),isActive: $isLoadingRk)
                                //                    .frame(maxWidth: Constants.kWidth,maxHeight: Constants.kHeight * 0.05)
                                //                    Button {} label: {
                                //                        Text(LocalizedStringKey("action_play"))
                                //                            .foregroundColor(.white)
                                //                            .frame(maxWidth: Constants.kWidth,maxHeight: Constants.kHeight * 0.05)
                                //                            .font(.system(size: 18,weight: .bold))
                                //                    }
                                //                    .buttonStyle(.borderedProminent)
                                //                    .padding(.top,10)
                                //                    .padding(.bottom,10)
                                //                    .padding(.leading,10)
                                //                    .padding(.trailing,10)
                                //                    .background(.blue)
                                VStack(alignment: .leading){
                                    Text(movieInfoViewModel.getMainMovieDescription())
                                        .foregroundColor(.white)
                                        .font(.system(size: 18,weight: .bold))
                                        .padding(.top,5 )
                                        .multilineTextAlignment(.leading)
                                        .padding(.leading,5)
                                        .lineLimit(3)
                                    HStack {
                                        Text(LocalizedStringKey("action_cast"))
                                            .foregroundColor(.white)
                                            .font(.system(size: 16,weight: .semibold))
                                            .padding(.leading,5)
                                        Text(movieInfoViewModel.getMainMovieCast())
                                            .foregroundColor(.white)
                                            .font(.system(size: 16,weight: .bold))
                                            .lineLimit(1)
                                    }
                                    .padding(.top,3)
                                    HStack {
                                        Text(LocalizedStringKey("action_director"))
                                            .foregroundColor(.white)
                                            .font(.system(size: 16,weight: .semibold))
                                            .padding(.leading,5)
                                        Text(movieInfoViewModel.getMainMovieDirector())
                                            .foregroundColor(.white)
                                            .font(.system(size: 16,weight: .bold))
                                    }
                                    .padding(.top,1)
                                    Text(movieInfoViewModel.getMainMovieAudioLanguage())
                                        .foregroundColor(.white)
                                        .font(.system(size: 16,weight: .bold))
                                        .padding(.leading,5)
                                        .padding(.top,1)
                                }
                            }.frame(width: Constants.kWidth)
                            HStack {
                                Button(action: {
                                    callAddRemoveWishListFromMovieInfo()
                                    printLog("Add wishlist icon tapped")
                                }){
                                    Image(systemName: movieInfoViewModel.isAddRemoveWishFromMovieInfo == false ? "plus" : "minus.circle")
                                        .resizable()
                                        .frame(width: 20,height: 20)
                                        .foregroundColor(movieInfoViewModel.isAddRemoveWishFromMovieInfo == false ? .white : .blue)
                                        .padding()
                                        .padding(.leading,30)
                                }
                                Button(action: {
                                    movieInfoViewModel.action_type = "unlike"
                                    if(movieInfoViewModel.getMainMovieUnLiked() == false){
                                        movieInfoViewModel.callLikeUnlikeLove(viewCallBack: {
                                            movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {
                                                errorResponse in
                                            })
                                        }, viewErrorCallBack: {errorResponse in})
                                    }
                                    printLog("UnLike icon tapped")
                                }){
                                    Image(systemName: movieInfoViewModel.getMainMovieUnLiked() == true ? "hand.thumbsdown.fill": "hand.thumbsdown")
                                        .resizable()
                                        .frame(width: 20,height: 20)
                                        .foregroundColor(movieInfoViewModel.getMainMovieUnLiked() == true ?.blue
                                                         :.white)
                                        .padding()
                                        .padding(.trailing,10)
                                }
                                Button(action:{
                                    movieInfoViewModel.action_type = "like"
                                    if(movieInfoViewModel.getMainMovieLiked() == false){
                                        movieInfoViewModel.callLikeUnlikeLove(viewCallBack: {
                                            movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {
                                                errorResponse in
                                            })
                                        }, viewErrorCallBack: {errorResponse in})
                                    }
                                    printLog("Like icon tapped")
                                }){
                                    Image(systemName: movieInfoViewModel.getMainMovieLiked() == true ? "hand.thumbsup.fill": "hand.thumbsup")
                                        .resizable()
                                        .frame(width: 20,height: 20)
                                        .foregroundColor(movieInfoViewModel.getMainMovieLiked() == true ?.blue
                                                         :.white)
                                        .padding()
                                        .padding(.trailing,10)
                                }
                                Button(action: {
                                    movieInfoViewModel.action_type = "love"
                                    if(movieInfoViewModel.getMainMovieWishLove() == false){
                                        movieInfoViewModel.callLikeUnlikeLove(viewCallBack: {
                                            movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {
                                                errorResponse in
                                            })
                                        }, viewErrorCallBack: {errorResponse in})
                                    }
                                    printLog("Heart icon tapped")
                                }){
                                    Image(systemName: movieInfoViewModel.getMainMovieWishLove() == true ?"suit.heart.fill" : "suit.heart")
                                        .resizable()
                                        .frame(width: 20,height: 20)
                                        .foregroundColor(movieInfoViewModel.getMainMovieWishLove() == true ?.blue
                                                         :.white)
                                        .padding()
                                        .padding(.trailing,10)
                                }
                                Button(action: {
                                    shareLink(message: defaultMessage)
                                    printLog("Share icon tapped")
                                }){
                                    Image(systemName: "square.and.arrow.up")
                                        .resizable()
                                        .frame(width: 20,height: 20)
                                        .foregroundColor(.white)
                                        .padding()
                                        .padding(.trailing,10)
                                }
                                //                        Link(destination: url, label: {
                                //                            Image(systemName: "square.and.arrow.up")
                                //                                                            .resizable()
                                //                                                            .frame(width: 20,height: 20)
                                //                                                            .foregroundColor(.white)
                                //                                                            .padding()
                                //                                                            .padding(.trailing,10)
                                //                        })
                            }
                            //                    MovieDatailTabs(tabs: movieInfoViewModel.getSeasonValue(index: currentInfoIndex ?? 0) > 0 ?     .constant(["Episodes","Trailers & More","More Like This"]) : .constant(["More Like This"]),
                            //                                    selection: $selectedTab,
                            //                                    underlineColor: .blue) { title, isSelected in
                            //                        Text(title)
                            //                            .font(.system(size: 14))
                            //                            .fontWeight(.semibold)
                            //                            .foregroundColor(isSelected ? .white : .gray)
                            //                            .padding(.bottom,10)
                            //                    }
                            //                                    .padding(.leading,10)
                            MovieDetailTabs(tabs: (movieInfoViewModel.getSeasonsArray() != 0) ? .constant(["Episodes","More Like This"]) : .constant(["More Like This"]) ,
                                            selection: $selectedTab,
                                            underlineColor: .blue) { title, isSelected in
                                Text(title)
                                    .font(.system(size: 14))
                                    .fontWeight(.semibold)
                                    .foregroundColor(isSelected ? .white : .gray)
                                    .padding(.bottom,10)
                            }
                                            .padding(.leading,10)
                            
                            if((movieInfoViewModel.getSeasonsArray() != 0) && (selectedTab == 0)){
                                Button(action: {
                                    self.isShowSeasonList.toggle()
                                    movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {
                                        errorResponse in
                                        printLog("Get Similar video \(errorResponse)")
                                    })
                                    seasonCount = movieInfoViewModel.getSeasonCount()
                                    
                                    print("Season count >>> \(movieInfoViewModel.getSeasonCount())")
                                }){
                                    HStack() {
                                        Text(movieInfoViewModel.getSeasonNames(index: currentInfoIndex ?? 0))
                                            .foregroundColor(.white)
                                            .font(.system(size: 16,weight: .bold))
                                            .padding(.trailing,5)
                                        Image(systemName: "chevron.down")
                                            .resizable()
                                            .foregroundColor(.white)
                                        
                                            .frame(width: 12,height: 8)
                                        //                        .padding(.top,10)
                                    }
                                }
                                .multilineTextAlignment(.leading)
                                .padding(.horizontal,12)
                                .padding(.vertical,10)
                                .background(Color(ColorPalette.ott_palette_grey_600))
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                .padding(.top,10)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.leading,10)
                                .fullScreenCover(isPresented: $isShowSeasonList){
                                    NavigationView{
                                        
                                        InfoSeasonList(videoIdToSeason: video_id,subVideoIdToSeason: sub_video_id,seasonCount:seasonCount,seasonCountInfoList: testSeasonCount
                                        )
                                        .frame(width: Constants.kWidth)
                                        .background(BackgroundBlurView())
                                        .ignoresSafeArea()
                                    }
                                    .background(BackgroundBlurView())
                                    //
                                    
                                }
                            }
                            else{}
                            
                            
                            if((movieInfoViewModel.getSeasonsArray() > 0) && (selectedTab == 0) ){
                                LazyVStack(alignment: .leading){
                                    ForEach(0..<movieInfoViewModel.getSeasonsArray(), id: \.self) { parentIndex in
                                        ForEach(0..<movieInfoViewModel.getEpisodeCount(index: parentIndex), id: \.self) { childIndex in
                                            Button(action: {
                                                self.currentSessonIndex = parentIndex
                                                selectedEpisodeIndex = childIndex
                                                print(" data values values \(movieInfoViewModel.getEpisodeCount(index: movieInfoViewModel.getEpisodeCount(index: parentIndex)))  test data  cont ")
                                                print("selectedEpisodeIndex \(selectedEpisodeIndex<movieInfoViewModel.getEpisodeCount(index: movieInfoViewModel.getEpisodeCount(index: currentSessonIndex))) ")
                                                if(movieInfoViewModel.getVideoPlayStatus() == true){
                                                    isNavigateToInfoView = true
                                                }else{
                                                    isSubscribeMovie = true
                                                }
                                                print("Index -> \(selectedEpisodeIndex)")
                                            }){
                                                HStack {
                                                    AsyncImage(url: URL(string: movieInfoViewModel.getSeasonEpisodeThumbnailImage(parentIndex: parentIndex, childIndex: childIndex))){phase in
                                                        switch phase {
                                                        case .empty:
                                                            CardShimmer()
                                                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                                                .aspectRatio(contentMode: .fit)
                                                                .frame(width: Constants.kWidth * 0.31 ,height: Constants.kHeight * 0.25)
                                                                .padding(.leading,10)
                                                                .padding(.bottom,10)
                                                            
                                                        case .success(let image):
                                                            image
                                                                .resizable()
                                                                .scaledToFit()
                                                                .frame(width: Constants.kWidth * 0.31 ,height: Constants.kHeight * 0.25)
                                                            //                                        .background(.gray)
                                                                .padding(.trailing,10)
                                                            
                                                        case .failure:
                                                            CardShimmer()
                                                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                                                .frame(width: Constants.kWidth * 0.31 ,height: Constants.kHeight * 0.25)
                                                                .padding(.leading,10)
                                                                .padding(.bottom,10)
                                                        @unknown default:
                                                            EmptyView()
                                                        }
                                                    }
                                                    VStack(alignment: .leading) {
                                                        Text(movieInfoViewModel.getSeasonEpisodeTitles(parentIndex: parentIndex, childIndex: childIndex))
                                                            .foregroundColor(.white)
                                                            .font(.system(size: 24,weight: .bold))
                                                            .padding(.leading,5)
                                                            .padding(.bottom,3)
                                                            .multilineTextAlignment(.leading)
                                                        
                                                        Text(movieInfoViewModel.getSeasonEpisodeDescriptions(parentIndex: parentIndex, childIndex: childIndex))
                                                            .foregroundColor(.white)
                                                            .font(.system(size: 14,weight: .semibold))
                                                            .padding(.leading,5)
                                                            .multilineTextAlignment(.leading)
                                                            .lineLimit(3)
                                                            .multilineTextAlignment(.leading)
                                                        //
                                                        //                                                    Text("( \(movieInfoViewModel.getSeasonEpisodeDuration(parentIndex: parentIndex, childIndex: childIndex)) )")
                                                        //                                                        .foregroundColor(.white)
                                                        //                                                        .font(.system(size: 14,weight: .bold))
                                                        //                                                        .padding(.leading,5)
                                                        //                                                        .padding(.top,3)
                                                    }
                                                    
                                                }
                                            }
                                        }}
                                }
                                .padding(.top,5)
                                .padding(.trailing,10)
                                .padding(.leading,10)
                                //                            NavigationLink("", destination: MovieDetailUIView(video_id:movieInfoViewModel.getVideoByIndexId(index: currentInfoIndex ?? 0),sub_video_id:movieInfoViewModel.getSubVideoByIndexId(index: currentInfoIndex ?? 0), profileImage: profileImage, player: AVPlayer()),isActive: $isNavigateToInfoView)
                                
                                NavigationLink("",destination: VideoPlayerView(isShowPortraitMode: false,videoUrl: movieInfoViewModel.getSeasonEpisodeUrl(seassion: currentSessonIndex, episodeIndex:selectedEpisodeIndex),skipStartTimeFromVideo: movieInfoViewModel.getVideoByIdStartSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),skipEndTimeFromVideo: movieInfoViewModel.getVideoByIdEndSkipTimeForSeason(index: currentSessonIndex, childIndex: selectedEpisodeIndex),nextEpisodeTimeFromVideo: movieInfoViewModel.getNextEpisodeStartTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex),nextEpisodeEndTimeFromVideo: movieInfoViewModel.getNextEpisodeEndTimeForSeason(seasonIndex: currentSessonIndex, episodeIndex: selectedEpisodeIndex), showEpisodeButton: true,currentEpisodeIndex: selectedEpisodeIndex,currentSeasonIndex: currentSessonIndex, getCurrentTimeFromVideo: 0,multiLanguage: movieInfoViewModel.getMultiLanguage()),isActive: $isNavigateToInfoView)
                                
                            }
                            //                        else if((movieInfoViewModel.getSeasonsArray() > 0) && (selectedTab == 1)){
                            //                            LazyVStack {
                            //                                ForEach(0..<1, id: \.self) { index in
                            //                                    Button(action: {
                            //                                        currentInfoIndex = index
                            //                                        //                                self.isNavigateToInfoView  = true
                            //                                        print(" >>> Sub Video id -> \(movieInfoViewModel.getSubVideoByIndexId(index: currentInfoIndex ?? 0))")
                            //                                    }){
                            //                                        HStack {
                            //                                            AsyncImage(url: URL(string: movieInfoViewModel.getTrailerThumbnailImage())){phase in
                            //                                                switch phase {
                            //                                                case .empty:
                            //                                                    CardShimmer()
                            //                                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                            //                                                        .aspectRatio(contentMode: .fill)
                            //                                                        .frame(width: 120,height: 160)
                            //                                                        .padding(.leading,10)
                            //                                                        .padding(.bottom,10)
                            //
                            //                                                case .success(let image):
                            //                                                    image
                            //                                                        .resizable()
                            //                                                        .aspectRatio(contentMode: .fill)
                            //                                                        .frame(width: 120,height: 120)
                            //                                                        .padding(.leading,10)
                            //                                                        .padding(.bottom,40)
                            //                                                        .padding(.top,15)
                            //
                            //                                                case .failure:
                            //                                                    CardShimmer()
                            //                                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                            //                                                        .frame(width: 120,height: 120)
                            //                                                        .padding(.leading,10)
                            //                                                        .padding(.bottom,10)
                            //                                                @unknown default:
                            //                                                    EmptyView()
                            //                                                }
                            //                                            }
                            //                                            VStack(alignment: .leading) {
                            //                                                Text("Trailer : Sample title until API send trailer object")
                            //                                                    .foregroundColor(.white)
                            //                                                    .font(.system(size: 24,weight: .bold))
                            //                                                    .padding(.leading,5)
                            //                                                    .padding(.bottom,3)
                            //                                                    .lineLimit(1)
                            //                                                    .multilineTextAlignment(.leading)
                            //
                            //                                                Text("This is a sample description acting as place holder until API responds with a trailer object.")
                            //                                                    .foregroundColor(.white)
                            //                                                    .font(.system(size: 14,weight: .semibold))
                            //                                                    .padding(.leading,5)
                            //                                                    .multilineTextAlignment(.leading)
                            //                                                    .lineLimit(3)
                            //                                                    .multilineTextAlignment(.leading)
                            //
                            //                                                Text("(3m 20s)")
                            //                                                    .foregroundColor(.white)
                            //                                                    .font(.system(size: 14,weight: .bold))
                            //                                                    .padding(.leading,5)
                            //                                                    .padding(.top,3)
                            //                                            }
                            //
                            //                                        }
                            //                                        .padding(.trailing,30)
                            //                                    }
                            //                                    .onAppear(){
                            //                                        printLog("similiar >> \(index)")
                            //                                    }
                            //                                }
                            //
                            //                            }
                            //                            .padding()
                            //                            .padding(.top,30)
                            //                        }
                            else {
                                LazyVStack(alignment: .leading) {
                                    ForEach(movieInfoViewModel.getMovieInfoList().indices, id: \.self) { index in
                                        Button(action: {
                                            currentInfoIndex = index
                                            self.isNavigateToInfoView  = true
                                            self.scrollViewID = 1
                                            print("Sub Video id -> \(movieInfoViewModel.getSubVideoByIndexId(index: index))")
                                        }){
                                            HStack {
                                                AsyncImage(url: URL(string: movieInfoViewModel.getMovieInfoThumbnailImage(index: index))){phase in
                                                    switch phase {
                                                    case .empty:
                                                        CardShimmer()
                                                            .clipShape(RoundedRectangle(cornerRadius: 8))
                                                            .aspectRatio(contentMode: .fill)
                                                            .frame(width: 120,height: 160)
                                                            .padding(.leading,10)
                                                            .padding(.bottom,10)
                                                        
                                                    case .success(let image):
                                                        image
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fill)
                                                            .frame(width: 120,height: 120)
                                                            .padding(.leading,10)
                                                            .padding(.bottom,40)
                                                            .padding(.top,50)
                                                        
                                                    case .failure:
                                                        CardShimmer()
                                                            .clipShape(RoundedRectangle(cornerRadius: 8))
                                                            .frame(width: 120,height: 120)
                                                            .padding(.leading,10)
                                                            .padding(.bottom,10)
                                                    @unknown default:
                                                        EmptyView()
                                                    }
                                                }
                                                VStack(alignment: .leading) {
                                                    Text(movieInfoViewModel.getMovieInfoTitle(index: index))
                                                        .foregroundColor(.white)
                                                        .font(.system(size: 24,weight: .bold))
                                                        .padding(.leading,5)
                                                        .padding(.bottom,3)
                                                        .multilineTextAlignment(.leading)
                                                    
                                                    Text(movieInfoViewModel.getMovieInfoDescription(index: index))
                                                        .foregroundColor(.white)
                                                        .font(.system(size: 14,weight: .semibold))
                                                        .padding(.leading,5)
                                                        .multilineTextAlignment(.leading)
                                                        .lineLimit(3)
                                                        .multilineTextAlignment(.leading)
                                                    //                                Text("(1h 2m)")
                                                    //                                    .foregroundColor(.white)
                                                    //                                    .font(.system(size: 14,weight: .bold))
                                                    //                                    .padding(.leading,5)
                                                    //                                    .padding(.top,3)
                                                }
                                                
                                            }
                                            //                                        .padding(.top,15)
                                            .padding(.bottom,15)
                                            .padding(.trailing,30)
                                        }
                                        .onAppear(){
                                            
                                            printLog("similiar >> \(index)")
                                        }
                                    }
                                    
                                }
                                .padding()
                                NavigationLink("", destination: MovieDetailUIView(video_id:movieInfoViewModel.getVideoByIndexId(index: currentInfoIndex ?? 0),sub_video_id:movieInfoViewModel.getSubVideoByIndexId(index: currentInfoIndex ?? 0), profileImage: profileImage, selectedEpisodeIndex: 0),isActive: $isNavigateToInfoView)
                            }
                        }
                        //                    .onAppear(){
                        //                        scrollView.scrollTo(0)
                        //                    }
                    }
                }.id(self.scrollViewID)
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
                //                })
                //
                //            }
            }
            
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden(true)
            .onAppear(){
                printLog("Info on appear -> \(appDelegate.appNotificationManager().navigateToScreen ?? "No data")")
                printLog("Movie Title from home -> \(userDefaults?.selectedUserName ?? "Before")")
                printLog("User Name from home -> ")
                DispatchQueue
                    .main
                    .asyncAfter(deadline:
                            .now() + 1) {
                                testVideo = true
                                //                            isPlayerPlaying = true
                                testSeasonCount = true
                                printLog("Season array count -> \(movieInfoViewModel.getSeasonsArray())")
                            }
                movieInfoViewModel.sub_video_id = sub_video_id
                //            printLog("Trailer url >>> \(movieInfoViewModel.getMainMovieTitle()) >>> Video Content type -> \(movieInfoViewModel.getVideoContentType())")
                //            print("Season video count -> \(movieInfoViewModel.getSeaseonVideoCount(index: currentInfoIndex ?? 0))")
                //            printLog("Get Video by ID >> \(movieInfoViewModel.getVideoId(index: SceneDelegate.appOpenPosition))")
                if(movieInfoViewModel.getSeasonsArray() != 0){
                    movieInfoViewModel.callMovieInfoGetVideoById(video_id:video_id,sub_video_id: sub_video_id,viewCallBack: {
                        //                movieInfoViewModel.callGetSimiliar(viewCallBack: {}, viewErrorCallBack: {
                        //                    errorResponse in
                        //                    printLog("Get Similar video \(errorResponse)")
                        //                })
                    }, viewErrorCallBack: {
                        errorResponse in
                        printLog("Get Video by id \(errorResponse)")
                    })
                    printLog("Video by ID API call IF part >>>> \(movieInfoViewModel.getSeasonsArray())")
                }
                else{
                    movieInfoViewModel.callMovieInfoGetVideoById(video_id:video_id,sub_video_id: sub_video_id,viewCallBack: {
                        movieInfoViewModel.callGetSimiliar(viewCallBack: {}, viewErrorCallBack: {
                            errorResponse in
                            printLog("Get Similar video \(errorResponse)")
                        })
                    }, viewErrorCallBack: {
                        errorResponse in
                        printLog("Get Video by id \(errorResponse)")
                    })
                    printLog("Video by ID API call ELSE part >>>> \(movieInfoViewModel.getSeasonsArray())")
                }
            }
            .onDisappear {
//                isPlayerPlaying = false
                printLog("Movie Title from home on disappear-> \(userDefaults?.selectedUserName ?? "On disappear")")
                NotificationCenter.default.post(name: Notification.Name("ViewDidDisappearNotification"), object: nil)
                printLog("<< ViewDidDisappearNotification On Disappear >>")
                appDelegate.appNotificationManager().clearNotificationDetails()
                appDelegate.appNotificationManager().notificationCode = 0
                if appDelegate.appNotificationManager().isProfileSelected {
                    appDelegate.appNotificationManager().navigateToScreen = nil  // Reset to prevent auto-pop
                }
                printLog("Info screen On Disappear -> \(appDelegate.appNotificationManager().navigateToScreen ?? "none") >>> \(appDelegate.appNotificationManager().videoId ?? "No id got")")
            }

        }
}
    
    struct MovieDetailUIView_Previews: PreviewProvider {
        static var previews: some View {
            MovieDetailUIView(profileImage: "", selectedEpisodeIndex: 0)
        }
    }
    
    func callAddRemoveWishListFromMovieInfo(){
        if(movieInfoViewModel.isAddRemoveWishFromMovieInfo == false){
            movieInfoViewModel.callAddWishList(viewCallBack: {
                movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {errorResponse in})
            }, viewErrorCallBack: {
                errorResponse in
                print("ErrorResponse \(errorResponse)")
            })
        }else{
            movieInfoViewModel.callRemoveWishList(viewCallBack: {
                movieInfoViewModel.callMovieInfoGetVideoById(video_id: video_id, sub_video_id: sub_video_id, viewCallBack: {}, viewErrorCallBack: {errorResponse in})
            }, viewErrorCallBack: {
                errorResponse in
                print("ErrorResponse \(errorResponse)")
            })
        }
        movieInfoViewModel.isAddRemoveWishFromMovieInfo = !movieInfoViewModel.isAddRemoveWishFromMovieInfo
    }
    
    func shareLink(message: String) {
        let shareItems: [Any] = [message, ""]
        let activityViewController = UIActivityViewController(activityItems: shareItems, applicationActivities: nil)
        
        if let popoverController = activityViewController.popoverPresentationController {
            popoverController.sourceView = UIApplication.shared.windows.first?.rootViewController?.view
            popoverController.sourceRect = CGRect(x: UIScreen.main.bounds.width / 2, y: UIScreen.main.bounds.height / 2, width: 0, height: 0)
            popoverController.permittedArrowDirections = []
        }
        
        UIApplication.shared.windows.first?.rootViewController?.present(activityViewController, animated: true, completion: nil)
    }
    
    struct ActivityView: UIViewControllerRepresentable {
        let activityItems: [Any]
        let applicationActivities: [UIActivity]? = nil

        func makeUIViewController(context: UIViewControllerRepresentableContext<ActivityView>) -> UIActivityViewController {
            let controller = UIActivityViewController(activityItems: activityItems, applicationActivities: applicationActivities)
            controller.modalPresentationStyle = .popover
            return controller
        }

        func updateUIViewController(_ uiViewController: UIActivityViewController, context: UIViewControllerRepresentableContext<ActivityView>) {
            // No update needed
        }
    }
 
    struct InfoSeasonList : View {
        @Environment(\.presentationMode) var presentationMode
        @StateObject var movieInfoViewModel: MovieInfoViewModel = MovieInfoViewModel()
        var videoIdToSeason : String
        var subVideoIdToSeason : String
        var seasonCount : Int = 0
        var seasonCountInfoList :Bool = false
        
        var body: some View {
            VStack {
                ScrollView(){
                    ForEach(0..<seasonCount, id: \.self){index in
                        Button(action: {
                            movieInfoViewModel.callMovieInfoGetVideoById(video_id: videoIdToSeason, sub_video_id: subVideoIdToSeason, viewCallBack: {}, viewErrorCallBack: {
                                errorResponse in
                            })
                            print("Selected index -> \(index) >>> Season ->\(index+1)")
                            presentationMode.wrappedValue.dismiss()
                        }){
                            Text("Season \(index+1)")
                                .foregroundColor(.white)
                                .font(.system(size: 20,weight: .medium))
                                .padding()
                                .frame(width: Constants.kWidth,alignment: .center)
                        }
                        //                        .padding(.top,movieInfoViewModel.getSeasonCount() > 5 ? Constants.kHeight * 0.10: Constants.kHeight * 0.30)
                    }.padding(.top,Constants.kHeight * 0.15)
                }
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
            .onAppear(){
                print("Season count bool value -> \(seasonCountInfoList)")
            }
        }
    }
}

/// AV Player
struct PlayerView: UIViewControllerRepresentable {
    @Binding var isMuted: Bool
    let  player: AVPlayer
    let videoURL: URL
    let playerManager: PlayerManager
    
    class Coordinator: NSObject {
        var parent: PlayerView
        var observer: Any?
        
        init(parent: PlayerView) {
            self.parent = parent
        }
        
        @objc func observeFocusState(viewController: AVPlayerViewController) {
            NotificationCenter.default.addObserver(self, selector: #selector(viewControllerDidDisappear), name: Notification.Name("ViewDidDisappearNotification"), object: viewController)
            printLog("<< Function to Pause the player  >>")
        }
        
        @objc func viewControllerDidDisappear() {
            // Pause the player when the view disappears
            parent.player.pause()
            printLog("<< Pause the player when the view disappears >>")
        }
        
        
        @objc func toggleMute() {
            parent.isMuted.toggle()
            parent.player.isMuted = parent.isMuted
        }
        deinit {
            if let observer = observer {
                NotificationCenter.default.removeObserver(observer)
            }
        }
        // background event
        @objc fileprivate func setPlayerLayerToNil(){
            // first pause the player before setting the playerLayer to nil. The pause works similar to a stop button
            parent.player.pause()
            //            playerLayer = nil
        }
        
        // Observer method to stop the video when the view disappears
        @objc func viewControllerWillDisappear() {
            print("View controller will disappear")
            parent.player.pause()
        }
    }
    
    func makeUIViewController(context: Context) -> AVPlayerViewController {
        //        let viewController = UIViewController()
        let playerViewController = AVPlayerViewController()
        //        let player = AVPlayer(url: videoURL)
        playerViewController.player = player
        playerViewController.player = playerManager.activePlayer ?? AVPlayer(url: videoURL)
        playerManager.play(player: playerViewController.player!)
        
        // Observe the view's focus state
        context.coordinator.observeFocusState(viewController: playerViewController)
        
        // Add a button to toggle mute state
        let muteButton = UIButton(type: .system)
//        muteButton.setImage(UIImage(systemName: isMuted ? "speaker.slash.fill" : "speaker.fill"), for: .normal)
        muteButton.addTarget(context.coordinator, action: #selector(Coordinator.toggleMute), for: .touchUpInside)
        playerViewController.view.addSubview(muteButton)
        muteButton.translatesAutoresizingMaskIntoConstraints = false
        muteButton.trailingAnchor.constraint(equalTo: playerViewController.view.trailingAnchor, constant: -16).isActive = true
        muteButton.topAnchor.constraint(equalTo: playerViewController.view.topAnchor, constant: 16).isActive = true
        
        context.coordinator.parent = self
        playerViewController.showsPlaybackControls = false
        player.play()
        // Observe the end of the video
        let observer = NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime,
                                                              object: player.currentItem,
                                                              queue: .main) { _ in
            // Seek back to the start when the video ends
            player.seek(to: CMTime.zero)
            //            player.play()
        }
        context.coordinator.observer = observer
        printLog("Before Coordinator is called >>>")
        NotificationCenter.default.addObserver(context.coordinator, selector: #selector(Coordinator.viewControllerWillDisappear), name: UIApplication.willResignActiveNotification, object: nil)
        printLog("After Coordinator is called >>>")
        return playerViewController
    }
    
    func updateUIViewController(_ uiViewController: AVPlayerViewController, context: Context) {
        uiViewController.player?.isMuted = isMuted
        printLog("updateUIViewController Called >>>>")
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }
    
    func viewWillDisappear(_ animated: Bool){
        printLog("View Will Disappear Called >>>>")
        player.pause()
    }
    
}

class PlayerManager: ObservableObject {
    @Published var activePlayer: AVPlayer?
    
    func play(player: AVPlayer) {
        activePlayer?.pause()
        activePlayer = player
        player.play()
    }
    
    func stop() {
        activePlayer?.pause()
        activePlayer = nil
    }
}

struct ShimmerEffectForiPad : View {
    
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
