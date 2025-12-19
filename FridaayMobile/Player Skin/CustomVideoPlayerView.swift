//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

import Foundation
//  Copyright © 2017 Saranyu Technologies. All rights reserved.
//

import UIKit
import InstaPlaySDK

protocol CustomVideoPlayerViewDelegate {
    func FastForwardVideo(position: TimeInterval)
    func RewindVideo(position: TimeInterval)
    func skipIntro(startPosition: TimeInterval,endPosition: TimeInterval)
    func nextEpisode(nextEpisodeStartPosition: TimeInterval,nextEpisodeEndPosition: TimeInterval)
    func showNavigationBar(show: Bool)
}


class CustomVideoPlayerView: UIView, InstaPlayCustomControlView {
    func showGuidelineView(isFromRedyToPlay: Bool) {
        
    }
    
    var advertIndicatorView: AdvertIndicatorView?
    var muteButton: UIButton? {get {return nil}}
    

    /**
     If the default implementation of displaying current and total time is not enough this function can be used.
     */
    func playerPlayTimeChanged(currentTime: TimeInterval, totalTime: TimeInterval) {
        
        if totalTime.isNaN == true || totalTime.isZero == true {
            currentDurationLabel.isHidden = true
            totalDurationLabel.isHidden = true
            timeDividerView?.isHidden = true
            return
        }


        if currentDurationLabel?.isHidden == true || totalDurationLabel?.isHidden == true || totalDurationLabel.isHidden == true

        {
            currentDurationLabel.isHidden = false
            totalDurationLabel.isHidden = false
            timeDividerView?.isHidden = false

        }

        currentDurationLabel.text = formatSecondsToString(currentTime)
        totalDurationLabel.text = formatSecondsToString(totalTime)
    }

    
    fileprivate func formatSecondsToString(_ seconds: TimeInterval) -> String {
        if seconds.isNaN { return "" }
        
        let Min = Int(seconds / 60)
        let Sec = Int(seconds.truncatingRemainder(dividingBy: 60))
        let Hr = Int(Min/60)
        if Hr > 0 {
            let newMin = Min%60
            let time = String(format: "%d:%02d:%02d", Hr, newMin, Sec)
            return time
        }
        else {
            return String(format: "%02d:%02d", Min, Sec)
        }
    }
    
    static let activityIndicatorFrame = CGRect(x: 0, y: 0, width: 30, height: 30)
    
    // MARK: - Properties
    var playerTitleLabel: UILabel?          { return videoTitleLabel}
    var playerCurrentTimeLabel: UILabel?    { return nil }
    var playerTotalTimeLabel: UILabel?      { return nil }
    var playerPlayButton: UIButton?         { return playButton }
    var playerFullScreenButton: UIButton?   { return fullScreenButton }
    var playerBackButton: UIButton?         { return backButton }
    var playerReplayButton: UIButton?       { return replayButton }
    var playerTimeSlider: UISlider?         { return videoDurationSlider }
    var playerProgressView: UIProgressView? { return videoProgressView }
    var playerVideoTrackButton: UIButton?   { return videoTrackButton }
    var getView: UIView                     { return self }
    var playerAudioTrackButton: UIButton?   { return nil }
    var playerCaptionTrackButton: UIButton? { return nil }
    var playerSlowButton: UIButton?         { return nil }
    var playerMirrorButton: UIButton?       { return nil }
    var playerRatioButton: UIButton?        { return nil }
    var playerHDSwitchButton: UIButton?     { return nil }
    
    // MARK: - InstaPlayCustomControlView Properties
    weak var delegate: InstaPlayControlViewDelegate?
     var customVideoPlayerdelegate: CustomVideoPlayerViewDelegate?
    
    // MARK: - Properties
    fileprivate var view: UIView!
    fileprivate let gradientLayer = CAGradientLayer()
    fileprivate var loadingActivityIndicator = NVActivityIndicatorView(frame: activityIndicatorFrame)
    fileprivate var isFullScreen = false
    let playThumbnailDotImage = "drag_bar"
    let fullsceenImage = "icn_fullscreen_player"
    let font = UIFont.systemFont(ofSize: 13.0)

