//
//  VideoPlayerView.swift
//  FridaayMobile
//
//  Created by InovatrikPc on 08/09/23.
//

import SwiftUI
import FridaayOttCore
import InstaPlaySDK
import MediaPlayer

struct VideoPlayerView: View {
    @Environment(\.presentationMode) var presentationMode
    @State var isShowPortraitMode = false
    @State var videoUrl : String = ""
    @State var skipStartTimeFromVideo: TimeInterval
    @State var skipEndTimeFromVideo: TimeInterval
    @State var nextEpisodeTimeFromVideo: TimeInterval
    @State var nextEpisodeEndTimeFromVideo: TimeInterval
    @State var showEpisodeButton: Bool
    @State var currentEpisodeIndex:Int = -1
    @State var currentSeasonIndex:Int = -1
    @State var refreshScreen:Int = 1
    @State var isStillInPlayer = false
    @State var isNavigateToLandingView = false
    @State var getProfileImageFromHome : String = ""
    @State var getProfileImageFromName : String = ""
    @State var onEnterInPlayer : Bool = true
    @State var maskView : Bool = false
    @State var volume: Float = 0.5
    @State var getCurrentTimeFromVideo: TimeInterval
    @State private var currentTime: String = ""
    @State var isActive:Bool = true
    @State var getVideoId:String = ""
    @State var getSubVideoId:String = ""
    @State var getVideoWatchTime:TimeInterval = 0
    @State private var showToast: Bool = false
    @State var isNavigateFromHomeView = false
    @State var currentIndex:Int = 0
    @State var multiLanguage:Bool = false
    
