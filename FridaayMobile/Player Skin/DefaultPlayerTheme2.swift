//
//  DefaultPlayerTheme1.swift
//  SampleApp
//
//  Created by Ashley Dsouza on 06/10/17.
//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

import Foundation
//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

import UIKit
import InstaPlaySDK
import MediaPlayer
import SwiftUI
import FridaayOttCore



public class CustomSlider: UISlider {

    private var thumbTouchSize = CGSize(width: 40, height: 40)

    override public func point(inside point: CGPoint, with event: UIEvent?) -> Bool {
        print("Point Inside")
        let increasedBounds = bounds.insetBy(dx: -thumbTouchSize.width, dy: -thumbTouchSize.height)
        let containsPoint = increasedBounds.contains(point)
        return containsPoint
    }

    override public func beginTracking(_ touch: UITouch, with event: UIEvent?) -> Bool {
         print("beginTracking Inside")
        let percentage = CGFloat((value - minimumValue) / (maximumValue - minimumValue))
        let thumbSizeHeight = thumbRect(forBounds: bounds, trackRect:trackRect(forBounds: bounds), value:0).size.height
        let thumbPosition = thumbSizeHeight + (percentage * (bounds.size.width - (2 * thumbSizeHeight)))
        let touchLocation = touch.location(in: self)
        return touchLocation.x <= (thumbPosition + thumbTouchSize.width) && touchLocation.x >= (thumbPosition - thumbTouchSize.width)
    }
}

class DefaultPlayerTheme2:UIView,InstaPlayCustomControlView
{
    @IBOutlet weak var guidelineView: GuidelineView!
    var currentPostion: TimeInterval = 0
    var totalDuration: TimeInterval = 0
    
    var skipStartTimePlayer: TimeInterval = 0
    var skipEndtimePlayer: TimeInterval = 0
    var currentTime: TimeInterval = 0
    var nextEpisodeStartTime: TimeInterval = 0
    var nextEpisodeEndTime: TimeInterval = 0
    var showNextEpisode: Bool = false
    var episodeIndex: Int = 0
//    var nextEpisodeEndTime: TimeInterval = 0
//
    var multiLanguage: Bool = false {
        didSet {
            print("multiLanguage property changed to: \(multiLanguage) - Thread: \(Thread.current)")
            DispatchQueue.main.async {
                self.updateAudioTrackButtonVisibility()
            }
        }
    }
    var isProgressViewHidden:Bool = false
    var playNextEpisodeOnComplete:Bool = false
//    var progressBar = ProgressView()
    var player:InstaPlay? = nil
    @StateObject var storeVideoWatchTimeViewModel: StoreVideoWatchViewModel = StoreVideoWatchViewModel()
    
    // MARK: - MultiLanguage Property Setter
    func setMultiLanguage(_ value: Bool) {
           print("setMultiLanguage called with value: \(value) - Thread: \(Thread.current)")
           DispatchQueue.main.async {
               if self.multiLanguage != value {
                   self.multiLanguage = value
               }
           }
       }
    
