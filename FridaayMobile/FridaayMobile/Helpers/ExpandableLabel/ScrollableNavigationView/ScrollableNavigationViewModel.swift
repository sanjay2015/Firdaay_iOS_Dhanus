//  ScrollableNavigationViewModel.swift
//  Ishika


import UIKit

enum MenuItemType {
    case normal
    case outline
    case dropDown
}

/// Enum describes source of method invocation
public enum InvocationSource {
    /// Invocation caused by user interaction
    case user
    /// Invocation caused by code. User wasn't directly engaged
    case code
    /// Deep link
    case deepLink
    /// Initial invocation
    case initialInvocation
}

public extension InvocationSource {
    var isInvokedByUser: Bool {
        self == .user
    }
}

struct ScrollableNavigationMenuItem {
    var title: String
    let itemId: String
    var isSelected: Bool = false
    let action: (ScrollableNavigationMenuItem, InvocationSource) -> Void
    var menuType: MenuItemType = .normal

    var shouldResetCarousels: Bool = false
}

struct FadeInBlur {
    let isEnabled: Bool
    let fadeSize: CGFloat
    let fadeSide: FadeInGradientSide

    init(isEnabled: Bool = false, fadeSize: CGFloat = 50, fadeSide: FadeInGradientSide = .bothSides) {
        self.isEnabled = isEnabled
        self.fadeSize = fadeSize
        self.fadeSide = fadeSide
    }

    static let enabled = FadeInBlur(isEnabled: true)
    static let enabledLeftFade = FadeInBlur(isEnabled: true, fadeSide: .leftSide)
    static let disabled = FadeInBlur()
}

struct ScrollableNavigationStyle {
    let height: CGFloat
    var backgroundColor: UIColor
    let interitemSpacing: CGFloat
    let centerNavBar: Bool
    let centerMenuItems: Bool
    let contentInsets: UIEdgeInsets
    let fadeInBlur: FadeInBlur

    init(height: CGFloat = 44,
         backgroundColor: UIColor = .clear,
         interitemSpacing: CGFloat = 24,
         centerNavBar: Bool = true,
         centerMenuItems: Bool = true,
         contentInsets: UIEdgeInsets = .zero,
         fadeInBlur: FadeInBlur = .disabled) {
        self.height = height
        self.backgroundColor = backgroundColor
        self.interitemSpacing = interitemSpacing
        self.centerNavBar = centerNavBar
        self.centerMenuItems = centerMenuItems
        self.contentInsets = contentInsets
        self.fadeInBlur = fadeInBlur
    }

    static let navigationMenuIPhone = ScrollableNavigationStyle(interitemSpacing: 28,
                                                                contentInsets: UIEdgeInsets(top: 0,
                                                                                            left: 28,
                                                                                            bottom: 0,
                                                                                            right: 28))
    static let navigationMenuTablet = ScrollableNavigationStyle(centerNavBar: false, fadeInBlur: .enabled)
    static let navigationMenuTabletLeftSideFade = ScrollableNavigationStyle(centerNavBar: false,
                                                                            contentInsets: UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 24),
                                                                            fadeInBlur: .enabledLeftFade)

    static let seasonsTablet = ScrollableNavigationStyle(height: 40,
                                                         backgroundColor: UIColor.black,
                                                         centerNavBar: false,
                                                         contentInsets: UIEdgeInsets(top: 0, left: 38, bottom: 0, right: 38))

    static let seasonsIPhone = ScrollableNavigationStyle(height: 40,
                                                         backgroundColor: UIColor.black,
                                                         interitemSpacing: 16,
                                                         centerNavBar: false,
                                                         contentInsets: UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16))

    static var seasonsDefault: ScrollableNavigationStyle {
        UIScreen.main.isAnySizeClassCompact ? .seasonsIPhone : .seasonsTablet
    }
}