    var player: InstaPlay?
    //    var getEpisodeIndex: Int
    @ObservedObject var videoPlayerViewModel = VideoPlayerViewModel()
    @ObservedObject var storeVideoWatchTimeViewModel = StoreVideoWatchViewModel()
    var body: some View {
        
        ZStack {
            Color.black.ignoresSafeArea()
            GeometryReader{geomentry in
                
                
                VStack{
                    
//                    if !videoPlayerViewModel.isScreenCaptured {
                        PlayerUIView(url: videoUrl,skipStartTime: skipStartTimeFromVideo,skipEndTime: skipEndTimeFromVideo, nextEpisodeTime: nextEpisodeTimeFromVideo, nextEpisodeEndTime: nextEpisodeEndTimeFromVideo,frame: CGRect(x: 0,y: 0,width: UIScreen.main.bounds.size.width,height: UIScreen.main.bounds.size.height),instaPlayPlayerEventsDelegate: videoPlayerViewModel.self as InstaPlayPlayerEventsDelegate, instaPlayAdEventsDelegate: videoPlayerViewModel.self as InstaPlayAdEventsDelegate, showNextEpisodeButton: currentEpisodeIndex < videoPlayerViewModel.getEpisodeCount(index: currentSeasonIndex), instaPlayPlaybackControlDelegate: videoPlayerViewModel.self as InstaPlayPlaybackControlDelegate,backCallBack: {code in
                            printLog("Code Check >>>> \(geomentry.safeAreaInsets) safeAreaInsets \(UIScreen.main.bounds.size)  \(code)  \(videoUrl)")
                            if(code == 101){
                                isNavigateToLandingView = true
                                destroyInstaPlayer()
                                //                            presentationMode.wrappedValue.dismiss()
                                printLog("Back Call Back called >>>>")
                            }
                            
                        },nextEpisodeCallBack: {
                            print("currentSeasonIndex \(currentSeasonIndex) currentEpisodeIndex \(currentEpisodeIndex)  Entered Video player view Call back >>>> \(currentEpisodeIndex < videoPlayerViewModel.getEpisodeCount(index: currentSeasonIndex))")
                            if(currentSeasonIndex != -1){
                                currentEpisodeIndex = currentEpisodeIndex + 1
                                
                                isNavigateFromHomeView == true ? self.videoPlayerViewModel.getDataFromHomeView() : self.videoPlayerViewModel.getData()
                                print(" Inside condition >>>> \(currentSeasonIndex) >> \(currentEpisodeIndex) >>> Episode URL \(videoUrl)")
                                
                                videoUrl = isNavigateFromHomeView ==  true ? self.videoPlayerViewModel.getNextEpisodeUrlFromHome(index: self.currentIndex, sessionIndex: self.currentSeasonIndex, epsiodeIndex: self.currentEpisodeIndex): self.videoPlayerViewModel.getNextEpisodeUrl(seasonIndex: self.currentSeasonIndex, episodeIndex: self.currentEpisodeIndex)
                                print(" after update condition >>>> \(currentSeasonIndex) >> \(currentEpisodeIndex) >>> Episode URL \(videoUrl)")
                                skipStartTimeFromVideo = isNavigateFromHomeView ==  true ? self.videoPlayerViewModel.getNextEpisodeStartSkipTime(index: self.currentIndex, sessionIndex: self.currentSeasonIndex, epsiodeIndex: self.currentEpisodeIndex): self.videoPlayerViewModel.getVideoByIdStartSkipTimeForSeason(index: currentSeasonIndex, childIndex: currentEpisodeIndex)
                                
                                skipEndTimeFromVideo = isNavigateFromHomeView == true ? self.videoPlayerViewModel.getNextEpisodeEndSkipTime(index: self.currentIndex, sessionIndex: self.currentSeasonIndex, epsiodeIndex: self.currentEpisodeIndex): self.videoPlayerViewModel.getVideoByIdEndSkipTimeForSeason(index: currentSeasonIndex, childIndex: currentEpisodeIndex)
                                
                                nextEpisodeTimeFromVideo = isNavigateFromHomeView == true ? self.videoPlayerViewModel.getNextEpisodeButtonShowTime(index: self.currentIndex, seasonIndex: self.currentSeasonIndex, episodeIndex: self.currentEpisodeIndex) : self.videoPlayerViewModel.getNextEpisodeStartTimeForSeason(seasonIndex: currentSeasonIndex, episodeIndex: currentEpisodeIndex)
                                
                                nextEpisodeEndTimeFromVideo = isNavigateFromHomeView == true ? self.videoPlayerViewModel.getNextEpisodeButtonHideTime(index: self.currentIndex, seasonIndex: self.currentSeasonIndex, episodeIndex: self.currentEpisodeIndex): self.videoPlayerViewModel.getNextEpisodeEndTimeForSeason(seasonIndex: currentSeasonIndex, episodeIndex: currentEpisodeIndex)
                                print("Inside condition >>>> \(currentSeasonIndex) >> \(currentEpisodeIndex) >>> Episode URL \(videoUrl)")
                                refreshScreen = refreshScreen + 1
                                isStillInPlayer = true
                            }
                            
                        },videoPlayerViewModel: self.videoPlayerViewModel, storeCurrentTime:getCurrentTimeFromVideo,videoIdfromInfo: getVideoId,subVideoIdfromInfo: getSubVideoId,watchTimefromInfo: getVideoWatchTime,multiLanguage: multiLanguage)
                        .frame(width:.infinity,height: .infinity)
                        .id("player_\(multiLanguage)")
                        
//                    }else{
//                        EmptyView()
//                    }
                }   .onAppear {
                    print("ContentView appeared")
                    printLog("Multi Language Value -> \(multiLanguage)")
                    self.videoPlayerViewModel.setPlayerVolumeChangeCallBack(callBack: volumeChanged)
                    self.videoPlayerViewModel.setPlayerBrightnessChangeCallBack(callBack: brightnessChanged)
                    
                    // Add any actions you want to perform when the view appears
                }
//                .toast(message: "Screenshot is not allowed", isShowing: $showToast)
//                .onChange(of: videoPlayerViewModel.isScreenCaptured){ isCaptured in
//                    if isCaptured{
//                        withAnimation {
//                            showToast = true
//                        }
//                    }
//                }
                .preventScreenshot()
                NavigationLink("", destination: LandingUIView(getProfileImageFromHome, ""),isActive: $isNavigateToLandingView)
            }
            .navigationBarHidden(true)
            
        }.forceRotation(orientation: isShowPortraitMode == true ? .portrait : .landscape)
            .onAppear(perform: {
                videoPlayerViewModel.updateTime()
                printLog("On Appear start timer >>>>")
                videoPlayerViewModel.videoIdForViewModel = getVideoId
                videoPlayerViewModel.subVideoIdForViewModel = getSubVideoId
                videoPlayerViewModel.watchTimeForViewModel = getVideoWatchTime
                printLog("Video ID from Movie Info On appear -> \(getVideoId) >>>> Sub video Id -> \(getSubVideoId) >>>> Watch time -> \(getVideoWatchTime)")
            })
            .onDisappear(perform: {
                videoPlayerViewModel.stopTimer()
                printLog("On DisAppear stop timer >>>>")
            })
            .onDisappear(){
                AppDelegate.orientationLock = isStillInPlayer ? .landscape : .portrait
                destroyInstaPlayer()
                printLog("Video player on disAppear")
                isStillInPlayer = false
            }
            .edgesIgnoringSafeArea(isNavigateToLandingView ? [] : .all)
            .overlay(alignment: .topTrailing){
                Image("logo_text_ott")
                    .resizable()
                    .frame(width: 100,height: 50)
                
                    .padding()
            }
            .onChange(of: isActive) { newValue in
                if newValue {
                    videoPlayerViewModel.updateTime()
                } else {
                    videoPlayerViewModel.stopTimer()
                }
            }
            .id(refreshScreen)
        
        
    }
    
    
    func volumeChanged(value:CGFloat)
    {
        printLog("Code Check >>>> \(UIScreen.main.bounds.size)  ")
        // volume = abs(Float(value))
        printLog("\(volume) volumeChanged callback callled \(abs(Float(value))) ")
        
        
        
    }
    