    //Used for custom handling of player time changed
    func playerPlayTimeChanged(currentTime:TimeInterval,totalTime:TimeInterval)
    {
        
        currentPostion = currentTime
        totalDuration = totalTime
        // if this function is used then the below need to change else there will be conflicts in current and total time label updated
        //BEFORE
        //var playerTitleLabel        : UILabel?  { get { return  titleLabel } }
        //var playerCurrentTimeLabel  : UILabel?  { get { return  currentTimeLabel } }
        //AFTER
        //  var playerTitleLabel        : UILabel?  { get { return  nil } }
        //  var playerCurrentTimeLabel  : UILabel?  { get { return  nil } }
        
        
        //Skip Intro Button Hide Status
        if currentTime > skipStartTimePlayer && currentTime < skipEndtimePlayer
        {
            self.showSkipIntroButton()
        }
        
        if currentTime >= skipEndtimePlayer || currentTime < skipStartTimePlayer
        {
            self.hideShowIntroButton()
        }
        
        print("NextEpisodeStartTime >>>> Running Time -> \(currentTime) data values ->  \(currentTime > nextEpisodeStartTime )   Show Next Episode status -> \(showNextEpisode)")
        
        //Next Episode Button Status
        if nextEpisodeStartTime != 0.0 && currentTime > nextEpisodeStartTime
        {
//            showNextEpisodeButton()
            self.nextEpisodeOutlet.isHidden = false
            
//            if self.isProgressViewHidden == true {
////
////                self.progressBar.isHidden = false
////
//////                self.unWantedButtonWidthConstraint.constant = AppUtilities.selectPropertyForDevice(iPhone: 125, iPad: 200)
////
////                self.watchCreditButton.isHidden = false
////
////                self.progressBar.lineWidth = 4
////
////                self.progressBar.safePercent = 1
////
////                self.progressBar.isTimerPaused = false
////
////                self.progressBar.setProgress(to: 10, withAnimation: true)
//
//                self.isProgressViewHidden = false
//
//            }
        }
        
        if currentTime > totalTime - nextEpisodeStartTime {

                            if playNextEpisodeOnComplete == false

                            {

                                self.nextEpisodeOutlet.isHidden = true

                                player?.pause()

                                playNextEpisodeOnComplete = true
                                print("Enetred If part >> \(currentTime) -> \(totalTime)")

                            }
 }

                    else{
//                        print("Enetred else part >> \(currentTime) -> \(totalTime)")

                        self.nextEpisodeOutlet.isHidden = true

                        self.isProgressViewHidden = true

//                        if self.progressBar.progressTimer != nil {
//
//                            self.progressBar.progressTimer.invalidate()
//
//                        }

                    }

        //Check if live stream
        if totalTime.isNaN == true || totalTime.isZero == true {
            // Custom logic when total duration is nota availible goes here
            currentDurationLabel.isHidden = true
            totalDurationLabel.isHidden = true
            return
        }

        currentDurationLabel.isHidden = false
        totalDurationLabel.isHidden = false
        currentDurationLabel.text = formatSecondsToString(currentTime)
        totalDurationLabel.text = formatSecondsToString(totalTime)
  }

    fileprivate func formatSecondsToString(_ seconds: TimeInterval) -> String {
        if seconds.isNaN
        {
            return ""
        }

        let Min = Int(seconds / 60)
        let Sec = Int(seconds.truncatingRemainder(dividingBy: 60))
        let Hr = Int(Min/60)

        if Hr > 0
        {
            let newMin = Min%60
            let time = String(format: "%d:%02d:%02d",Hr, newMin, Sec)
            return time
        }
        else
        {
            return String(format: "%02d:%02d", Min, Sec)
        }
    }

    var companionAdSlotView: UIView?
    
   // @IBOutlet weak var mpvolumeView: MPVolumeView!
    // var playerAirPlayMPVolumeView: MPVolumeView? {return  nil}
    
    func showAirPlayOverlay() {
        airPlayOverlayView.isHidden     = false
        airPlayImage.tintColor          = UIColor.lightGray
    }
    
    func hideAirPlayOverlay() {
        airPlayOverlayView.isHidden = true
    }
    
    @IBOutlet weak var airPlayOverlayView: UIView!
    
    
    @IBOutlet weak var airPlayImage: UIImageView!
    
    /**
     Called when needs to show cover image
     */
    func showCoverImageView() {
        
    }
    
    var view: UIView!
    
    var customVideoPlayerdelegate: CustomVideoPlayerViewDelegate?
    
    override init(frame: CGRect) {
        // 1. setup any properties here
        
        // 2. call super.init(frame:)
        super.init(frame: frame)
        
        // 3. Setup view from .xib file
        xibSetup()
        self.initUI()
        
    }
    
    required init?(coder aDecoder: NSCoder) {
        // 1. setup any properties here
        
        // 2. call super.init(coder:)
        super.init(coder: aDecoder)
        
        // 3. Setup view from .xib file
        xibSetup()
        
    }
    
    func xibSetup() {
        view = loadViewFromNib()
        
        // use bounds not frame or it'll be offset
        view.frame = bounds
        
        // Make the view stretch with containing view
        view.autoresizingMask = [UIView.AutoresizingMask.flexibleWidth, UIView.AutoresizingMask.flexibleHeight]
        // Adding custom subview on top of our view (over any custom drawing > see note below)
        addSubview(view)
    }
    
    func loadViewFromNib() -> UIView {
        
        let bundle = Bundle(for: type(of: self))
        let nib = UINib(nibName: "DefaultPlayerTheme2", bundle: bundle)
        let view = nib.instantiate(withOwner: self, options: nil)[0] as! UIView
        
        return view
    }
    
