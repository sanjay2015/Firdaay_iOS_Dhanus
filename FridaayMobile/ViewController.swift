//
//  ViewController.swift
//  InstaTemp
//
//  Created by Sambhav on 02/01/17.
//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

import UIKit
import MediaPlayer
import InstaPlaySDK

class ViewController: UIViewController {
    
    var defaultVideoPlayer: DefaultPlayerTheme2?
    
    @IBOutlet weak var miniView: UIView!
    class func viewController(newPage:Bool = false) -> ViewController {
        
       
        let mainStoryboard: UIStoryboard    = UIStoryboard(name: "Main", bundle: nil)
        let viewController          = mainStoryboard.instantiateViewController(withIdentifier: "ViewController") as! ViewController
        viewController.newPage = newPage
         return viewController
    }
    
    var player:InstaPlay!
    var newPage = false
    
    //Sample Ad URLs
    let kTestAppAdTagUrl =
        "https://pubads.g.doubleclick.net/gampad/ads?sz=640x480&iu=/124319096/external/single_ad_samples&ciu_szs=300x250&impl=s&gdfp_req=1&env=vp&output=vast&unviewed_position_start=1";
    
    // Standard pre-roll
    let kPrerollTag =
        "https://pubads.g.doubleclick.net/gampad/ads?sz=640x480&iu=/124319096/external/single_ad_samples&ciu_szs=300x250&impl=s&gdfp_req=1&env=vp&output=vast&unviewed_position_start=1&cust_params=deployment%3Ddevsite%26sample_ct%3Dlinear&correlator=";
    
    // Skippable
    let kSkippableTag =
        "https://pubads.g.doubleclick.net/gampad/ads?sz=640x480&" +
            "iu=/124319096/external/single_ad_samples&ciu_szs=300x250&impl=s&gdfp_req=1&env=vp&" +
            "output=vast&unviewed_position_start=1&" +
    "cust_params=deployment%3Ddevsite%26sample_ct%3Dskippablelinear&correlator=";
    
    // Post-roll
    let kPostrollTag =
        "https://pubads.g.doubleclick.net/gampad/ads?sz=640x480&" +
            "iu=/124319096/external/ad_rule_samples&ciu_szs=300x250&ad_rule=1&impl=s&gdfp_req=1&env=vp&" +
            "output=vmap&unviewed_position_start=1&" +
            "cust_params=deployment%3Ddevsite%26sample_ar%3Dpostonly&cmsid=496&vid=short_onecue&" +
    "correlator=";
    
    // Ad rues
    let kAdRulesTag =
        "https://pubads.g.doubleclick.net/gampad/ads?sz=640x480&iu=/124319096/external/ad_rule_samples&ciu_szs=300x250&ad_rule=1&impl=s&gdfp_req=1&env=vp&output=vast&unviewed_position_start=1&cust_params=deployment%3Ddevsite%26sample_ar%3Dpremidpost&cmsid=496&vid=short_onecue&correlator=";
    
    // Ad rules pods
    let kAdRulesPodsTag =
        "https://pubads.g.doubleclick.net/gampad/ads?sz=640x480&" +
            "iu=/124319096/external/ad_rule_samples&ciu_szs=300x250&ad_rule=1&impl=s&gdfp_req=1&env=vp&" +
            "output=vast&unviewed_position_start=1&" +
            "cust_params=deployment%3Ddevsite%26sample_ar%3Dpremidpostpod&cmsid=496&vid=short_onecue&" +
    "correlator=";
    
    // VMAP pods
    let kVMAPPodsTag =
        "https://pubads.g.doubleclick.net/gampad/ads?sz=640x480&iu=/124319096/external/ad_rule_samples&ciu_szs=300x250&ad_rule=1&impl=s&gdfp_req=1&env=vp&output=vmap&unviewed_position_start=1&" +
            "cust_params=deployment%3Ddevsite%26sample_ar%3Dpremidpostpod&cmsid=496&vid=short_onecue&" +
    "correlator=";
    
    // Wrapper
    let kWrapperTag =
        "http://pubads.g.doubleclick.net/gampad/ads?sz=640x480&" +
            "iu=/124319096/external/single_ad_samples&ciu_szs=300x250&impl=s&gdfp_req=1&env=vp&" +
            "output=vast&unviewed_position_start=1&" +
    "cust_params=deployment%3Ddevsite%26sample_ct%3Dredirectlinear&correlator=";