    func brightnessChanged(value:CGFloat)
    {
        printLog(" brightnessChanged callback callled \(value) ")
    }
    func killPlayer()
    {
        if player == nil {return}
        player?.StopServer()
        player?.prepareToDealloc()
        player?.removeFromSuperview()
        //           player = nil
        print("View has disappeared !!!!!!!!!!!!!!")
    }
    
    func destroyInstaPlayer()
    {
        onEnterInPlayer = false
        killPlayer()
        player?.pause(allowAutoPlay: false)
        player?.prepareToDealloc()
        player?.removeFromSuperview()
        player?.playerEventsDelegate = nil
        player?.playerTrackEventsDelegate = nil
        player?.playerPlaybackControlDelegate = nil
        player?.playerAdEventsDelegate = nil
        player?.snp.removeConstraints()
        //            player = nil
        printLog("Destroy InstaPlayer called >>>>")
    }
    
}


extension View {
    @ViewBuilder
    func forceRotation(orientation: UIInterfaceOrientationMask) -> some View {
        self.onAppear() {
            AppDelegate.orientationLock = orientation
            let currentOrientation = AppDelegate.orientationLock
            printLog("Current orientation >> \(currentOrientation)")
        }
    }
}
struct VolumeSlider: UIViewRepresentable {
    func makeUIView(context: Context) -> MPVolumeView {
        MPVolumeView(frame: .zero)
    }
    
    func updateUIView(_ view: MPVolumeView, context: Context) {}
}



struct VideoPlayerView_Previews: PreviewProvider {
    static var previews: some View {
        VideoPlayerView(skipStartTimeFromVideo: 0, skipEndTimeFromVideo: 0, nextEpisodeTimeFromVideo: 0,nextEpisodeEndTimeFromVideo: 0, showEpisodeButton: false,currentEpisodeIndex: 0,currentSeasonIndex: 0, getCurrentTimeFromVideo: 0)
    }
}

struct PlayerForwardControll:CustomVideoPlayerViewDelegate{
    
    
    var player: InstaPlay?
    var nextEpisodeCallBack:()->Void?
    init(player: InstaPlay? = nil,nextEpisodeCallBack:@escaping ()->Void) {
        self.player = player
        self.nextEpisodeCallBack = nextEpisodeCallBack
    }
    
    func FastForwardVideo(position: TimeInterval) {
        print("position forward -> \(position)")
        player?.seek(position)
    }
    
    func RewindVideo(position: TimeInterval) {
        print("position rewind -> \(position)")
        player?.seek(position)
    }
    
    func skipIntro(startPosition: TimeInterval, endPosition: TimeInterval) {
        print("Skip Intro position  -> \(endPosition)")
        player?.seek(endPosition)
    }
    
