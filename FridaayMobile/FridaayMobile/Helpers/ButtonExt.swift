//
//  ButtonExt.swift

import UIKit


class CustomButton: UIButton {
    
    override var isEnabled: Bool{
        didSet{
            if isEnabled{
                self.backgroundColor = .rgba(r: 210, g: 40, b: 39, a: 1)
                self.layer.cornerRadius = 5
                self.layer.borderWidth = 0
            }else{
                self.backgroundColor = .rgba(r: 0, g: 0, b: 0, a: 1)
                self.layer.cornerRadius = 5
                self.layer.borderWidth = 0.5
                self.layer.borderColor = UIColor.rgba(r: 51, g:51, b:51, a: 1).cgColor
            }
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.noAutoConst()
        self.backgroundColor = .rgba(r: 210, g: 40, b: 39, a: 1)
        self.layer.cornerRadius = 5
        self.layer.borderWidth = 0
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    
    func setAttrTitle(title: String, color: UIColor = .white, fontSize: Float = 16, bold: Bool = false){
        
        let attrText = NSMutableAttributedString(string: "\(title)", attributes: [NSAttributedString.Key.font: (bold ? UIFont.appBoldFont(fSize: fontSize) : UIFont.appFont(fSize: fontSize)), NSAttributedString.Key.foregroundColor: color])
        
        self.setAttributedTitle(attrText, for: .normal)
        
    }
    
}

class IconButton: UIButton {
    
    let lblTitle = Label()
    let icon = ImageView(image: #imageLiteral(resourceName: "add_profile"))
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.noAutoConst()
        self.addSubview(icon)
        self.addSubview(lblTitle)
        icon.contentMode = .scaleAspectFit
        lblTitle.font = .appBoldFont(fSize: 13)
        lblTitle.textAlignment = .center
        lblTitle.textColor = .white
        setupViews()
        
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupViews(){
        icon.addCenterAnchor(centerX: self.centerXAnchor, centerY: nil, top: self.topAnchor, 0, bottom: nil, nil, w: 32, h: 32)
        lblTitle.addCenterAnchor(centerX: self.centerXAnchor, centerY: nil, top: icon.bottomAnchor, 5, bottom: nil, nil, w: 100, h: 12)
    }
    
    
}


class IconButtonHorizontal: UIButton {
    
    let lblTitle = Label()
    let icon = ImageView(image: #imageLiteral(resourceName: "add_profile"))
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.noAutoConst()
        self.addSubview(icon)
        self.addSubview(lblTitle)
        icon.contentMode = .scaleAspectFit
        lblTitle.font = .appBoldFont(fSize: 14)
        lblTitle.textAlignment = .center
        lblTitle.textColor = .black
        setupViews()
        self.layer.cornerRadius = 5
        self.layer.backgroundColor = UIColor.white.cgColor
        
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupViews(){
        
        icon.centerYAnchor.constraint(equalTo: self.centerYAnchor).isActive = true
        icon.centerXAnchor.constraint(equalTo: self.centerXAnchor, constant: -30).isActive = true
        icon.widthAnchor.constraint(equalToConstant: 32).isActive = true
        icon.heightAnchor.constraint(equalToConstant: 32).isActive = true
        lblTitle.centerYAnchor.constraint(equalTo: self.centerYAnchor).isActive = true
        lblTitle.leadingAnchor.constraint(equalTo: icon.trailingAnchor, constant: 12).isActive = true
        lblTitle.heightAnchor.constraint(equalToConstant: 30).isActive = true
    }
    
    
}

extension UIControl.State {
    static var allStates: [UIControl.State] = [.normal, .disabled, .focused, .highlighted, .normal, .selected]
}

extension UIButton: StyleApplicable {
    public func apply(style: ButtonStyle) {
        if !style.backgroundColors.isEmpty {
            UIButton.State.allStates.forEach { state in
                if let color = style.backgroundColors[state] ?? backgroundColor {
                    setBackgroundImage(UIImage(color: (color)), for: state)
                }
            }
        }
        
        layer.cornerRadius = style.cornerRadius ?? layer.cornerRadius
        layer.borderWidth = style.borderWidth ?? layer.borderWidth
        layer.borderColor = style.borderColor?.cgColor ?? layer.borderColor
        
        let textColor = style.titleColor ?? titleColor(for: .normal)
        UIButton.State.allStates.forEach { state in
            let stateColor = style.titleColors[state] ?? textColor
            setTitleColor(stateColor, for: state)
        }
        setTitleColor(textColor, for: .normal)
        
        titleLabel?.font = style.font ?? titleLabel?.font
        
        clipsToBounds = style.clipsToBounds ?? clipsToBounds
    }
    
    func imgButton(title: String, imgName: UIImage, size:(w: Int,h:Int), fontSize: Int){
        let textAttachment = NSTextAttachment()
        textAttachment.image = imgName
        textAttachment.bounds = CGRect(x: 0, y: -2, width: size.w, height: size.h)
        
        let font =  UIFont(name: "RobotoCondensed-Regular", size: CGFloat(fontSize))!
        
        let attrubutedText = NSMutableAttributedString(string:title, attributes: [NSAttributedString.Key.font: font])
        attrubutedText.append(NSAttributedString(attachment: textAttachment))
        self.setAttributedTitle(attrubutedText, for: .normal)
    }
    
    public func centerTextAndImage(isRTL: Bool, spacing: CGFloat, contentHorizontalPadding: CGFloat = 0) {
        let insetAmount = spacing / 2
        if isRTL {
            imageEdgeInsets = UIEdgeInsets(top: 0, left: insetAmount, bottom: 0, right: -insetAmount)
            titleEdgeInsets = UIEdgeInsets(top: 0, left: -insetAmount, bottom: 0, right: insetAmount)
        } else {
            imageEdgeInsets = UIEdgeInsets(top: 0, left: -insetAmount, bottom: 0, right: insetAmount)
            titleEdgeInsets = UIEdgeInsets(top: 0, left: insetAmount, bottom: 0, right: -insetAmount)
        }
        contentEdgeInsets = UIEdgeInsets(top: 0, left: contentHorizontalPadding + insetAmount, bottom: 0, right: contentHorizontalPadding + insetAmount)
    }
    
    func moveTitle(horizontal hOffset: CGFloat, vertical vOffset: CGFloat) {
        titleEdgeInsets.left += hOffset
        titleEdgeInsets.top += vOffset
    }
    
}

public struct ButtonStyle: AnyStyle {
    public let backgroundColors: [UIControl.State: UIColor]

    public let cornerRadius: CGFloat?
    public let borderWidth: CGFloat?
    public let borderColor: UIColor?

    public var titleColor: UIColor? { titleColors[.normal] }
    public let titleColors: [UIControl.State: UIColor]
    public let font: UIFont?

    public let clipsToBounds: Bool?

    private let allStates = [UIControl.State.normal, .disabled, .focused, .highlighted, .normal, .selected]

    public init(
        backgroundColor: UIColor? = nil,
        backgroundColors: [UIControl.State: UIColor] = [:],
        cornerRadius: CGFloat? = nil,
        borderWidth: CGFloat? = nil,
        borderColor: UIColor? = nil,
        titleColor: UIColor? = nil,
        titleColors: [UIControl.State: UIColor]? = nil,
        font: UIFont? = nil,
        clipsToBounds: Bool? = nil
    ) {
        if let backgroundColor = backgroundColor {
            self.backgroundColors = backgroundColors.merging([.normal: backgroundColor]) { _, new in new }
        } else {
            self.backgroundColors = backgroundColors
        }

        self.cornerRadius = cornerRadius
        self.clipsToBounds = cornerRadius != nil ? true : clipsToBounds
        self.borderWidth = borderWidth
        self.borderColor = borderColor

        self.font = font
        self.titleColors = titleColors ?? titleColor?.mapped(to: .normal) ?? [:]
    }

}

extension UIControl.State: Hashable { }

extension UIColor {
    func mapped(to state: UIControl.State) -> [UIControl.State: UIColor] {
        let allStates = [UIControl.State.normal, .disabled, .focused, .highlighted, .normal, .selected]
        return allStates.reduce(into: [UIControl.State: UIColor]()) { $0[$1] = self }
    }
}