final class ScrollableNavigationViewModel: NSObject,
                                           UICollectionViewDelegateFlowLayout {
    struct Input {
        let model: [ScrollableNavigationMenuItem]
        var styleForCell: ScrollableNavigationCellStyle
        var styleForNavigation: ScrollableNavigationStyle
        var isModificationRequired: Bool
    }
    
    enum Constant {
        static var MaximumNumberOfItem = 3
        static var gapForDropDown = 55.0
        static var gapForOutline = 60.0
        
    }
    
    var maxItems = 0
    var input: Input
    var model: [ScrollableNavigationMenuItem]
    var mockModel: [ScrollableNavigationMenuItem]
    var styleForCell: ScrollableNavigationCellStyle
    var style: ScrollableNavigationStyle
    var selectedCellIndex: Int? {
        didSet {
            
            if input.isModificationRequired && mockModel.count > Constant.MaximumNumberOfItem {
                // home page case
                maxItems = 2
                var currentItem = mockModel[(selectedCellIndex ?? 0)]
                currentItem.menuType = .dropDown
                model.removeAll()
                guard var lastItem = mockModel.last else { return }
                lastItem.menuType = .outline
                lastItem.title = "All Genres"
                model.append(contentsOf: [currentItem])
                model.append(contentsOf: [lastItem])
                self.collectionView?.reloadData()
            } else {
                // Series Detail Case
                var updatedIndices = Set<Int>()
                if let lastSelectedCellIndex = oldValue {
                    model[lastSelectedCellIndex].isSelected = false
                    updatedIndices.insert(lastSelectedCellIndex)
                }
                if let selectedCellIndex = selectedCellIndex {
                    model[selectedCellIndex].isSelected = true
                    updatedIndices.insert(selectedCellIndex)
                }
                updatedIndices.forEach { index in
                    let cell = collectionView?.cellForItem(at: IndexPath(item: index, section: 0)) as? ScrollableNavigationCell
                    let item = model[index]
                    cell?.configure(viewModel: item)
                    //cell?.set(accessibilityIdentificator: .segmentItem, "\(index):\(item.isSelected)")
                }

            }
        }
    }
    weak var collectionView: UICollectionView?
    internal var gradientLayer: CAGradientLayer?

    init(input: Input) {
        self.model = input.model
        mockModel = input.model
        if !mockModel.isEmpty {
            mockModel.removeFirst()
        }
        self.input = input
        self.styleForCell = input.styleForCell
        self.style = input.styleForNavigation
    }

    static let empty = ScrollableNavigationViewModel(input: .init(model: [], styleForCell: .seasonsDefault, styleForNavigation: .seasonsDefault, isModificationRequired: false))
}

extension ScrollableNavigationViewModel: UICollectionViewDelegate, UICollectionViewDataSource {
    public func configure(collectionView: UICollectionView) {
        self.collectionView = collectionView
        setHomeViewIfRequired()
        //Set Layout
        let flowLayout = ScrollableNavigationFlowLayout()
        flowLayout.scrollDirection = .horizontal

        if #available(iOS 14.0, *) {
            //Without that there is strange animation during selecting next element
            flowLayout.estimatedItemSize = CGSize(width: 10, height: style.height)
            flowLayout.itemSize = CGSize(width: 10, height: style.height)
        }

        collectionView.register(ScrollableNavigationCell.self, forCellWithReuseIdentifier: ScrollableNavigationCell.identifier)
        collectionView.register(ScrollableNavigationUnderlineDecorator.self,
                                forSupplementaryViewOfKind: ScrollableNavigationUnderlineDecorator.identifier,
                                withReuseIdentifier: ScrollableNavigationUnderlineDecorator.identifier)
        collectionView.collectionViewLayout = flowLayout
        collectionView.delegate = self
        collectionView.dataSource = self
        //collectionView.setSemanticContentAttributeBasedOnLanguage()
        collectionView.heightAnchor.constraint(equalToConstant: style.height).isActive = true
        collectionView.bounces = false

        apply(style: style, with: collectionView)

        //Set Accessiblity
        //collectionView.set(accessibilityIdentificator: .segmentItem)