    func nextEpisode(nextEpisodeStartPosition: TimeInterval, nextEpisodeEndPosition: TimeInterval) {
        print("Next Episode position  -> \(nextEpisodeEndPosition)")
        if(self.nextEpisodeCallBack != nil){
            print("Next Episode Call back...!")
            self.nextEpisodeCallBack()
            player?.pause()
            player?.StopServer()
        }
    }
    
    func showNavigationBar(show: Bool) {
        
    }
}

struct PlayerUIView:UIViewRepresentable{
    var player: InstaPlay?
    var customVideoPlayerdelegate: CustomVideoPlayerViewDelegate?
    var url: String = ""
    var skipStartTime: TimeInterval = 0
    var skipEndTime: TimeInterval = 0
    var nextEpisodeTime: TimeInterval = 0
    var nextEpisodeEndTime: TimeInterval = 0
    var showNextEpisodeButton: Bool = false
    var nextEpisodeCallBack:()->Void
    var frame: CGRect,
        instaPlayPlayerEventsDelegate: InstaPlayPlayerEventsDelegate,
        instaPlayAdEventsDelegate: InstaPlayAdEventsDelegate,
        instaPlayPlaybackControlDelegate: InstaPlayPlaybackControlDelegate
    var backCallBack:(Int)->Void
    var defaultVideoPlayer:DefaultPlayerTheme2?
    @State var storeCurrentTime: TimeInterval = 0
    @State var videoIdfromInfo: String = ""
    @State var subVideoIdfromInfo: String = ""
    @State var watchTimefromInfo: TimeInterval = 0
    @State var multiLanguage: Bool = false
    
    init(url: String,skipStartTime: TimeInterval,skipEndTime: TimeInterval,nextEpisodeTime: TimeInterval,nextEpisodeEndTime: TimeInterval,frame: CGRect, instaPlayPlayerEventsDelegate: InstaPlayPlayerEventsDelegate, instaPlayAdEventsDelegate: InstaPlayAdEventsDelegate,showNextEpisodeButton:Bool,instaPlayPlaybackControlDelegate: InstaPlayPlaybackControlDelegate, backCallBack:@escaping (Int)->Void,nextEpisodeCallBack:@escaping ()->Void,videoPlayerViewModel:VideoPlayerViewModel,storeCurrentTime: TimeInterval,videoIdfromInfo: String,subVideoIdfromInfo: String,watchTimefromInfo: TimeInterval, multiLanguage: Bool)
    {
        self.url = url
        self.skipStartTime = skipStartTime
        self.skipEndTime = skipEndTime
        self.nextEpisodeTime = nextEpisodeTime
        self.nextEpisodeEndTime = nextEpisodeEndTime
        self.frame = frame
        self.instaPlayPlayerEventsDelegate = instaPlayPlayerEventsDelegate
        self.instaPlayAdEventsDelegate = instaPlayAdEventsDelegate
        self.instaPlayPlaybackControlDelegate = instaPlayPlaybackControlDelegate
        self.backCallBack = backCallBack
        self.showNextEpisodeButton = showNextEpisodeButton
        self.nextEpisodeCallBack=nextEpisodeCallBack
        print("values data of \(showNextEpisodeButton) self data dd \( self.showNextEpisodeButton)")
        self.defaultVideoPlayer = DefaultPlayerTheme2(frame:frame)
        self._multiLanguage = State(initialValue: multiLanguage)
        
        // FIX: Set multiLanguage immediately and ensure it's propagated
        print("PlayerUIView init - multiLanguage: \(multiLanguage)")
        self.defaultVideoPlayer?.setMultiLanguage(multiLanguage)
        
        videoPlayerViewModel.setPlayerFullScreenChangeCallBack(callBack:onFullScreen)
        videoPlayerViewModel.setPlayerVolumeChangeCallBack(callBack:onVolumeChanged)
    }
    
