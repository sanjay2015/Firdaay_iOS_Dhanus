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
    
    var muteButton: UIButton? {get {return muteAudioButton}}
    //Used for custom handling of player time changed
    func playerPlayTimeChanged(currentTime:TimeInterval,totalTime:TimeInterval)
    {

        // if this function is used then the below need to change else there will be conflicts in current and total time label updated
        //BEFORE
        //var playerTitleLabel        : UILabel?  { get { return  titleLabel } }
        //var playerCurrentTimeLabel  : UILabel?  { get { return  currentTimeLabel } }
        //AFTER
        //  var playerTitleLabel        : UILabel?  { get { return  nil } }
        //  var playerCurrentTimeLabel  : UILabel?  { get { return  nil } }

        //Check if live stream
        if totalTime.isNaN == true || totalTime.isZero == true {
            // Custom logic when total duration is nota availible goes here
            currentDurationLabel.isHidden = true
            totalDurationLabel.isHidden = true
            return
        }

        currentDurationLabel.isHidden = false
        totalDurationLabel.isHidden = false
        currentDurationLabel.text = formatSecondsToString(totalTime)
        totalDurationLabel.text = formatSecondsToString(currentTime)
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

    
    
    weak var delegate: InstaPlayControlViewDelegate?
    
    
    /// UI Items, More Detail on
    
    var playerTitleLabel            : UILabel?  { get {

        return videoTitleLabel
        } }
    var playerCurrentTimeLabel      : UILabel?  { get {return nil} }
    var playerTotalTimeLabel        : UILabel?  { get {return nil} }
    
    var playerPlayButton            : UIButton? { get {return playButton} }
    var playerFullScreenButton      : UIButton? { get {return fullScreenButton} }
    var playerBackButton            : UIButton? {get {return backbutton}}
    var playerReplayButton          : UIButton? { get { return replayButton} }
    var playerRatioButton           : UIButton? { get {return nil} }
    
    var playerTimeSlider            : UISlider?         { get {return videoDurationSlider} }
    var playerProgressView          : UIProgressView?   { get {return videoProgressView} }
    
    var playerSlowButton            : UIButton? { get {return nil} }
    var playerMirrorButton          : UIButton? { get {return nil} }
    var playerVideoTrackButton      : UIButton? { get {return videoTrackButton} }
    var playerAudioTrackButton      : UIButton? { get {return audioTrackButton} }
    var playerCaptionTrackButton    : UIButton? { get {return closeCaptionButton} }
    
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
        replayButton.isHidden = true
        
        //Requests player to replay the video
        delegate?.controlViewDidPressOnReplay()
    }
    
    
    /**
     Called when UI needs to update, usually when screen orient did change
     
     - parameter isForFullScreen: is fullscreen
     */
    func updateUI(_ isForFullScreen: Bool)
    {
        isFullScreen = isForFullScreen
        
        guidelineView?.updateUI(isFullScreen:isForFullScreen)
        
        if isForFullScreen
        {
            //Change current fullscreen button image and make any other UI change for when the player is in Fullscreen mode
            fullScreenButton.setImage(UIImage(named:"NormalScreen_Icon"), for: .normal)
        }
        else
        {
            //Change current fullscreen button image and make any other UI change for when the player is in Normal Screen mode
            fullScreenButton.setImage(UIImage(named:"FullScreen_Icon"), for: .normal)
        }
    }
    
    /**
     Called when buffering
     */
    func showLoader()
    {
        loadingActivityIndicator.startAnimating()
        playerPlayButton?.isHidden = true
    }
    
    /**
     Called when buffer finished
     */
    func hideLoader()
    {
        loadingActivityIndicator.stopAnimating()
        playerPlayButton?.isHidden = false
    }
    
    /**
     Called when user tapped on player to show player Ui components
     */
    func showPlayerUIComponents(isMediaComplete:Bool)
    {
        if isMediaComplete == true
        {
            topMaskView.alpha    = 0.0
            //bottomMaskView.alpha = 0.0
        }
        else
        {
            topMaskView.alpha    = 1.0
            bottomMaskView.alpha = 1.0
        }
        
    }
    
    /**
     Called when user tapped on player to hide player Ui components
     */
    func hidePlayerUIComponents(isMediaComplete:Bool)
    {
        topMaskView.alpha    = 0.0
        // bottomMaskView.alpha = 0.0
    }
    
    /**
     Called when video play did end
     */
    func showPlayToTheEndView()
    {
        replayButton.isHidden = false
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
        print("Init Called")
        //Mask Views
        topMaskView.backgroundColor    = UIColor.black.withAlphaComponent(0.3)
        bottomMaskView.backgroundColor = UIColor.black.withAlphaComponent(0.3)
//        videoDurationSlider.setThumbImage(#imageLiteral(resourceName: "sliderTab"), for: UIControl.State())
        videoDurationSlider.tintColor = UIColor.red
        closeCaptionButton.isHidden = true
        // audioTrackButton?.isHidden = true
        SetupTopMaskView()
        SetupBottomMaskView()
        Setup_LoadingIndicator()
        SetupScreenButton()
        replayButton.isHidden = true
        SetupSeekView()

        //Function to setup indicator width and colors
        indicatorView.setupIndicatorProperty(indicatorWidth: 8.0, indicatorColor: UIColor.blue)
        
        
        let tf = UIFont(name: "HelveticaNeue-Bold", size: 16.0)!
        let stf = UIFont(name: "HelveticaNeue", size: 14.0)!
        
        let builder = GuidelineBuilder(titleFont: tf, titleColor: UIColor.white, subTitleFont: stf, subTitleColor: UIColor.white, sideIndicatorColor: UIColor.red, sideIndicatorWidth: 6.0, title: "+13", subtitle: "Romance Comedy")
        
        guidelineView?.setupUI(builder: builder)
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
        SetupButtons(button: fullScreenButton,      backgroundColor: .clear, tintColor: .white)
        SetupButtons(button: replayButton,          backgroundColor: .clear, tintColor: .white)
        SetupButtons(button: videoTrackButton,      backgroundColor: .clear, tintColor: .white)
        // SetupButtons(button: audioTrackButton,      backgroundColor: .clear, tintColor: .white)
        SetupButtons(button: closeCaptionButton,    backgroundColor: .clear, tintColor: .white)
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
