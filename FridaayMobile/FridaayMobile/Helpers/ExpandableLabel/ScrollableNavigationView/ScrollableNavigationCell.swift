//  ScrollableNavigationCell.swift
//  Ishika

import UIKit
import SnapKit

struct ScrollableNavigationCellStyle {
    struct Underline {
        let color: UIColor
        let width: CGFloat?
        let height: CGFloat
        let animated: Bool
        let animationTime: TimeInterval

        init(color: UIColor,
             width: CGFloat?,
             height: CGFloat,
             animated: Bool,
             animationTime: TimeInterval) {
            self.color = color
            self.width = width
            self.height = height
            self.animated = animated
            self.animationTime = animationTime
        }

        static let topMenuUnderline = Underline(color: .white,
                                                width: 20, height: 0, animated: true, animationTime: 0.3)

        static let seasonTabsUnderline = Underline(color: .white,
                                                   width: nil, height: 4, animated: true, animationTime: 0.3)
    }

    struct MenuText {
        var textFont: LanguageDependable<UIFont>
        var selectedTextFont: LanguageDependable<UIFont>
        var textColor: UIColor
        var paddingInsets: UIEdgeInsets

        init(textFont: LanguageDependable<UIFont> = LanguageDependable(UIFont.appFont(fSize: 16), UIFont.appFont(fSize: 16)),
             selectedTextFont: LanguageDependable<UIFont> = LanguageDependable(UIFont.appBoldFont(fSize: 16), UIFont.appBoldFont(fSize: 16)),
             textColor: UIColor = .white,
             paddingInsets: UIEdgeInsets = UIEdgeInsets(top: 6, left: 0, bottom: 6, right: 0)) {
            self.textFont = textFont
            self.selectedTextFont = selectedTextFont
            self.textColor = textColor
            self.paddingInsets = paddingInsets
        }

        static let seasonsTablet = MenuText(textFont: LanguageDependable(UIFont.appFont(fSize: 16), UIFont.appFont(fSize: 16)),
                                            selectedTextFont: LanguageDependable(UIFont.appBoldFont(fSize: 16), UIFont.appBoldFont(fSize: 16)),
                                            paddingInsets: UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0))
        static let seasonsIPhone = MenuText(textFont: LanguageDependable(UIFont.appFont(fSize: 16), UIFont.appFont(fSize: 16)),
                                            selectedTextFont: LanguageDependable(UIFont.appBoldFont(fSize: 16), UIFont.appBoldFont(fSize: 16)),
                                            paddingInsets: UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0))
    }

    let underline: Underline
    let menuText: MenuText

    let backgroundColor: UIColor

    init(underline: Underline = Underline.topMenuUnderline,
         menuText: MenuText = MenuText(),
         backgroundColor: UIColor = UIColor.clear) {
        self.underline = underline
        self.menuText = menuText
        self.backgroundColor = backgroundColor
    }

    static let seasonsTablet = ScrollableNavigationCellStyle(underline: Underline.seasonTabsUnderline,
                                                             menuText: MenuText.seasonsTablet)
    static let seasonsIPhone = ScrollableNavigationCellStyle(underline: Underline.seasonTabsUnderline,
                                                             menuText: MenuText.seasonsIPhone)

    static var seasonsDefault: ScrollableNavigationCellStyle {
        UIScreen.main.isAnySizeClassCompact ? .seasonsIPhone : .seasonsTablet
    }
}

final class ScrollableNavigationCell: UICollectionViewCell {
    private let menuText = UILabel()
    private let underline = UIView()
    private let dropDownImage = UIImageView()
    private var viewModel: ScrollableNavigationMenuItem?

    var style = ScrollableNavigationCellStyle() {
        didSet {
            setUnderlineStyle()
            setMenuTextStyle()
        }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        configure()
    }

    private func configure() {
        contentView.addSubview(menuText)
        contentView.addSubview(underline)
        contentView.addSubview(dropDownImage)
        dropDownImage.image = UIImage(named: "seasonDownArrow")
        dropDownImage.contentMode = .scaleAspectFit
        configureConstraints()
        setUnderlineStyle()
        setMenuTextStyle()
    }

    private func setUnderlineStyle() {
        guard !style.underline.animated else {
            underline.isHidden = true
            return
        }

        underline.backgroundColor = style.underline.color
        underline.isHidden = viewModel?.isSelected == false
    }

    private func setMenuTextStyle() {
        menuText.font = viewModel?.isSelected == true ? style.menuText.selectedTextFont() : style.menuText.textFont()
        menuText.textColor = style.menuText.textColor
        menuText.textAlignment = .center
        menuText.layoutMargins = UIEdgeInsets.zero
        menuText.applyShaddow()

    }

    private func configureConstraints() {
        translatesAutoresizingMaskIntoConstraints = false
        menuText.translatesAutoresizingMaskIntoConstraints = false
        menuText.pinToCenter(of: contentView)
        underline.translatesAutoresizingMaskIntoConstraints = false
        underline.centerXAnchor.constraint(equalTo: contentView.centerXAnchor).isActive = true
        underline.bottomAnchor.constraint(equalTo: contentView.bottomAnchor).isActive = true
        underline.heightAnchor.constraint(equalToConstant: style.underline.height).isActive = true
        guard let width = style.underline.width else { return }
        underline.widthAnchor.constraint(equalToConstant: width).isActive = true
        
        #if os(iOS)
        dropDownImage.snp.makeConstraints { make in
            make.height.equalTo(15)
            make.width.equalTo(15)
            make.trailing.equalToSuperview().inset(10)
            make.centerY.equalToSuperview()
        }
        #endif

    }

    private func updateStyle() {
        setUnderlineStyle()
        setMenuTextStyle()
    }

    func configure(viewModel: ScrollableNavigationMenuItem) {
        self.viewModel = viewModel
        switch viewModel.menuType {
        case .normal:
            menuText.text = viewModel.title
            self.dropDownImage.isHidden = true
            self.layer.borderWidth = 0.0
            updateStyle()
        case .outline:
            self.dropDownImage.isHidden = false
            menuText.text = viewModel.title
            self.layer.borderWidth = 1.5
            self.layer.cornerRadius = self.frame.size.height / 2
            self.layer.borderColor = UIColor.white.cgColor
        case .dropDown :
            self.layer.borderWidth = 0.0
            self.dropDownImage.isHidden = false
            menuText.text = viewModel.title
        }
    }
    
    func configure(title: String) {
        menuText.text = title
    }

    func clearViewModel() {
        menuText.text = ""
        underline.isHidden = true
        viewModel = nil
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        clearViewModel()
    }
}