    func onVolumeChanged(value:CGFloat){
        print("values data of onVolume changed  \(value) ")
    }
    func onFullScreen(player: InstaPlaySDK.InstaPlay, fullScreenEvent isFullScreen: Bool){
        //        self.defaultVideoPlayer?.onFullScreen(player: player, fullScreenEvent: isFullScreen)
        
        
        
    }
    func makeUIView(context: Context) ->  UIView {
        let defaultView = UIView()
        defaultView.backgroundColor = UIColor(red: 1, green: 0, blue: 0, alpha: 0.5)
        let player = preparePlayer(frame: frame, instaPlayPlayerEventsDelegate: instaPlayPlayerEventsDelegate, instaPlayAdEventsDelegate: instaPlayAdEventsDelegate, instaPlayPlaybackControlDelegate: instaPlayPlaybackControlDelegate, multiLanguage: multiLanguage)
        guard let secureView = SecureView().secureContainer else {return player}
        secureView.addSubview(defaultView)
        player.pinEdges()
        // self.view.addSubview(secureView)
        secureView.pinEdges()
        return secureView
        //        return preparePlayer(frame: frame, instaPlayPlayerEventsDelegate: instaPlayPlayerEventsDelegate, instaPlayAdEventsDelegate: instaPlayAdEventsDelegate, instaPlayPlaybackControlDelegate: instaPlayPlaybackControlDelegate)
    }
    func updateUIView(_ uiView: UIViewType, context: Context) {
        print("PlayerUIView updateUIView - multiLanguage: \(multiLanguage)")
        defaultVideoPlayer?.setMultiLanguage(multiLanguage)
        print("Update UI View PlayerUIView updateUIView - multiLanguage: \(multiLanguage)")
    }
    
    func preparePlayer(frame: CGRect,instaPlayPlayerEventsDelegate: InstaPlayPlayerEventsDelegate,instaPlayAdEventsDelegate: InstaPlayAdEventsDelegate,instaPlayPlaybackControlDelegate: InstaPlayPlaybackControlDelegate, multiLanguage: Bool)->InstaPlay
    {
        
        var player:InstaPlay? = nil
        var customVideoPlayerdelegate: CustomVideoPlayerViewDelegate?
        //Use inbuilt UI
        
        // var customPlayerView = CustomVideoPlayerView(frame: self.view.frame)
        
        
        
        
        //  var customPlayerView = CustomAudioPlayer()
        defaultVideoPlayer?.skipStartTimePlayer = skipStartTime
        defaultVideoPlayer?.skipEndtimePlayer = skipEndTime
        defaultVideoPlayer?.nextEpisodeStartTime = nextEpisodeTime
        defaultVideoPlayer?.nextEpisodeEndTime = nextEpisodeEndTime
        defaultVideoPlayer?.showNextEpisode = showNextEpisodeButton
        
        // FIX: Ensure multiLanguage is set before any UI setup
            print("preparePlayer - Setting multiLanguage to: \(multiLanguage)")
            defaultVideoPlayer?.setMultiLanguage(multiLanguage)
        
        print("Multi Language Value in PlayerUIView: \(multiLanguage)")
        print("values data of \(defaultVideoPlayer?.showNextEpisode) dd \(showNextEpisodeButton)")
        
        if player == nil
        {
            print("DefaultVideoPlayer -> \(defaultVideoPlayer) >>>> Player -> \(String(describing: player))")
            player = InstaPlay(customControllView: defaultVideoPlayer, frame:frame)
            
            customVideoPlayerdelegate =  PlayerForwardControll(player:player,nextEpisodeCallBack:nextEpisodeCallBack)
            defaultVideoPlayer?.customVideoPlayerdelegate = customVideoPlayerdelegate
            // player?.backgroundColor = .red
            //parentView.addSubview(player!)
            if UIScreen.main.isCaptured {
                self.player?.isHidden = true
                printLog("Video player screen shot handling >>>>")
            }
            
        }
        //need to check
        //                player.snp.makeConstraints { [unowned mainView] (make) in
        //                    make.top.equalTo(parentView.miniView.snp.top)
        //                    make.left.equalTo(parentView.miniView.snp.left)
        //                    make.right.equalTo(parentView.miniView.snp.right)
        //                    make.bottom.equalTo(parentView.miniView.snp.bottom)
        //                }
        
        
        
        player?.playerEventsDelegate = instaPlayPlayerEventsDelegate
        player?.playerAdEventsDelegate = instaPlayAdEventsDelegate
        //player.playerTrackEventsDelegate = self
        
        
        player?.playerPlaybackControlDelegate = instaPlayPlaybackControlDelegate
        
        player?.backBlock = {  (isFullScreen) in
            print(" back block values player done ")
            player?.pause()
            player?.prepareToDealloc()
            self.backCallBack(101)
            // let _ = self.dismiss(animated: true, completion: nil)
            //self?.navigationController?.popViewController(animated: true)
        }
        
        /// Listening to player state changes with Block
        //Listen to when the player is playing or stopped
        //        player.playStateDidChange = { (isPlaying: Bool) in
        //            //print("| InstaPlay Block | playStateDidChange \(isPlaying)")
        //        }
        
        //Listen to when the play time changes
        //        player?.playTimeDidChange = { (currentTime: TimeInterval, totalTime: TimeInterval) in
        //                    print("Video Player View log -> | InstaPlay Block | playTimeDidChange currentTime: \(currentTime) totalTime: \(totalTime)")
        //            storeCurrentTime = currentTime
        //            printLog("Stored Current Time value -> \(storeCurrentTime)")
        //                }
        print("Url Checking -> \(url)")
        //        player?.seek(storeCurrentTime)
        player?.playMedia(url:URL(string: "\(url)") ?? URL(string: "https://demo.unified-streamin/Users/inovatrik/Desktop/Dhanush/Ios-Projects/Issue_fixing/firdaay_ios_apps/FridaayMobile/FridaayMobile/Views/PlayerView/VideoPlayerView.swiftg.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8")!,isAdaptiveHLS: true)
        
        //parentView.layoutIfNeeded()
        return player!
    }
    
}