    let vastPrerollAd = "https://pubads.g.doubleclick.net/gampad/ads?sz=640x480&iu=/124319096/external/ad_rule_samples&ciu_szs=300x250&ad_rule=1&impl=s&gdfp_req=1&env=vp&output=vmap&unviewed_position_start=1&cust_params=deployment%3Ddevsite%26sample_ar%3Dpreonly&cmsid=496&vid=short_onecue&correlator="

    let vastMidrollAd = "https://pubads.g.doubleclick.net/gampad/ads?sz=400x300&iu=/91563458/ETV_EKTA_VAST_640_480&impl=s&gdfp_req=1&env=vp&output=vast&unviewed_position_start=1&url=etv.co.in&correlator="

    //"https://pubads.g.doubleclick.net/gampad/ads?slotname=/124319096/external/ad_rule_samples&sz=640x480&ciu_szs=300x250&unviewed_position_start=1&output=xml_vast3&impl=s&env=vp&gdfp_req=1&ad_rule=0&cue=15000&vad_type=linear&vpos=midroll&pod=2&mridx=1&ppos=1&min_ad_duration=0&max_ad_duration=30000&vrid=6376&cust_params=deployment%3Ddevsite%26sample_ar%3Dpremidpostpod&url=https://developers.google.com/interactive-media-ads/docs/sdks/html5/tags&video_doc_id=short_onecue&cmsid=496&kfa=0&tfcd=0"

    let vastPostrollAd = "https://pubads.g.doubleclick.net/gampad/ads?sz=400x300&iu=/91563458/ETV_EKTA_VAST_640_480&impl=s&gdfp_req=1&env=vp&output=vast&unviewed_position_start=1&url=etv.co.in&correlator="
    //"https://pubads.g.doubleclick.net/gampad/ads?sz=640x480&iu=/124319096/external/ad_rule_samples&ciu_szs=300x250&ad_rule=1&impl=s&gdfp_req=1&env=vp&output=vmap&unviewed_position_start=1&cust_params=deployment%3Ddevsite%26sample_ar%3Dpostonly&cmsid=496&vid=short_onecue&correlator="

let bindassmid = "https://pubads.g.doubleclick.net/gampad/ads?sz=640x480&iu=/111851972/Bindass_VAST/Bindass_Kaltura_Player_Video&ciu_szs=400x300&ad_rule=1&impl=s&gdfp_req=1&env=vp&output=vmap&unviewed_position_start=1&cust_params=deployment=devsite&sample_ar=premidpost&cmsid=496&vid=short_onecue&correlator="

    
    let adSkip = "https://pubads.g.doubleclick.net/gampad/ads?iu=/21775744923/external/single_preroll_skippable&sz=640x480&ciu_szs=300x250%2C728x90&gdfp_req=1&output=vast&unviewed_position_start=1&env=vp&impl=s&correlator="
    
    // AdSense
    let kAdSenseTag =
    "http://googleads.g.doubleclick.net/pagead/ads?client=ca-video-afvtest&ad_type=video";
    
    //Sample Media URLs
    let epicOnPath = "https://epicon-vh.akamaihd-staging.net/i/content/videos/EpicON_Production/595b2ff376696109270f0300_131000_main.smil/master.m3u8?hdnea=st=1523933854~exp=1524538654~acl=%2F%2A~hmac=72e37d9e0cd99080793a4a25f139432f6945c7539557e96fe1f4f46e2a7e4e19"

    let mediaPath1:String = "https://media.cinestaango.com/videos/2017/6/3676/5942801769702d092b130000_3676_main.m3u8"
   // let mediaPath2:String = "http://d3t8l359sev1gb.cloudfront.net/videos/2016/10/115506/585582517669610a9f170000_115506_main.m3u8"
     let mediaPath2:String = "https://etvwin-vh.akamaihd.net/i/media/prod/5a2aad4c75627519a3240100_71292_main.smil/master.m3u8"
   // let mediaPath2 = "https://etvwin-vh.akamaihd.net/i/media/prod/etv-win/telugu-movies/navarathri/5a78542b7562751949330600_190957_main.smil/master.m3u8"

    let testCC = "https://d2m511nox27gcc.cloudfront.net/videos/TCM_1/TCM/playlist.m3u8"

