//
//  VideoPlayerViewModel.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 08/09/23.
//

import Foundation
import InstaPlaySDK

public class VideoPlayerViewModel:BaseViewModel,InstaPlayPlayerEventsDelegate,InstaPlayAdEventsDelegate,InstaPlayPlaybackControlDelegate
{
    var playerVolumeChanged : (CGFloat)->Void = {_ in }
    var playerBrightnessChanged : (CGFloat)->Void = {_ in }
    var playerFullScreenChanged : (InstaPlaySDK.InstaPlay,Bool)->Void = {_,_  in }
    var video_id:String = ""
    var sub_video_id:String = ""
    var device_id:String = ""
    var viewer_id:String = ""
    private var currentTime: String = ""
    private var timer: Timer?
    var isCallTimer:Bool = true
    var isVideoCompleted:Bool = false
    public var videoIdForViewModel: String = ""
    public var subVideoIdForViewModel: String = ""
    public var watchTimeForViewModel: TimeInterval = 0
    
    @Inject
    var storeVideoWatchTimeSource: StoreVideoWatchTimeDataSource?
    @Published var storeVideoWatchTimeViewModel: StoreVideoWatchViewModel = StoreVideoWatchViewModel()
    @Published var movieInfoViewModel: MovieInfoViewModel = MovieInfoViewModel()
    @Published  var allBannerResponseModel:AllBannerResponseModelList?
    @Published public var isScreenCaptured: Bool = false
    var player: InstaPlay?
    
    @Inject
    var userDefaults: UserDefaultSource?
    