        if !model.isEmpty && !self.input.isModificationRequired {
            let indexPath = IndexPath(item: 0, section: 0)
            didSelectItemAt(indexPath, in: collectionView, invocationSource: .initialInvocation)
        }
    }
    
    func setHomeViewIfRequired() {
        if self.input.isModificationRequired && mockModel.count > Constant.MaximumNumberOfItem {
            self.model.removeFirst()
            if self.model.count > 2 {
                maxItems = Constant.MaximumNumberOfItem + 1
            } else {
                maxItems = model.count + 1
            }
        }
    }

    func apply(style: ScrollableNavigationStyle, with collectionView: UICollectionView) {
        guard let flowLayout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout else {
            return
        }
        self.style = style
        flowLayout.minimumInteritemSpacing = style.interitemSpacing
        flowLayout.minimumLineSpacing = style.interitemSpacing
        collectionView.backgroundColor = .clear
        collectionView.contentInset = style.contentInsets
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
    }

    func selectFirstIndex(in collectionView: UICollectionView) {
        guard !model.isEmpty,
              selectedCellIndex != 0 else {
            return
        }

        let index = IndexPath(item: 0, section: 0)
        didSelectItemAt(index, in: collectionView, invocationSource: .code)
    }

    func selectIndex(_ index: Int, in collectionView: UICollectionView) {
        let indexPath = IndexPath(item: index - 1, section: 0)
        didSelectItemAt(indexPath, in: collectionView, animated: false, invocationSource: .code)
    }

    private func didSelectItemAt(_ indexPath: IndexPath, in collectionView: UICollectionView, animated: Bool = false, invocationSource: InvocationSource) {
        guard !model.isEmpty else {
            return
        }
        guard !input.isModificationRequired else {
            let item = self.mockModel[indexPath.item]
            item.action(item, invocationSource)
            selectedCellIndex = indexPath.item
            return
        }
        selectedCellIndex = indexPath.item
        let context = UICollectionViewFlowLayoutInvalidationContext()
        context.invalidateSupplementaryElements(ofKind: ScrollableNavigationUnderlineDecorator.identifier,
                                                at: [IndexPath(item: 0, section: 0)])
        let layoutBlock = { [weak self] in
            collectionView.collectionViewLayout.invalidateLayout(with: context)
            collectionView.layoutIfNeeded()
            if #available(iOS 13.0, *) {
                if self?.style.centerMenuItems ?? false {
                    collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: false)
                }
            }
        }

        if animated {
            UIView.animate(withDuration: styleForCell.underline.animationTime) { layoutBlock() }
        } else {
            layoutBlock()
        }

        let item = self.model[indexPath.item]
        item.action(item, invocationSource)
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        ((self.input.isModificationRequired && mockModel.count > Constant.MaximumNumberOfItem) ? maxItems : model.count)
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: ScrollableNavigationCell = collectionView.dequeueReusableCell(for: indexPath)
        if indexPath.row == maxItems - 1 && input.isModificationRequired {
            // last cell
            guard let currentItem = model.last else { return cell }
            cell.configure(viewModel: currentItem)
        } else {
            let item = model[indexPath.item]
           // cell.style = styleForCell
            cell.configure(viewModel: item)
            
        }
        //cell.setSemanticContentAttributeBasedOnLanguage()
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        let item = model[indexPath.item]
        //cell.set(accessibilityIdentificator: .segmentItem, "\(indexPath.item):\(item.isSelected)")
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        var item = ""
        var currentModel = model[indexPath.item]
        if indexPath.row == maxItems - 1 && input.isModificationRequired {
            item = model.last?.title ?? ""
            if let lastModel = model.last {
                currentModel = lastModel
            }
        } else {
             item = model[indexPath.item].title
        }
        let cellLabel = UILabel()
        cellLabel.text = item
        //Calculating only bold, as with smaller we are geting strange movement after selection
        cellLabel.font = styleForCell.menuText.selectedTextFont()
        cellLabel.textColor = styleForCell.menuText.textColor
        cellLabel.sizeToFit()
        let newSize = cellLabel.frame.size
        let height: CGFloat = style.height - styleForCell.menuText.paddingInsets.bottom - styleForCell.menuText.paddingInsets.top
        switch currentModel.menuType {
        case .dropDown:
            return CGSize(width: newSize.width + Constant.gapForDropDown, height: height)
        case .outline:
            return CGSize(width: newSize.width + Constant.gapForOutline, height: height)
        case .normal:
            return CGSize(width: newSize.width, height: height)
        }
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.row == maxItems - 1 && input.isModificationRequired {
            guard let currentItem = model.last else { return }
            print(currentItem.menuType)
            currentItem.action(currentItem, .user)
        } else {
            if input.isModificationRequired {
                let currentItem = model[indexPath.row]
                switch currentItem.menuType {
                case .dropDown, .outline:
                    currentItem.action(currentItem, .user)
                case .normal:
                    didSelectItemAt(indexPath, in: collectionView, animated: true, invocationSource: .user)
                }
            } else {
                didSelectItemAt(indexPath, in: collectionView, animated: true, invocationSource: .user)
            }
            
        }
    }

    func collectionView(_ collectionView: UICollectionView,
                        viewForSupplementaryElementOfKind kind: String,
                        at indexPath: IndexPath) -> UICollectionReusableView {
        let supplementaryView: ScrollableNavigationUnderlineDecorator
        supplementaryView = collectionView.dequeueReusableSupplementaryView(ofKind: ScrollableNavigationUnderlineDecorator.identifier,
                                                                            for: indexPath)
        
        supplementaryView.backgroundColor = styleForCell.underline.color
        return supplementaryView
    }
}

extension ScrollableNavigationViewModel: ScrollableNavigationFlowLayoutDelegate {
    var cellStyle: ScrollableNavigationCellStyle {
        styleForCell
    }
}