    let mediaPath3:String = "http://d3t8l359sev1gb.cloudfront.net/videos/2016/10/115530/585582747669610a9f1d0000_115530_main.m3u8"
    let mediaPath4:String = "http://d3t8l359sev1gb.cloudfront.net/videos/2016/10/115556/5855829e7669610a9f240000_115556_main.m3u8"
    let mediaPath5:String = "https://devimages.apple.com.edgekey.net/streaming/examples/bipbop_4x3/bipbop_4x3_variant.m3u8"
    let mediaPath6:String = "http://198.50.108.234/WAM/multiaudio/playlist.m3u8"

    let liveStream:String = "http://13.250.16.132/linearplayout/4/playlist.m3u8"
    
    let cineLink:String =   "http://d2b0aba7c81o2n.cloudfront.net/CHAKDEINDIA/playlist.m3u8"
    
    let audioOnlyStream1 = "https://bitdash-a.akamaihd.net/content/sintel/hls/audio/stereo/none/128kbit.m3u8"
    
    
    let etvAudioStream = "https://eenadufm.pc.cdn.bitgravity.com/enadu/vijaywada_audio/playlist.m3u8"
    
    let audioOnlyRadioStream = "http://a.files.bbci.co.uk/media/live/manifesto/audio/simulcast/hls/nonuk/sbr_low/ak/bbc_radio_one.m3u8"
    
    let mediaStream7 = "https://etvwin-s3.akamaized.net/639abab6b64c2f9d8aff4995/HD_playlist.m3u8"
    let mediaStream8 = "https://bitdash-a.akamaihd.net/content/MI201109210084_1/m3u8s/f08e80da-bf1d-4e3d-8899-f0f6155f6efa.m3u8"
    let vimeoURL = "https://player.vimeo.com/external/153522903.m3u8?p=mobile,standard,high&s=2a60e1763568eb14524f6dc86b6df35ad373820e&oauth2_token_id=391329509"
    
    let localFileURL = Bundle.main.url(forResource: "1", withExtension: "mp4")
   // let epicOnPath = "http://d1s3oezf1vtq1t.cloudfront.net/videos/2017/6/126936/594ab2497669610927500200_126936_main.m3u8";
    
    let badURLStream = "http://stream.apisaranyu.in:1935/vod/_definst_/videos/saranyu_test/NFDC/smil:56ab0c0c76696109e7730000_main.smil/playlist.m3u8"
 
    let cookieURL = "http://epicon-vh.akamaihd.net/i/content/videos/2017/12/5a2120337669610a37ed0200_152547_main.smil/master.m3u8?hdnea=st=1522043400~exp=1522044900~acl=%2F%2A~hmac=a8582e64532a1f0b918f7829a53298cf40111f16a04e9079b98f261bf8ed5951"
    
    let mediaWithoutPL = "http://d3t8l359sev1gb.cloudfront.net/videos/2016/10/114177/video.m3u8"

    var etvURL = "https://etvwin-vh.akamaihd.net/i/media/prod/etv-win/shows/shows/cash/subcategories/season-2/episodes/epi-2/5aa4153f75627516d5c40100_323230_main.smil/master.m3u8"


    var adURL:String = "https://pubads.g.doubleclick.net/gampad/ads?slotname=/124319096/external/ad_rule_samples&sz=640x480&ciu_szs=300x250&unviewed_position_start=1&output=xml_vast3&impl=s&env=vp&gdfp_req=1&ad_rule=0&cue=15000&vad_type=linear&vpos=midroll&pod=2&mridx=1&ppos=1&min_ad_duration=0&max_ad_duration=30000&vrid=6376&cust_params=deployment%3Ddevsite%26sample_ar%3Dpremidpostpod&url=https://developers.google.com/interactive-media-ads/docs/sdks/html5/tags&video_doc_id=short_onecue&cmsid=496&kfa=0&tfcd=0"

    var testURL = "https://d2zmy2ox1qkejw.cloudfront.net/out/v1/7b1f79c8d23a43f8869a8fd3648b496a/index.m3u8"

    var daiStream = "http://storage.googleapis.com/testtopbox-public/video_content/bbb/master.m3u8"

    var lstream = "https://etvbharat.pc.cdn.bitgravity.com/out/v1/7b1f79c8d23a43f8869a8fd3648b496a/index.m3u8"

    var continueWatchingTime:TimeInterval = 30
    