    @Inject
    var movieInfoDataSource: MovieInfoDataSource?
    @Inject
    var homeDateSource: HomeDataSource?
    @Published  var movieInfoVideoByIdResponseModel: MovieInfoGetVideoByIdResponseModel?
    @Published var homeViewResponseModel: AllBannerResponseModelList?
    public var storeCurrentTime: TimeInterval = 0
    
    
  public override init()
    {
        viewer_id = Resolver.shared.resolve(UserDefaultSource.self).memberId
        device_id = Resolver.shared.resolve(UserDefaultSource.self).fcmToken
      printLog("Video player view model init called >>>> \(video_id) &&&& \(sub_video_id)")
        super.init()
        NotificationCenter.default.addObserver(self, selector: #selector(screenCaptureChanged), name: UIScreen.capturedDidChangeNotification, object: nil)
                checkScreenCapture()
    }
    
    @objc private func screenCaptureChanged() {
           checkScreenCapture()
       }
       
       private func checkScreenCapture() {
           DispatchQueue.main.async {
               if UIScreen.main.isCaptured {
                   self.isScreenCaptured = true
                   self.player?.isHidden = true
                   self.player?.pause()
                   printLog("checkScreenCapture taken if part >>>>>>>>")
               } else {
                   self.isScreenCaptured = false
                   self.player?.isHidden = false
                   self.player?.play()
                   printLog("checkScreenCapture taken else part >>>>>>>>")
               }
           }
       }
    
    public func setPlayerVolumeChangeCallBack(callBack : @escaping (CGFloat)->Void)
    {
        playerVolumeChanged = callBack
    }  
    
    public func setPlayerBrightnessChangeCallBack(callBack : @escaping (CGFloat)->Void)
    {
        playerBrightnessChanged = callBack
    }
    
    public func setPlayerFullScreenChangeCallBack(callBack : @escaping (InstaPlaySDK.InstaPlay,Bool)->Void)
    {
        playerFullScreenChanged = callBack
    }

    public func onBrightnessChanged(value: CGFloat) {
        print("(VideoPlayerViewModel)-----> onBrightnessChanged callled \(value)")
        playerBrightnessChanged(value)
    }
    
    public func onVolumeChanged(value: CGFloat) {
        print("(VideoPlayerViewModel)-----> onVolumeChanged callled \(value)")
        
        playerVolumeChanged(value)
    }
    
   public func getData()
    {
        if(self.movieInfoDataSource != nil){
            print("values of movieInfoDataSource data \(String(describing: self.movieInfoDataSource!.getMovieInfoVideoByIdRepsonseModel()))")
            
            self.movieInfoVideoByIdResponseModel = self.movieInfoDataSource?.getMovieInfoVideoByIdRepsonseModel()
        }
    }
    
    public func getDataFromHomeView()
     {
         if(self.homeDateSource != nil){
             print("values of homeDateSource data \(String(describing: self.homeDateSource!.allBannerVideoRepsonseModel()))")
             
             self.homeViewResponseModel = self.homeDateSource!.allBannerVideoRepsonseModel()
         }
     }
    
    public func onReady(player: InstaPlaySDK.InstaPlay) {
        print(" VideoPlayerViewModel callBack ()----->   onReady")
        player.seek(watchTimeForViewModel)
        printLog("Video by id onReady callBack -> \(watchTimeForViewModel)")
        
    }
    
    public  func onPlay(player: InstaPlaySDK.InstaPlay) {
        
        print(" VideoPlayerViewModel callBack ()----->   onPlay")
        isVideoCompleted = false
        player.playTimeDidChange = { (currentTime: TimeInterval, totalTime: TimeInterval) in
                    print("Video Player View log -> | InstaPlay Block | playTimeDidChange currentTime: \(currentTime) totalTime: \(totalTime)")
            self.storeCurrentTime = currentTime
            self.storeVideoWatchTimeViewModel.watch_time = self.storeCurrentTime
            printLog("Stored Current Time value -> \(self.storeCurrentTime)")
                }
        
            storeVideoWatchTimeViewModel.callStoreVideoWatchTime(video_id: videoIdForViewModel, sub_video_id: subVideoIdForViewModel, watch_time: self.storeCurrentTime, viewCallBack: {}, viewErrorCallBack: {_ in })
        
       
//            updateTime()
//            printLog("Player is playing >>>>")
      
    }
    
    public  func onPause(player: InstaPlaySDK.InstaPlay) {
        print(" VideoPlayerViewModel callBack ()----->   onPause")
        if(isVideoCompleted == true){
            storeVideoWatchTimeViewModel.callStoreVideoWatchTime(video_id: videoIdForViewModel, sub_video_id: subVideoIdForViewModel, watch_time: 0, viewCallBack: {}, viewErrorCallBack: {_ in })
        }else{
            storeVideoWatchTimeViewModel.callStoreVideoWatchTime(video_id: videoIdForViewModel, sub_video_id: subVideoIdForViewModel, watch_time: self.storeCurrentTime, viewCallBack: {}, viewErrorCallBack: {_ in })
        }
        stopTimer()
//        printLog("Player is stopped >>>>")
    }
    
    public  func onBuffering(player: InstaPlaySDK.InstaPlay) {
        print(" VideoPlayerViewModel callBack ()----->   onBuffering")
    }
    
    public  func onBufferingFinished(player: InstaPlaySDK.InstaPlay) {
        print(" VideoPlayerViewModel callBack ()----->   onBufferingFinished")
    }
    
    public  func onComplete(player: InstaPlaySDK.InstaPlay) {
        print(" VideoPlayerViewModel callBack ()----->   onComplete")
        
            storeVideoWatchTimeViewModel.callStoreVideoWatchTime(video_id: videoIdForViewModel, sub_video_id: subVideoIdForViewModel, watch_time: 0, viewCallBack: {}, viewErrorCallBack: {_ in })
        isVideoCompleted = true
        printLog("Value for isVideoComplete updated -> \(isVideoCompleted)")
    }
    
    public   func onError(player: InstaPlaySDK.InstaPlay, error: NSError?) {
        print(" VideoPlayerViewModel callBack ()----->   onError")
    }
    
    public  func onTimeInfo(player: InstaPlaySDK.InstaPlay) {
        print(" VideoPlayerViewModel callBack ()----->   onTimeInfo")
    }
    
    public   func onPositionChanged(player: InstaPlaySDK.InstaPlay) {
        print(" VideoPlayerViewModel callBack ()----->   onPositionChanged")
    }
    
    public   func onFullScreen(player: InstaPlaySDK.InstaPlay, fullScreenEvent isFullScreen: Bool) {
        print(" VideoPlayerViewModel callBack ()----->   onFullScreen")
        
        playerFullScreenChanged(player,isFullScreen)
//        if isFullScreen {
////                    player.snp.remakeConstraints {  [unowned self] (make) in
////                        make.top.equalTo(self.view.window?.snp.top ?? self.view.snp.topMargin).offset(0)
////                        make.left.equalTo(self.view.window?.snp.left ?? self.view.snp.leftMargin)
////                        make.right.equalTo(self.view.window?.snp.right ?? self.view.snp.right)
////                        make.bottom.equalTo(self.view.window?.snp.bottom ?? self.view.snp.bottom)
////                    }
//            player.snp.remakeConstraints {  [unowned self] (make) in
//                make.top.equalTo(0.0)
//                make.left.equalTo(-59.0)
//                make.right.equalTo(59.0)
//                make.bottom.equalTo(21.0)
//            }
//                } else {
////                    player.snp.remakeConstraints {  [unowned self]  (make) in
////                        make.top.equalTo(self.miniView.snp.top)
////                        make.left.equalTo(self.miniView.snp.left)
////                        make.right.equalTo(self.miniView.snp.right)
////                        make.bottom.equalTo(self.miniView.snp.bottom)
////                    }
//                }
        
//        updateTime()
    }
    
    public  func onPlayerStateChange(player: InstaPlaySDK.InstaPlay, playerStateDidChange state: InstaPlaySDK.PlayerState) {
        print(" VideoPlayerViewModel callBack ()----->   onPlayerStateChange")
//        storeVideoWatchTimeViewModel.callStoreVideoWatchTime(video_id: videoIdForViewModel, sub_video_id: subVideoIdForViewModel, watch_time: self.storeCurrentTime, viewCallBack: {}, viewErrorCallBack: {_ in })
    }
    
    public   func onAdEvent(player: InstaPlaySDK.InstaPlay, adEvent: InstaPlaySDK.PlayerAdEvent) {
        print(" VideoPlayerViewModel callBack ()----->   onAdEvent")
    }
    
    public  func onAdError(player: InstaPlaySDK.InstaPlay, adErrorType: InstaPlaySDK.PlayerAdErrorType, adErrorMessage: String) {
        print(" VideoPlayerViewModel callBack ()----->   onAdError")
    }
    
    public  func onAdProgress(player: InstaPlaySDK.InstaPlay, currentTime: TimeInterval, totalTime: TimeInterval) {
        print(" VideoPlayerViewModel callBack ()----->   onAdProgress")
    }
    
    public  func onStreamAdEvent(player: InstaPlaySDK.InstaPlay, adEvent: InstaPlaySDK.PlayerAdEvent) {
        print(" VideoPlayerViewModel callBack ()----->   onStreamAdEvent")
    }
    
    public   func onStreamAdError(player: InstaPlaySDK.InstaPlay, adErrorType: InstaPlaySDK.PlayerAdErrorType, adErrorMessage: String) {
        print(" VideoPlayerViewModel callBack ()----->   onStreamAdError")
    }
    
    public   func skipAd(player: InstaPlaySDK.InstaPlay, adbreakStartTime: TimeInterval, currentPlayerTime: TimeInterval) -> Bool {
        print(" VideoPlayerViewModel callBack ()----->   skipAd")
        return true
    }
    
    public   func canPlayMedia(player: InstaPlaySDK.InstaPlay) -> Bool {
        print(" VideoPlayerViewModel callBack ()----->   canPlayMedia")
        return true
    }
    
    //Episode URL
    public func getNextEpisodeUrl(seasonIndex: Int,episodeIndex: Int) -> String {
        printLog(" Get Next Episode URL API Call >>>>")
        return self.movieInfoVideoByIdResponseModel?.season?[seasonIndex].video?[episodeIndex].transcodingOutput ?? ""
    }
    
    //Start Skip Time For Season
    public func getVideoByIdStartSkipTimeForSeason(index: Int,childIndex: Int) -> TimeInterval {
        printLog(" Get VideoById Start Skip Time For Season API Call >>>>")
        let skipStartTimeTextForSeason = self.movieInfoVideoByIdResponseModel?.season?[index].video?[childIndex].skipStartTime ?? ""
        var skipStartTimedoubleForSeason: Double {
                return Double(skipStartTimeTextForSeason) ?? 0.0
            }
        return skipStartTimedoubleForSeason
    }
    
    //End Skip Time For Season
    public func getVideoByIdEndSkipTimeForSeason(index: Int,childIndex: Int) -> TimeInterval {
        printLog(" Get VideoById End Skip Time For Season API Call >>>>")
        let skipEndTimeTextForSeason = self.movieInfoVideoByIdResponseModel?.season?[index].video?[childIndex].skipTime ?? ""
        var skipEndTimedoubleForSeason: Double {
                return Double(skipEndTimeTextForSeason) ?? 0.0
            }
        return skipEndTimedoubleForSeason
    }
    
    //Next Episode Start Time For Season
    public func getNextEpisodeStartTimeForSeason(seasonIndex: Int,episodeIndex: Int) -> TimeInterval {
        
        printLog("Get Next Episode Start Time For Season >>>>")
        
        let nextEpisodeStartTimeTextForSeason = self.movieInfoVideoByIdResponseModel?.season?[seasonIndex].video?[episodeIndex].nextEpisodeStartTime ?? ""
        var nextEpisodeStartTimedoubleForSeason: Double {
                return Double(nextEpisodeStartTimeTextForSeason) ?? 0.0
            }
        return nextEpisodeStartTimedoubleForSeason
    }
    
    //Next Episode End Time For Season
    public func getNextEpisodeEndTimeForSeason(seasonIndex: Int,episodeIndex: Int) -> TimeInterval {
        printLog("Get Next Episode End Time For Season >>>>")
        
        let nextEpisodeEndTimeTextForSeason = self.movieInfoVideoByIdResponseModel?.season?[seasonIndex].video?[episodeIndex].nextEpisodeEndTime ?? ""
        var nextEpisodeEndTimedoubleForSeason: Double {
                return Double(nextEpisodeEndTimeTextForSeason) ?? 0.0
            }
        return nextEpisodeEndTimedoubleForSeason
        
    }
    
    //Episode Count
    public func getEpisodeCount(index:Int) -> Int {
        printLog(" Entered Get Episode Count API called >>>")
        print("values of season array count video player view model \(String(describing: self.movieInfoVideoByIdResponseModel?.season?.count))  calling index \(index) nof of video  \(String(describing: self.movieInfoVideoByIdResponseModel?.season?[index].noOfVideo))")
        return index < (self.movieInfoVideoByIdResponseModel?.season?.count ?? 0) ? self.movieInfoVideoByIdResponseModel?.season?[index].noOfVideo ?? 0 : 0
    }

    public func updateTime() {
        // Set the initial time
        currentTime = getCurrentTime()

        // Create a timer that updates the time every minute
        Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { _ in
            self.currentTime = self.getCurrentTime()
            print("Show every on min >>>> \(self.currentTime)")
            if(self.isCallTimer == true){
                self.storeVideoWatchTimeViewModel.callStoreVideoWatchTime(video_id: self.videoIdForViewModel, sub_video_id: self.subVideoIdForViewModel, watch_time: self.storeCurrentTime, viewCallBack: {}, viewErrorCallBack: {_ in })
            }else{}
        }
    }

    public func getCurrentTime() -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .medium
        return formatter.string(from: Date())
    }
    
