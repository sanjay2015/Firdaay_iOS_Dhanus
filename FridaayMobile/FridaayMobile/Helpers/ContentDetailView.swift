import SnapKit
import UIKit

final class ContentDetailView: UIView, ViewNibLoadable {
    private enum Constants {
        static let tagListFontSize = SizeDependable<CGFloat>(14, 14, 22)()
        static let separatorColor = UIColor.red
    }
    enum layoutType {
        case center, left
    }
    @IBOutlet private var yearLabel: UILabel!
    @IBOutlet private var ageLabel: UILabel!
    @IBOutlet private var timeLabel: UILabel!
    @IBOutlet private var qualityLabel: UILabel!
    @IBOutlet private var ageBackgroundView: UIView!
    @IBOutlet private var qualityBackgroundView: UIView!
    @IBOutlet private var contentStackView: UIStackView!
    @IBOutlet private var stackViewCenterConstraint: NSLayoutConstraint!
    @IBOutlet private var yearSeparatorImageView: UIImageView!
    @IBOutlet private var ageSeparatorImageView: UIImageView!
    @IBOutlet private var timeSeparatorImageView: UIImageView!
    @IBOutlet private var yearView: UIView!
    @IBOutlet private var ageView: UIView!
    @IBOutlet private var timeView: UIView!
    @IBOutlet private var qualityView: UIView!
    
    private var viewModel: ContentDetailViewModel?
    var layoutStyle: layoutType = .center
    
    func configure(viewModel: ContentDetailViewModel, layoutStyle: layoutType) {
        self.viewModel = viewModel
        self.layoutStyle = layoutStyle
        setupUI()
        yearLabel.text = viewModel.year
        ageLabel.text = viewModel.age
        timeLabel.text = viewModel.time
        qualityLabel.text = viewModel.quality
    }
    
    func setupUI() {
        let detailLabels = [yearLabel, ageLabel, timeLabel, qualityLabel]
        detailLabels.forEach { label in
            label?.textColor = UIColor.white
            label?.font = UIFont.appFont(fSize: 14)
        }
        ageBackgroundView.backgroundColor = Constants.separatorColor.withAlphaComponent(0.25)
        ageBackgroundView.layer.borderWidth = 1.5
        ageBackgroundView.layer.borderColor = Constants.separatorColor.cgColor
        ageBackgroundView.layer.cornerRadius = 3
        qualityBackgroundView.backgroundColor = UIColor.black
        qualityBackgroundView.layer.borderWidth = 1.5
        qualityBackgroundView.layer.borderColor = UIColor.white.cgColor
        qualityBackgroundView.layer.cornerRadius = 3
        
        yearView.isHidden = (viewModel?.year?.isEmpty ?? true)
        yearSeparatorImageView.isHidden = (viewModel?.year?.isEmpty ?? true)
        ageView.isHidden = (viewModel?.age?.isEmpty ?? true)
        ageSeparatorImageView.isHidden = (viewModel?.age?.isEmpty ?? true)
        timeView.isHidden = (viewModel?.time?.isEmpty ?? true)
        timeSeparatorImageView.isHidden = (viewModel?.time?.isEmpty ?? true)
        qualityView.isHidden = (viewModel?.quality?.isEmpty ?? true)

        switch layoutStyle {
        case .center:
            break
        case .left:
            if stackViewCenterConstraint != nil {
                stackViewCenterConstraint.isActive = false
                contentStackView.snp.makeConstraints { make in
                    make.leading.equalToSuperview().offset(0)
                }
            }
        }
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        xibSetup()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        xibSetup()
    }

    // MARK: - ViewNibLoadable

    var contentView: UIView!
}

struct ContentDetailViewModel {
    let year: String?
    let age: String?
    let time: String?
    let quality: String?

    init(year: String?, age: String?, time: String?, quality: String?) {
        self.year = year
        self.age = age
        self.time = time
        self.quality = quality
    }
}