    @IBAction func playAd(_ sender: Any) {

        //player.requestAds(adURL: kAdRulesTag)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
         self.navigationController?.isNavigationBarHidden = true
        
        
        
//        player.showLoader()
//
//        DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(5), execute: {
//            self.player.hideLoader()
//
//            self.setupPlayerResource()
//        })
        
        
//        DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(15), execute: {
//            self.setupPlayerResource()
//        })
        
        //player.requestAds(adURL: kPrerollTag)
       
         }
    
//    //Used to force orientation for a Viewcontroller so that fullscreen can be forced
    private var _orientations = UIInterfaceOrientationMask.landscape
    override var supportedInterfaceOrientations : UIInterfaceOrientationMask {
        get { return self._orientations }
        set { self._orientations = newValue }
    }
//`
 

    @objc func applicationWillEnterForeground()
    {
        //print("applicationDidBecomeActive")
        // player?.play()
    }
    
    func MPVolumeViewWirelessRoutesAvailableDidChange(notification: NSNotification)
    {
        //print("MPVolumeViewWirelessRoutesAvailableDidChange :: \(notification.userInfo)")
        //print("MPVolumeViewWirelessRoutesAvailableDidChange :: \(notification)")
    }
    
   func MPVolumeViewWirelessRouteActiveDidChange(notification: NSNotification)
   {
        //print("MPVolumeViewWirelessRouteActiveDidChange :: \(notification)")
        //print("MPVolumeViewWirelessRouteActiveDidChange :: \(notification.userInfo)")

    }
    
    @objc func applicationDidEnterBackground()
    {
        //print("applicationWillEnterForeground")
        
        player?.pause()
        
    }
    
    
    @IBAction func playClicked(_ sender: Any) {
        player?.play()
    }
    
    @IBAction func pasuseClicked(_ sender: Any) {
        player?.pause()
    }
    func preparePlayer() {
        
        
        //Use inbuilt UI
        
        // var customPlayerView = CustomVideoPlayerView(frame: self.view.frame)
        
           defaultVideoPlayer = DefaultPlayerTheme2(frame:self.view.frame)
        defaultVideoPlayer?.customVideoPlayerdelegate = self
        print("From view controller \(defaultVideoPlayer?.customVideoPlayerdelegate)")
        
       //  var customPlayerView = CustomAudioPlayer()
        
        
        if player == nil
        {
            player = InstaPlay(customControllView: defaultVideoPlayer,frame:self.view.frame)
            view.addSubview(player)
        }
        
        player.snp.makeConstraints { [unowned self] (make) in
            make.top.equalTo(self.miniView.snp.top)
            make.left.equalTo(self.miniView.snp.left)
            make.right.equalTo(self.miniView.snp.right)
            make.bottom.equalTo(self.miniView.snp.bottom)
        }
        
        
       
        
        player.playerEventsDelegate = self
        player.playerAdEventsDelegate = self
        //player.playerTrackEventsDelegate = self
        
        
        player?.playerPlaybackControlDelegate = self
        
        player.backBlock = { [weak self] (isFullScreen) in
            if isFullScreen == true {
                return
            }
          
           // let _ = self.dismiss(animated: true, completion: nil)
            self?.navigationController?.popViewController(animated: true)
        }
        
        /// Listening to player state changes with Block
        //Listen to when the player is playing or stopped
//        player.playStateDidChange = { (isPlaying: Bool) in
//            //print("| InstaPlay Block | playStateDidChange \(isPlaying)")
//        }
        
        //Listen to when the play time changes
//        player.playTimeDidChange = { (currentTime: TimeInterval, totalTime: TimeInterval) in
//            print("| InstaPlay Block | playTimeDidChange currentTime: \(currentTime) totalTime: \(totalTime)")
//        }
        
        self.view.layoutIfNeeded()
        
    }
    