    public func stopTimer() {
            // Invalidate and nullify the timer
            timer?.invalidate()
            timer = nil
        self.isCallTimer = false
        printLog("Stop timer is called >>>>")
        }
    
    public func getNextEpisodeUrlFromHome(index: Int,sessionIndex: Int, epsiodeIndex: Int) -> String{
        printLog("Get Next Episode Url From Home called >>>>\(sessionIndex)sessionIndex  \(epsiodeIndex)  Url \(self.homeViewResponseModel)")
        return self.homeViewResponseModel?[index].season?[sessionIndex].video?[epsiodeIndex].transcodingOutput ?? ""
    }
    
    public func getNextEpisodeStartSkipTime(index: Int,sessionIndex: Int, epsiodeIndex: Int) -> TimeInterval{
        
        printLog("Get Next Episode Start Skip Time From Home called >>>>")
        let skipStartTimeTextForSeason = self.homeViewResponseModel?[index].season?[sessionIndex].video?[epsiodeIndex].skipStartTime ?? ""
        
        var skipStartTimedoubleForSeason: Double {
                return Double(skipStartTimeTextForSeason) ?? 0.0
            }
        
        return skipStartTimedoubleForSeason
        
    }
    
    public func getNextEpisodeEndSkipTime(index: Int,sessionIndex: Int, epsiodeIndex: Int) -> TimeInterval{
        printLog("Get Next Episode End Skip Time From Home called >>>>")
        
        let skipEndTimeTextForSeason = self.homeViewResponseModel?[index].season?[sessionIndex].video?[epsiodeIndex].skipTime ?? ""
        
        var skipEndTimedoubleForSeason: Double {
                return Double(skipEndTimeTextForSeason) ?? 0.0
            }
        
        return skipEndTimedoubleForSeason
    }
    