    @IBOutlet weak var backbutton: UIButton!

    @IBOutlet weak var skipIntroOutlet: UIButton!
    
    @IBOutlet weak var nextEpisodeOutlet: UIButton!
    
    @IBOutlet weak var logoView: UIImageView!
    
    @IBOutlet weak var playPauseButton: UIButton!
    
    @IBAction func skipIntroAction(_ sender: UIButton) {
        
        customVideoPlayerdelegate?.skipIntro(startPosition: skipStartTimePlayer, endPosition: skipEndtimePlayer)
        
        print("Skip intro delegate -> \(String(describing: customVideoPlayerdelegate))>> Start Time -> \(skipStartTimePlayer) >> End Time -> \(skipEndtimePlayer)")
    }
    
    
    @IBAction func nextEpisodeAction(_ sender: UIButton) {
            
        customVideoPlayerdelegate?.nextEpisode(nextEpisodeStartPosition: nextEpisodeStartTime, nextEpisodeEndPosition: nextEpisodeEndTime)
        
        print("Next Episode delegate -> \(String(describing: customVideoPlayerdelegate)) >> next Episode Start time -> \(nextEpisodeStartTime) >> next Episode End time -> \(nextEpisodeEndTime)")
    }
    
    @IBAction func playPauseButtonAction(_ sender: UIButton) {
        print("Play pause button clicked..!")
    }
    
    @IBOutlet weak var backButtonOutlet: UIImageView!
    @IBAction func playButtonAction(_ sender: UIButton) {
        print("Play button clicked..!")
        playButton.isHidden = false
//        pauseButton.isHidden = false
        
        
    }
    @IBOutlet weak var backWardOutlet: UIImageView!
    @IBOutlet weak var fowardOutlet: UIImageView!
    @IBOutlet weak var muteUnmuteAction: UIButton!
//    @IBAction func pauseButtonAction(_ sender: UIButton) {
//        print("Pause button clicked..!")
//        playButton.isHidden = false
//        pauseButton.isHidden = true
//    }
    @IBOutlet weak var unMuteOutlet: UIImageView!
    weak var delegate: InstaPlayControlViewDelegate?
    
    @IBOutlet weak var pauseButton: UIButton!
    @IBOutlet weak var captionAction: UIButton!
    
    @IBOutlet weak var videoQualityTrackAction: UIButton!
   
    @IBOutlet weak var rewindButton: UIButton!
    
    @IBOutlet weak var forwardButton: UIButton!
    
    @IBOutlet weak var unmuteOutlet: UIButton!
    /// UI Items, More Detail on
    @IBAction func muteUnmuteTapAction(_ sender: UIButton) {
        print("Mute Icon tapped...!")
//        muteUnmuteAction.isHidden = true
//        unmuteOutlet.isHidden = false
    }
    
//    @IBAction func unmuteTapAction(_ sender: UIButton) {
//        print("UnMute Icon tapped...!")
//        unmuteOutlet.alpha = 0.0
//        muteUnmuteAction.isHidden = false
//    }
    @IBAction func rewindButtonAction(_ sender: UIButton) {
        
        
        if currentPostion.isNaN || currentPostion.isZero || totalDuration.isZero || totalDuration.isNaN {return}
        
        let newTime = currentPostion - 10
        
        if newTime > totalDuration { return }
        print("New time -> \(newTime) >> currentPostion -> \(currentPostion) >> total Duration -> \(totalDuration)>> delegate -> \(String(describing: customVideoPlayerdelegate))")
        if(newTime <= 0){
            return
        }
        customVideoPlayerdelegate?.RewindVideo(position: newTime)
    }
    
    @IBAction func forwartranslatedButtonAction(_ sender: Any) {
        if currentPostion.isNaN || currentPostion.isZero || totalDuration.isZero || totalDuration.isNaN {return}
        
        let newTime = currentPostion + 10
        
        if newTime > totalDuration { return }
        print("New time -> \(newTime) >> currentPostion -> \(currentPostion) >> total Duration -> \(totalDuration) >> delegate -> \(String(describing: customVideoPlayerdelegate))")
        customVideoPlayerdelegate?.FastForwardVideo(position: newTime)
    }
    