    func setupPlayerResource() {
        player.videoGravity = AVLayerVideoGravity(rawValue: "AVLayerVideoGravityResize")


        let prolls = "https://pubads.g.doubleclick.net/gampad/ads?sz=400x300&iu=/91563458/ETV_EKTA_VAST_640_480&impl=s&gdfp_req=1&env=vp&output=vast&unviewed_position_start=1&url=etv.co.in&correlator="

       let preroll = InstaVASTAd(url: prolls, type: .preroll)
      let postroll = InstaVASTAd(url: vastPostrollAd, type: .postroll)
      let midroll = InstaVASTAd.createMidrollList(url: vastMidrollAd, midroll_position: [5.0,10.0,15.0,25.0])



        var vast = InstaVASTAdManager(prerollAd:preroll , midrollAds: midroll, postroll: postroll)
        let pRoll = "https://pubads.g.doubleclick.net/gampad/ads?sz=640x480&iu=/124319096/external/ad_rule_samples&ciu_szs=300x250&ad_rule=1&impl=s&gdfp_req=1&env=vp&output=vmap&unviewed_position_start=1&cust_params=deployment%3Ddevsite%26sample_ar%3Dpreonly&cmsid=496&vid=short_onecue&correlator="
     // player.requestAds(ad: .VMAP_Ad(adURL: vastPrerollAd))
     // player.requestAds(ad:.VAST_Ads(vastADs: vast) )

        player.requestAds(ad: .VMAP_Ad(adURL: adSkip))
     // player.requestAds(ad: .DAI_LiveStreamAds(assetKey: "sN_IYUG8STe1ZzhIIE_ksA"))
        
       // player.playMedia(url:  URL(string: cineLink)!)
        
        //set isAdaptiveHLS to true, for enabling manual quality selection of various bitrates in Adaptive HLS Playlist
        //player.playMedia(url: URL(string: mediaPath2)!, title: "BBC Radio", isAdaptiveHLS: true)
        // let fileurl = getDocumentsDirectory().appendingPathComponent("dfg3.mp4")
        
//        if newPage == false
//        {
        //               player.playMedia(url: fileurl, title: "Audio Title", thumbnailURL: "http://c.saavncdn.com/334/Raees-FA-Hindi-2016-500x500.jpg",isAdaptiveHLS: false)
//        }
//        else
//        {
        //player.playMedia(url: fileurl, title: "Audio Title", thumbnailURL: "http://c.saavncdn.com/334/Raees-FA-Hindi-2016-500x500.jpg",isAdaptiveHLS: false,mediaDurationInSeconds:100)
//        }
        
        //http://d3t8l359sev1gb.cloudfront.net/videos/2016/10/111533/video.m3u8
        
        //player.playEncryptedDownloadedMedia(video: "2345f8180077d49a2a67c785c03fb0b1023274b2f6b33b9e8f83b31e4670dd28")
        //cdb39f93b272e3ebed3b694169dbefde0ce470c22de482696200df96c4c7918e
        //6e7c4092ecb73997981f387d10c0c87dc4dcac9ac27632b464a8b65574d84c51
        // player.playEncryptedDownloadedMedia(id: "59ce8c5d345cf23aac0073b0")
       // player.shouldSeekTo = 30

        player.muteAudio()
        
        let url = Bundle.main.url(forResource: "sample2", withExtension: "mp4")
        
        let live = "https://etvwin.pc.cdn.bitgravity.com/out/v1/a24cd8bc67fd4003bfc7b67dfb181f6d/ETV_TELUGU_LIVE.m3u8"
        player.playMedia(url: URL(string: mediaStream7)! ,title: "Audio Title",thumbnailURL:"http://c.saavncdn.com/334/Raees-FA-Hindi-2016-500x500.jpg",isAdaptiveHLS:true)
       // player.shouldSeekTo = 24.0
        //self.navigationController?.popViewController(animated: true)
       // player.seek(30)
        player.autoPlay()
        //player.playAudio(url: URL(string: etvAudioStream)!, title: "Audio Title", coverArt: "http://c.saavncdn.com/334/Raees-FA-Hindi-2016-500x500.jpg")
        // self.player.pause(forcePausePlayback: true)
        
    }
    
    func setupPlayerManager() {
        resetPlayerManager()
    }
    