    public func getNextEpisodeButtonShowTime(index: Int,seasonIndex: Int,episodeIndex: Int) -> TimeInterval {
        
        printLog("Get Next Episode Button Show Time called >>>>")
        
        let nextEpisodeButtonShowTime = self.homeViewResponseModel?[index].season?[seasonIndex].video?[episodeIndex].nextEpisodeStartTime ?? ""
        
        var nextEpisodeShowTimedouble: Double {
                return Double(nextEpisodeButtonShowTime) ?? 0.0
            }
        
        return nextEpisodeShowTimedouble
    }
    
    public func getNextEpisodeButtonHideTime(index: Int,seasonIndex: Int,episodeIndex: Int) -> TimeInterval {
        
        printLog("Get Next Episode Button Hide Time called >>>>")
        
        let nextEpisodeButtonHideTime = self.homeViewResponseModel?[index].season?[seasonIndex].video?[episodeIndex].nextEpisodeEndTime ?? ""
        
        var nextEpisodeHideTimedouble: Double {
                return Double(nextEpisodeButtonHideTime) ?? 0.0
            }
        
        return nextEpisodeHideTimedouble
    }
    
    deinit {
           NotificationCenter.default.removeObserver(self, name: UIScreen.capturedDidChangeNotification, object: nil)
        printLog("De init called in player view model >>>>")
       }
}