    @IBAction func hiddenBackAction(_ sender: UIButton) {
        printLog("Hidden Back Button Tapped >>>>")
    }
    
    var forwardSeekButton: UIButton? {get {return forwardButton}}
    
    var rewindSeekButton: UIButton? {get {return rewindButton}}
    
    var playerCaptionTrackButton: UIButton? { get{return
        captionAction} }
    
    var muteButton: UIButton? { get {return muteAudioButton}}
    var playerTitleLabel            : UILabel?  { get {

        return videoTitleLabel
        } }
    var playerCurrentTimeLabel      : UILabel?  { get {return nil} }
    var playerTotalTimeLabel        : UILabel?  { get {return nil} }
    
    var playerPlayButton            : UIButton? { get {return playButton} }
    var playerPauseButton            : UIButton? { get {return pauseButton} }
    var playerFullScreenButton      : UIButton? { get {return fullScreenButton} }
    var playerBackButton            : UIButton? {get {return backbutton}}
    var playerReplayButton          : UIButton? { get { return replayButton} }
    var playerRatioButton           : UIButton? { get {return nil} }
    
    var playerTimeSlider            : UISlider?         { get {return videoDurationSlider} }
    var playerProgressView          : UIProgressView?   { get {return videoProgressView} }
    
    var playerSlowButton            : UIButton? { get {return nil} }
    var playerMirrorButton          : UIButton? { get {return nil} }
    var playerVideoTrackButton      : UIButton? { get {return videoQualityTrackAction} }
    var playerAudioTrackButton: UIButton? {
          get {
              print("playerAudioTrackButton getter called - multiLanguage: \(multiLanguage)")
              // Always return the button, but control visibility through isHidden property
              return audioTrackButton
          }
      }
    
    
    var playerHDSwitchButton        : UIButton? { get { return HDButton }}
    var advertIndicatorView: AdvertIndicatorView? {get {return indicatorView}}

    var getView : UIView { get { return self } }
    
    @IBOutlet weak var muteAudioButton: UIButton!
    //Mask Views
    @IBOutlet weak var topMaskView: UIView!
    @IBOutlet weak var bottomMaskView: UIView!
    
    //MARK:TopView Containers
    @IBOutlet weak var titleViewContainer: UIView!
    
    
    //MARK:Video Title and Close button
    @IBOutlet weak var videoTitleLabel: UILabel!
    
    //   @IBOutlet weak var videoPlayerFunctionContainerView: UIView!
    
    //MARK:Video Duration Labels
    @IBOutlet weak var currentDurationLabel: UILabel!
    
    @IBOutlet weak var totalDurationLabel: UILabel!
    
    //MARK:Video Function Buttons
    @IBOutlet weak var playButton: UIButton!
    
    
    //MARK:Video Progress Bar
    
    @IBOutlet weak var videoDurationSlider: CustomSlider!
    
    @IBOutlet weak var videoProgressView: UIProgressView!
    
    //MARK:Video Settings Buttons
    @IBOutlet weak var closeCaptionButton: UIButton!
    
    
    @IBOutlet weak var replayButton: UIButton!
    
    @IBOutlet weak var fullScreenButton: UIButton!
    @IBOutlet weak var audioTrackButton: UIButton!
    @IBOutlet weak var videoTrackButton: UIButton!
    @IBOutlet weak var HDButton: UIButton!
    
    // @IBOutlet weak var raitoButton: UIButton!
    // @IBOutlet weak var mirrorButton: UIButton!
    // @IBOutlet weak var slowButton: UIButton!
    
    //MARK: Seek View
    
    @IBOutlet weak var seekView: UIView!
    @IBOutlet weak var seekLabel: UILabel!
    @IBOutlet weak var seekBackImage: UIImageView!
    @IBOutlet weak var seekForwardImage: UIImageView!
    @IBOutlet weak var coverImage: UIImageView!
    
    @IBOutlet weak var indicatorView: AdvertIndicatorView!
    //MARK: Indicator View
    var loadingActivityIndicator  = NVActivityIndicatorView(frame:  CGRect(x: 0, y: 0, width: 30, height: 30))
    
    var isFullScreen = false
    
    
    //MARK: Start Delegate functions
    @IBAction func onReplayButtonPressed(_ sender: Any) {
        replayButton.isHidden = false
        
        //Requests player to replay the video
        delegate?.controlViewDidPressOnReplay()
    }
    