    func resetPlayerManager() {
        InstaPlayConf.allowLog                  = false
        InstaPlayConf.shouldAutoPlay            = true
        InstaPlayConf.tintColor                 = UIColor.red
        InstaPlayConf.topBarShowInCase          = .always
        InstaPlayConf.loaderType                = NVActivityIndicatorType.ballRotateChase
        InstaPlayConf.showTitle                 = true
        InstaPlayConf.showBackButton            = true
        InstaPlayConf.videoTrackDisplayText     = .height
        InstaPlayConf.videoTracksSortOrder      = InstaPlaySortOrder.ascending
        InstaPlayConf.audioTracksSortOrder      = InstaPlaySortOrder.alphabetical
        InstaPlayConf.placeHolderForInfinity    = "$$"
        InstaPlayConf.hideTotalDurationLabelForInfinity = true
       // InstaPlayConf.filteredQualities = ["720","360","1080"]
        
        
        InstaPlayConf.hideAudioTrackButton  = false
        InstaPlayConf.skipAdsOnSeek         = true

        InstaPlayConf.enableAdPlayPauseOnTapEvent       = false

        //Disables gesture for fast forward and rewind on swipe
        // InstaPlayConf.disableDefaultHorizontalSwipeGestures     = true
        //Disables gesture for change volume and screen brightness
        InstaPlayConf.disableDefaultVerticalSwipeGestures       = true
        
        
         InstaPlayConf.preferredBufferDuration = 0
        
        
        //This flag is used to setup Remote Control in the Control center and lock screen
        //This works for audio only
        //Set this flag to false when video is played
        InstaPlayConf.hasRemoteControl = false
        
        //Setting this config value to true disables ad playback when video is replayed
        InstaPlayConf.disableAdsOnVideoReplay = true
        
        InstaPlayConf.adPlayButtonImageName = "Snail Filled-100"
        
    }
    
    public func getDocumentsDirectory() -> URL {
        let paths = FileManager.default.urls(for: .libraryDirectory, in: .userDomainMask)
        let documentsDirectory = paths[0]
        return documentsDirectory
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        player.pause(allowAutoPlay: false)
        player.prepareToDealloc()
        
        player.removeFromSuperview()
        player.playerEventsDelegate = nil
        player.playerTrackEventsDelegate = nil
        player.playerPlaybackControlDelegate = nil
        player.playerAdEventsDelegate = nil
         player.snp.removeConstraints()
        player = nil

        //print("VideoPlayViewController Deinit")
        super.viewWillDisappear(animated)
        UIApplication.shared.setStatusBarStyle(UIStatusBarStyle.default, animated: false)
        NotificationCenter.default.removeObserver(self)
        
       
    }
    