    // MARK: - IBOutlets
    @IBOutlet weak var topMaskView: UIView!
    @IBOutlet weak var bottomMaskView: UIView!
    @IBOutlet weak var videoTitleLabel: UILabel!
    @IBOutlet weak var currentDurationLabel: UILabel!
    @IBOutlet weak var totalDurationLabel: UILabel!
    @IBOutlet weak var playButton: UIButton!
    @IBOutlet weak var videoDurationSlider: CustomSlider!
    @IBOutlet weak var videoProgressView: UIProgressView!
    @IBOutlet weak var replayButton: UIButton!
    @IBOutlet weak var fullScreenButton: UIButton!
    @IBOutlet weak var seekView: UIView!
    @IBOutlet weak var seekLabel: UILabel!
    @IBOutlet weak var seekBackImage: UIImageView!
    @IBOutlet weak var seekForwardImage: UIImageView!
    @IBOutlet weak var coverImage: UIImageView!
    @IBOutlet weak var castingInfoLabel: UILabel!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var videoTrackButton: UIButton!
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var timeDividerView: UIView!
    
    // MARK: _BActions
    @IBAction func onReplayButtonPressed(_: Any) {
        replayButton.isHidden = true
        delegate?.controlViewDidPressOnReplay()
    }

    // MARK: - Init methods
    override init(frame: CGRect) {
        super.init(frame: frame)

        xibSetup() /// Setup view from .xib file
        initUI()
    }
    
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        view.frame = self.bounds
        //gradientLayer.frame = bottomMaskView.bounds
        gradientLayer.frame = bottomMaskView.layer.bounds
    }

    func xibSetup() {

        view = loadViewFromNib()
        castingInfoLabel.isHidden = true
        activityIndicator.isHidden = true
        view.frame = bounds
        view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        addSubview(view)
        
        //self.layoutSubviews()
        addGradient()
    }

    func addGradient() {
        
        gradientLayer.frame = bottomMaskView.layer.bounds
        let color4 = UIColor.clear
        let color2 = UIColor(red: 0.0, green: 0, blue: 0, alpha: 0.5).cgColor
        let color1 = UIColor(red: 0.0, green: 0, blue: 0, alpha: 0.7).cgColor
        gradientLayer.colors = [color4, color2, color1]
        gradientLayer.locations = [0.0, 0.5, 1.0]
        
        
        
        bottomMaskView.layer.insertSublayer(gradientLayer, at: 0)
        

//        gradientLayer.frame = bottomMaskView.bounds
//        let color1 = UIColor(red: 0.0, green: 0, blue: 0, alpha: 0.7).cgColor
//        let color2 = UIColor(red: 0.0, green: 0, blue: 0, alpha: 0.4).cgColor
//        let color3 = UIColor.clear
//        gradientLayer.colors = [color3, color2, color1]
//        gradientLayer.locations = [0.0, 0.7, 1.0]
//        bottomMaskView.layer.addSublayer(gradientLayer)
    }

    func loadViewFromNib() -> UIView {

        let bundle = Bundle(for: type(of: self))
        let nib = UINib(nibName: "CustomVideoPlayerView", bundle: bundle)
        let view = nib.instantiate(withOwner: self, options: nil)[0] as! UIView
        return view
    }

    func updateUI(_ isForFullScreen: Bool) {
        
        isFullScreen = isForFullScreen

        if isForFullScreen {
            fullScreenButton.setImage(UIImage(named: fullsceenImage), for: .normal)

        } else {
            fullScreenButton.setImage(UIImage(named: fullsceenImage), for: .normal)
        }
    }

    /// Called when buffering
    func showLoader() {
        loadingActivityIndicator.startAnimating()
    }

    /// Called when buffer finished
    func hideLoader() {
        loadingActivityIndicator.stopAnimating()
    }

    /// Called when user tapped on player to show player Ui components
    func showPlayerUIComponents(isMediaComplete: Bool){
        self.layoutSubviews()
        
        topMaskView.alpha = 0.0
        bottomMaskView.alpha = 1.0
        customVideoPlayerdelegate?.showNavigationBar(show: true)
    }

    /// Called when user tapped on player to hide player Ui components
    func hidePlayerUIComponents(isMediaComplete:Bool) {
        topMaskView.alpha = isMediaComplete ? 1.0 : 0.0
        bottomMaskView.alpha = isMediaComplete ? 1.0 : 0.0
        customVideoPlayerdelegate?.showNavigationBar(show: isMediaComplete)
    }

    /// Called when video play did end
    func showPlayToTheEndView() {

    }

    /**
     Called when user slide to seek

     - parameter to:    target time
     - parameter isAdd: is slide to right of curent position
     */
    func showSeekToView(_ toSecound: TimeInterval, isAdd: Bool) {

        let min = Int(toSecound / 60)
        let sec = Int(toSecound.truncatingRemainder(dividingBy: 60))
        seekLabel.text = String(format: "%02d:%02d", min, sec)
        seekView.isHidden = false

        seekBackImage.isHidden = true
        seekForwardImage.isHidden = true

        // IsAdd = true when the seek position is positive i.e. slider has moved from left to right
        // IsAdd = false when the seek position is negative i.e. slider has moved from right to left
        seekForwardImage.isHidden = !isAdd
    }

    /// Called when seek info view should hide
    func hideSeekToView() {

        seekView.isHidden = true
        seekBackImage.isHidden = true
        seekForwardImage.isHidden = true
    }

    /**
     Called when needs to show cover image

     - parameter cover: cover url
     */
    func showCoverWithLink(_ cover: String) {

        if let url = URL(string: cover) {
            DispatchQueue.global(qos: .default).async {
                // make sure your image in this url does exist, otherwise unwrap in a if let check
                guard let data = try? Data(contentsOf: url) else {
                    return
                }
                DispatchQueue.main.async(execute: {
                    self.coverImage.image = UIImage(data: data)
                    self.hideLoader()
                })
            }
        }
    }

    /// Called when needs to hide cover image
    func hideCoverImageView() {
        coverImage.isHidden = true
    }

    func aspectRatioChanged(_ state: PlayerAspectRatio) {
        
    }

    // MARK: UI Setup
    func initUI() {

        print("Custom Video Player Init Called")
        
        let image = UIImage(named: playThumbnailDotImage)
        videoDurationSlider.setThumbImage(image, for: UIControl.State.normal)
        //playerTimeSlider?.setThumbImage(UIImage(named: playThumbnailDotImage),
          //                              for: UIControlState.normal)
        topMaskView.backgroundColor = UIColor.clear
        bottomMaskView.backgroundColor = UIColor.clear
        setupTopMaskView()
        setupBottomMaskView()
        setup_LoadingIndicator()
        setupScreenButton()
        setupCenterReplayButton()
        setupSeekView()
    }

    func setupTopMaskView() {
        setupLabel(label: videoTitleLabel, font: font, textColor: UIColor.white)
    }

    func setupCenterReplayButton() {
        setupButtons(button: replayButton, backgroundColor: .clear, tintColor: .white)
        replayButton.isHidden = true
    }

    fileprivate func setup_LoadingIndicator() {
        loadingActivityIndicator.color = UIColor.white
        loadingActivityIndicator.type = .lineSpinFadeLoader
        view.addSubview(loadingActivityIndicator)

        loadingActivityIndicator.layoutIfNeeded()

        // Adding constraints so that the loadingActivityIndicator is placed in the center of the view
        loadingActivityIndicator.snp.makeConstraints { make in
            make.center.equalTo(view)
        }
    }

    func setupScreenButton() {
        setupButtons(button: fullScreenButton, backgroundColor: .clear,
                     tintColor: .white, isHidden: false)
        setupButtons(button: videoTrackButton, backgroundColor: .clear,
                     tintColor: .white, isHidden: true)
    }

    func setupSeekView() {

        seekView.isHidden = true
        seekView.backgroundColor = UIColor.white.withAlphaComponent(0.5)
        setupLabel(label: seekLabel, font: font, textColor: .black)
        seekBackImage.tintColor = UIColor.white.withAlphaComponent(0.5)
        seekForwardImage.tintColor = UIColor.white.withAlphaComponent(0.5)
        seekBackImage.isHidden = true
        seekForwardImage.isHidden = true
    }

    func setupBottomMaskView() {
        setupLabel(label: currentDurationLabel, font: font, textColor: UIColor.white)
        setupLabel(label: totalDurationLabel, font: font, textColor: UIColor.white)
        setupButtons(button: playButton, backgroundColor: UIColor.clear, tintColor: UIColor.white)
    }

    func setupButtons(button: UIButton, backgroundColor: UIColor, tintColor: UIColor, isHidden: Bool = false) {
        button.backgroundColor = backgroundColor
        button.tintColor = tintColor
        button.isHidden = isHidden
    }

    func setupLabel(label: UILabel, font: UIFont, textColor: UIColor) {
        label.textColor = textColor
        label.font = font
    }

    func showBackButton() {
        backButton.isHidden = false
    }
    
    func showCoverImageView() {
        
    }
}