    /* Skip Intro Functions */
    public func showSkipIntroButton()
        {
            self.skipIntroOutlet.isHidden = false
        }

        func hideShowIntroButton()
        {
            self.skipIntroOutlet.isHidden = true
        }
    
    /* Next Episode Functions */
    public func showNextEpisodeButton()
    {
        self.nextEpisodeOutlet.isHidden = false
    }
    func hideNextEpisodeButton()
    {
        self.nextEpisodeOutlet.isHidden = true
    }
    
    /**
     Called when UI needs to update, usually when screen orient did change
     
     - parameter isForFullScreen: is fullscreen
     */
    func updateUI(_ isForFullScreen: Bool)
    {
//        isFullScreen = isForFullScreen
//
//        guidelineView?.updateUI(isFullScreen:isForFullScreen)
//
//        if isForFullScreen
//        {
//            //Change current fullscreen button image and make any other UI change for when the player is in Fullscreen mode
//            fullScreenButton.setImage(UIImage(named:"NormalScreen_Icon"), for: .normal)
//        }
//        else
//        {
//            //Change current fullscreen button image and make any other UI change for when the player is in Normal Screen mode
//            fullScreenButton.setImage(UIImage(named:"FullScreen_Icon"), for: .normal)
//        }
    }
    
    /**
     Called when buffering
     */
    func showLoader()
    {
        loadingActivityIndicator.startAnimating()
        playerPlayButton?.isHidden = true
//        playerPauseButton?.isHidden = true
    }
    
    /**
     Called when buffer finished
     */
    func hideLoader()
    {
        loadingActivityIndicator.stopAnimating()
        playerPlayButton?.isHidden = false
//        playerPauseButton?.isHidden = false
    }
    
    /**
     Called when user tapped on player to show player Ui components
     */
    func showPlayerUIComponents(isMediaComplete:Bool)
    {
        if isMediaComplete == true
        {
            topMaskView.alpha    = 0.0
            bottomMaskView.alpha = 0.0
//            pauseButton.alpha = 0.0
        }
        else
        {
            topMaskView.alpha    = 1.0
            bottomMaskView.alpha = 1.0
//            pauseButton.alpha = 1.0
        }
        
    }
    
    /**
     Called when user tapped on player to hide player Ui components
     */
    func hidePlayerUIComponents(isMediaComplete:Bool)
    {
//        topMaskView.alpha    = 0.0
//         bottomMaskView.alpha = 0.0
//        pauseButton.alpha = 0.0
        if isMediaComplete == true
        {
            topMaskView.alpha    = 1.0
            bottomMaskView.alpha = 1.0
//            pauseButton.alpha = 0.0
        }
        else
        {
            topMaskView.alpha    = 0.0
            bottomMaskView.alpha = 0.0
//            pauseButton.alpha = 1.0
        }
    }
    
    /**
     Called when video play did end
     */
    func showPlayToTheEndView()
    {
        print("showPlayToTheEndView Called>>>")
        topMaskView.alpha    = 1.0
        bottomMaskView.alpha = 1.0
        replayButton.isHidden = false
        playButton.isHidden = true
    }
    
    /**
     Called when user slide to seek
     
     - parameter to:    target time
     - parameter isAdd: is slide to right of curent position
     */
    func showSeekToView(_ toSecound:TimeInterval, isAdd: Bool)
    {
        if toSecound.isNaN
        {
            hideSeekToView()
            return
            
        }
        
        let Min = Int(toSecound / 60)
        let Sec = Int(toSecound.truncatingRemainder(dividingBy: 60))
        seekLabel.text    = String(format: "%02d:%02d", Min, Sec)
        seekView.isHidden = false
        
        seekBackImage.isHidden      = true
        seekForwardImage.isHidden   = true
        playerPlayButton?.isHidden  = true
//        playerPauseButton?.isHidden  = true
        //IsAdd = true when the seek position is positive i.e. slider has moved from left to right
        //IsAdd = false when the seek position is negative i.e. slider has moved from right to left
        if isAdd == true{
            seekForwardImage.isHidden   = false
        }
        else
        {
            seekBackImage.isHidden      = false
        }
        
        
        
    }
    /**
     Called when seek info view should hide
     */
    func hideSeekToView()
    {
        seekView.isHidden = true
        seekBackImage.isHidden      = true
        seekForwardImage.isHidden   = true
        playerPlayButton?.isHidden = false
//        playerPauseButton?.isHidden = false
        
    }
    