    override func viewWillAppear(_ animated: Bool) {

        super.viewWillAppear(animated)
        
        setupPlayerManager()
        //print("viewwill appear")
        preparePlayer()
        self.setupPlayerResource()

        UIApplication.shared.setStatusBarStyle(UIStatusBarStyle.lightContent, animated: false)
        //player.autoPlay()
        self.navigationController?.isNavigationBarHidden = true
        
        
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(applicationDidEnterBackground),
                                               name: UIApplication.didEnterBackgroundNotification,
                                               object: nil)
        
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(applicationWillEnterForeground),
                                               name: UIApplication.willEnterForegroundNotification,
                                               object: nil)
        
        
                                                
    }
    
    @IBAction func openViewControllerWithPlayer(_ sender: Any) {
        let viewController = ViewController.viewController(newPage:true)
            self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    
    
    deinit {
        
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    var seektime = 0
}

extension ViewController: CustomVideoPlayerViewDelegate{
    func FastForwardVideo(position: TimeInterval) {
        print("positon forward -> \(position)")
        player.seek(position)
    }
    
    func RewindVideo(position: TimeInterval) {
        print("positon rewind -> \(position)")
        player.seek(position)
    }
    
    func skipIntro(startPosition: TimeInterval, endPosition: TimeInterval) {
        print("Skip Intro -> \(endPosition)")
        player.seek(endPosition)
    }
    
    func nextEpisode(nextEpisodeStartPosition: TimeInterval, nextEpisodeEndPosition: TimeInterval) {
        print("Next Episode position  -> \(nextEpisodeEndPosition)")
        player?.seek(nextEpisodeEndPosition)
    }
    
    func showNavigationBar(show: Bool) {
        
    }
}

extension ViewController: InstaPlayPlayerEventsDelegate {
    func onBrightnessChanged(value: CGFloat) {
        print("(ViewController)-----> onBrightnessChanged callled \(value)")
    }
    
    func onVolumeChanged(value: CGFloat) {
        print("(ViewController)-----> onBrightnessChanged callled \(value)")
    }
    
    func onPlayerStateChange(player: InstaPlay, playerStateDidChange state: PlayerState) {
          print("| InstaPlayPlayerEventsDelegate | onPlayerStateChange \(state)")
    }

    func onReady(player: InstaPlay) {
        print("| InstaPlayPlayerEventsDelegate | onReady")
//        if seektime > 0
//        {
//            self.player.seek(TimeInterval(seektime))
//            seektime = 0
//        }
    }
    
    func onPlay(player: InstaPlay) {
        print("| InstaPlayPlayerEventsDelegate | onPlay1")
    }
    
    func onPause(player: InstaPlay) {
    print("| InstaPlayPlayerEventsDelegate | onPause")
    }
    
    func onBuffering(player: InstaPlay) {
        print("| InstaPlayPlayerEventsDelegate | onBuffering")
    }
    
    func onBufferingFinished(player: InstaPlay) {
    print("| InstaPlayPlayerEventsDelegate | onBufferingFinished")
    }
    
    func onComplete(player: InstaPlay) {
        continueWatchingTime = 0
        print("| InstaPlayPlayerEventsDelegate | onComplete")

    }
    
    func onError(player: InstaPlay,error:NSError?) {
        print("| InstaPlayPlayerEventsDelegate | onError \(error)")
        
        if let message = error?.localizedDescription
        {
            player.showErrorToast(message:message,doesNotHide:true)
        }
    }
    
    func onTimeInfo(player: InstaPlay) {
        //print("| InstaPlayPlayerEventsDelegate | onTimeInfo")
    }
    
    func onPositionChanged(player: InstaPlay) {
        //print("| InstaPlayPlayerEventsDelegate | onPostionChanged")
    }
    
    func onFullScreen(player: InstaPlay, fullScreenEvent isFullScreen: Bool) {
        //print("| InstaPlayDelegate | fullScreentEvent | isFullScreen - \(isFullScreen)" )
        
        /*if isFullScreen {
         player.snp.updateConstraints { (make) in
         make.top.equalTo(view.snp.top).offset(0)
         }
         } else {
         player.snp.updateConstraints { (make) in
         make.top.equalTo(view.snp.top).offset(80)
         }
         }*/
        
        if isFullScreen {
            player.snp.remakeConstraints {  [unowned self] (make) in
                make.top.equalTo(self.view.snp.top).offset(0)
                make.left.equalTo(self.view.snp.left)
                make.right.equalTo(self.view.snp.right)
                make.bottom.equalTo(self.view.snp.bottom)
            }
        } else {
            player.snp.remakeConstraints {  [unowned self]  (make) in
                make.top.equalTo(self.miniView.snp.top)
                make.left.equalTo(self.miniView.snp.left)
                make.right.equalTo(self.miniView.snp.right)
                make.bottom.equalTo(self.miniView.snp.bottom)
            }
        }
    }
}



extension ViewController:InstaPlayAdEventsDelegate {
    func onStreamAdEvent(player: InstaPlay, adEvent: PlayerAdEvent) {
          print("| InstaPlayerAdEventsDelegate | onStreamAdEvent \(adEvent)")
    }

    func onStreamAdError(player: InstaPlay, adErrorType: PlayerAdErrorType, adErrorMessage: String) {
        print("| InstaPlayerAdEventsDelegate | onStreamAdError \(adErrorMessage)")
    }

    
    func onAdEvent(player:InstaPlay, adEvent:PlayerAdEvent) {
        print("| InstaPlayerAdEventsDelegate | adEvent \(adEvent)")
    }
    
    func onAdError(player: InstaPlay, adErrorType:PlayerAdErrorType , adErrorMessage:String) {
         print("| InstaPlayerAdEventsDelegate | adEvent \(adErrorMessage)")
    }
    
    
    func onAdProgress(player:InstaPlay , currentTime:TimeInterval, totalTime:TimeInterval) {
        //   print("| InstaPlayerAdEventsDelegate | adEvent \(currentTime) / \(totalTime)")
    }
    
    func skipAd(player: InstaPlay, adbreakStartTime: TimeInterval, currentPlayerTime: TimeInterval) -> Bool {
        
//        if continueWatchingTime == 0
//        {
//            return false
//        }
//
//        if adbreakStartTime == -1
//        {
//            return false
//        }
//
//        if adbreakStartTime <= continueWatchingTime
//        {
//            return true
//        }
        
        return false
    }
   
}

extension ViewController:InstaPlayPlaybackControlDelegate
{
    func canPlayMedia(player: InstaPlay) -> Bool {
        // print("Can Play Video")
        return true
    }
}