//extension PlayerUIView: CustomVideoPlayerViewDelegate{
//    func FastForwardVideo(position: TimeInterval) {
//        print("positon forward -> \(position)")
//        player?.seek(position)
//    }
//
//    func RewindVideo(position: TimeInterval) {
//        print("positon rewind -> \(position)")
//        player?.seek(position)
//    }
//
//    func skipIntro(startPosition: TimeInterval, endPosition: TimeInterval) {
//        print("Skip Intro Video view -> \(endPosition)")
//        player?.seek(endPosition)
//    }
//
//    func showNavigationBar(show: Bool) {
//
//    }
//}


struct ToastModifier: ViewModifier {
    let message: String
    @Binding var isShowing: Bool
    let duration: Double
    
    func body(content: Content) -> some View {
        ZStack {
            content
            if isShowing {
                VStack {
                    Spacer()
                    HStack {
                        Text(message)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.black.opacity(0.7))
                            .cornerRadius(8)
                    }
                    .padding()
                }
                .transition(.opacity)
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
                        withAnimation {
                            isShowing = false
                        }
                    }
                }
            }
        }
    }
}

extension View {
    func toast(message: String, isShowing: Binding<Bool>, duration: Double = 2.0) -> some View {
        self.modifier(ToastModifier(message: message, isShowing: isShowing, duration: duration))
    }
    
}

public struct ScreenshotPreventView<Content: View>: UIViewRepresentable {
    
    let content: () -> Content
    
    public init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }
    
    public func makeUIView(context: Context) -> UIView {
        
        let secureTextField = UITextField()
        secureTextField.isSecureTextEntry = true
        secureTextField.isUserInteractionEnabled = false
        
        guard let secureView = secureTextField.layer.sublayers?.first?.delegate as? UIView else {
            return UIView()
        }
        
        secureView.subviews.forEach { subview in
            subview.removeFromSuperview()
        }
        
        let hController = UIHostingController(rootView: content())
        hController.view.backgroundColor = .clear
        hController.view.translatesAutoresizingMaskIntoConstraints = false
        
        secureView.addSubview(hController.view)
        NSLayoutConstraint.activate([
            hController.view.topAnchor.constraint(equalTo: secureView.topAnchor),
            hController.view.bottomAnchor.constraint(equalTo: secureView.bottomAnchor),
            hController.view.leadingAnchor.constraint(equalTo: secureView.leadingAnchor),
            hController.view.trailingAnchor.constraint(equalTo: secureView.trailingAnchor)
        ])
        
        return secureView
    }
    
    public func updateUIView(_ uiView: UIView, context: Context) { }
}

extension View {

    @ViewBuilder func preventScreenshot(_ shouldPrevent: Bool = true) -> some View {
        if shouldPrevent {
            ScreenshotPreventView { self }
        } else {
            self
        }
    }
}