    /**
     Called when needs to show cover image
     
     - parameter cover: cover url
     */
    func showCoverWithLink(_ cover:String)
    {
        //        if let url = URL(string: cover) {
        //            DispatchQueue.global(qos: .default).async {
        //                 //make sure your image in this url does exist, otherwise unwrap in a if let check
        //                guard let data = try? Data(contentsOf: url) else{
        //                    return
        //                }
        //                DispatchQueue.main.async(execute: {
        //                    self.coverImage.image = UIImage(data: data)
        //                    self.hideLoader()
        //                });
        //            }
        //        }
    }
    
    /**
     Called when needs to hide cover image
     */
    func hideCoverImageView()
    {
        //self.coverImage.isHidden = true
    }
    
    
    func aspectRatioChanged(_ state:PlayerAspectRatio)
    {
        
        
    }
    
    //MARK: End Delegate Functions
    
    
    //MARK: UI Setup
    func initUI()
    {
        let backwardTapGesture = UITapGestureRecognizer(target: self, action: #selector(rewindImageTapAction))
        backWardOutlet.isUserInteractionEnabled = true
        backWardOutlet.addGestureRecognizer(backwardTapGesture)
        
        let forwardTapGesture = UITapGestureRecognizer(target: self, action: #selector(forwardImageTapAction))
        fowardOutlet.isUserInteractionEnabled = true
        fowardOutlet.addGestureRecognizer(forwardTapGesture)
        
        let backButtonTapGesture = UITapGestureRecognizer(target: self, action: #selector(backImageTapAction))
        
        backWardOutlet.isHidden = true
        fowardOutlet.isHidden = true
        print("Default Player theme Init Called")
        //Mask Views
        topMaskView.backgroundColor    = UIColor.black.withAlphaComponent(0.3)
        bottomMaskView.backgroundColor = UIColor.black.withAlphaComponent(0.3)
//        videoDurationSlider.setThumbImage(#imageLiteral(resourceName: "sliderTab"), for: UIControl.State())
        videoDurationSlider.tintColor = UIColor.red
        // FIX: Initialize audio track button visibility based on current multiLanguage value
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                   self.updateAudioTrackButtonVisibility()
               }
//        closeCaptionButton.isHidden = true
//         audioTrackButton?.isHidden = true
        SetupTopMaskView()
        SetupBottomMaskView()
        Setup_LoadingIndicator()
        SetupScreenButton()
        replayButton.isHidden = false
        SetupSeekView()
        self.nextEpisodeOutlet.isHidden = true
        self.skipIntroOutlet.isHidden = true
//        unmuteOutlet.isHidden = true
        //Function to setup indicator width and colors
        indicatorView.setupIndicatorProperty(indicatorWidth: 8.0, indicatorColor: UIColor.blue)
        
        
        let tf = UIFont(name: "HelveticaNeue-Bold", size: 16.0)!
        let stf = UIFont(name: "HelveticaNeue", size: 14.0)!
        
        let builder = GuidelineBuilder(titleFont: tf, titleColor: UIColor.white, subTitleFont: stf, subTitleColor: UIColor.white, sideIndicatorColor: UIColor.red, sideIndicatorWidth: 6.0, title: "+13", subtitle: "Romance Comedy")
        
        guidelineView?.setupUI(builder: builder)
    }
    
    // Add this method to DefaultPlayerTheme2 class to handle button rearrangement
    func updateButtonLayout(hasSubtitles: Bool) {
        DispatchQueue.main.async {
            if hasSubtitles {
                // Normal layout: Back, Speaker, Settings, Subtitles, Audio Track
                self.audioTrackButton?.isHidden = !self.multiLanguage
                // Reset to original position if needed
            } else {
                // When no subtitles: Back, Speaker, Settings, Audio Track
                // Show audio track button in subtitle's position if multiLanguage is true
                self.audioTrackButton?.isHidden = !self.multiLanguage
            }
            
            // Force layout update
            self.setNeedsLayout()
            self.layoutIfNeeded()
        }
    }
    
    
    // Add this method to update audio track button visibility
    // MARK: - Audio Track Button Control
    func updateAudioTrackButtonVisibility() {
           print("updateAudioTrackButtonVisibility called - multiLanguage: \(self.multiLanguage)")
           self.audioTrackButton?.isHidden = !self.multiLanguage
           self.audioTrackButton?.alpha = self.multiLanguage ? 1.0 : 0.0
           self.audioTrackButton?.isUserInteractionEnabled = self.multiLanguage
           
           // Force layout update
           self.setNeedsLayout()
           self.layoutIfNeeded()
           
           print("Audio Track Button - isHidden: \(self.audioTrackButton?.isHidden ?? true), isUserInteractionEnabled: \(self.audioTrackButton?.isUserInteractionEnabled ?? false)")
       }
     
    
    @objc func rewindImageTapAction(_ gesture:UITapGestureRecognizer){
        let newTime = currentPostion - 10
        customVideoPlayerdelegate?.RewindVideo(position: newTime)
    }
   @objc func forwardImageTapAction(_ gesture:UITapGestureRecognizer){
            let newTime = currentPostion + 10
            customVideoPlayerdelegate?.FastForwardVideo(position: newTime)
    }
    
    @objc func backImageTapAction(_ gesture:UITapGestureRecognizer){
            print("backImageTapAction clicked..!")
    }
    
    
    func SetupTopMaskView()
    {
        let fontName = "Helvetica"
        SetupLabel(label: videoTitleLabel,fontName: fontName,fontSize: 16.0,textColor: UIColor.white)
        
    }
    
    
    
    fileprivate func Setup_LoadingIndicator()
    {
        loadingActivityIndicator.color  = UIColor.white
        loadingActivityIndicator.type   = .ballSpinFadeLoader
        view.addSubview(loadingActivityIndicator)
        //
        loadingActivityIndicator.layoutIfNeeded()
        
        //        //Adding constraints so that the loadingActivityIndicator is placed in the center of the view
        loadingActivityIndicator.snp.makeConstraints { (make) in
            make.center.equalTo(view)
        }
        
    }
    
    func SetupScreenButton()
    {
//        SetupButtons(button: fullScreenButton,      backgroundColor: .clear, tintColor: .white)
        SetupButtons(button: replayButton,          backgroundColor: .clear, tintColor: .white)
//        SetupButtons(button: videoTrackButton,      backgroundColor: .clear, tintColor: .white)
         SetupButtons(button: audioTrackButton,      backgroundColor: .clear, tintColor: .white)
//        SetupButtons(button: closeCaptionButton,    backgroundColor: .clear, tintColor: .white)
        // SetupButtons(button: slowButton,            backgroundColor: .clear, tintColor: .white)
        //  SetupButtons(button: raitoButton,           backgroundColor: .clear, tintColor: .white)
        //  SetupButtons(button: mirrorButton,          backgroundColor: .clear, tintColor: .white)
    }
    
    func SetupSeekView()
    {
        seekView.isHidden = true
        seekView.layer.cornerRadius = 5
        seekView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        SetupLabel(label: seekLabel, fontName: "Helvetica", fontSize: 16, textColor: .white)
        seekBackImage.tintColor     = UIColor.white.withAlphaComponent(0.7)
        seekForwardImage.tintColor  = UIColor.white.withAlphaComponent(0.7)
        seekBackImage.isHidden      = true
        seekForwardImage.isHidden   = true
        
    }
    
    func SetupBottomMaskView()
    {
        let fontName = "Helvetica"
        
        SetupLabel(label: currentDurationLabel,fontName: fontName,fontSize: 12.0,textColor: UIColor.white)
        SetupLabel(label: totalDurationLabel,fontName: fontName,fontSize: 12.0,textColor: UIColor.white)
        SetupButtons(button: playButton,backgroundColor: UIColor.clear,tintColor: UIColor.white)
        
        
        
    }
    
    func SetupButtons(button:UIButton,backgroundColor:UIColor, tintColor:UIColor)
    {
        button.backgroundColor = backgroundColor
        button.tintColor       = tintColor
    }
    
    func SetupLabel(label:UILabel,fontName:String,fontSize:CGFloat,textColor:UIColor)
    {
        label.textColor = textColor
        label.font      = UIFont(name:fontName , size: fontSize)
    }
    
    func showGuidelineView(isFromRedyToPlay:Bool)
    {
        guidelineView?.show(isFromReadyToPlay: isFromRedyToPlay)
    }
    
}
