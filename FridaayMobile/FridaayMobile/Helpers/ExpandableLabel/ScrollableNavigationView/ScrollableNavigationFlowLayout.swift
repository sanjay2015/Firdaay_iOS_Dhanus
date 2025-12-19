//  ScrollableNavigationFlowLayout.swift
//  Ishika
import UIKit

final class ScrollableNavigationUnderlineDecorator: UICollectionReusableView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }

    private func setupView() {
        self.backgroundColor = .black
    }
}

protocol ScrollableNavigationFlowLayoutDelegate: UICollectionViewDelegateFlowLayout { //swiftlint:disable:this class_delegate_protocol
    var selectedCellIndex: Int? { get }
    var cellStyle: ScrollableNavigationCellStyle { get }
}

final class ScrollableNavigationFlowLayout: UICollectionViewFlowLayout {
    private var delegate: ScrollableNavigationFlowLayoutDelegate? {
        guard let delegate = collectionView?.delegate else { return nil }
        guard let delegate = delegate as? ScrollableNavigationFlowLayoutDelegate else {
            assertionFailure("Please ensure that delegate is `ScrollableNavigationFlowLayoutDelegate` type")
            return nil
        }
        return delegate
    }

    private var underlineLayoutAttributes = [UICollectionViewLayoutAttributes]()

    override func shouldInvalidateLayout(forBoundsChange newBounds: CGRect) -> Bool {
        guard let collectionView = collectionView else { return false }
        return !newBounds.size.equalTo(collectionView.bounds.size)
    }

    override var flipsHorizontallyInOppositeLayoutDirection: Bool {
        true
    }

    override func layoutAttributesForElements(in rect: CGRect) -> [UICollectionViewLayoutAttributes]? {
        var attributes = super.layoutAttributesForElements(in: rect) ?? []

        if let selectedIndex = delegate?.selectedCellIndex {
            let underlineAttributes = underlineLayoutAttributes[selectedIndex]
            underlineAttributes.frame.intersects(rect)
            attributes.append(underlineAttributes)
        }

        return attributes.isEmpty ? nil : attributes
    }

    override func prepare() {
        super.prepare()

        underlineLayoutAttributes.removeAll()

        guard let collectionView = collectionView,
        collectionView.numberOfSections == 1,
        collectionView.numberOfItems(inSection: 0) > 0 else { return }

        underlineLayoutAttributes = (0..<collectionView.numberOfItems(inSection: 0))
            .map { index in
                let indexPath = IndexPath(item: index, section: 0)
                let newAttributes = UICollectionViewLayoutAttributes(
                    forSupplementaryViewOfKind: ScrollableNavigationUnderlineDecorator.identifier,
                    with: IndexPath(item: 0, section: 0) // this is purposeful, always should exists one supplementory view for this identifier
                )
                newAttributes.frame = calculateUnderlineFrameForItemWith(indexPath)
                return newAttributes
            }
    }

    override func layoutAttributesForSupplementaryView(ofKind elementKind: String, at indexPath: IndexPath) -> UICollectionViewLayoutAttributes? {
        guard indexPath.item == 0,
              let selectedIndex = delegate?.selectedCellIndex else {
                  return nil
              }
        guard elementKind == ScrollableNavigationUnderlineDecorator.identifier else {
            assertionFailure("Expected `ScrollableNavigationUnderlineDecorator` supplementary view")
            return nil
        }
        let layoutAttributes = underlineLayoutAttributes[selectedIndex]
        assert(layoutAttributes != nil, "Cannot acquire attributes for selected index: \(indexPath.item)")
        return underlineLayoutAttributes[selectedIndex]
    }

    // MARK: - Private

    private func calculateUnderlineFrameForItemWith(_ index: IndexPath) -> CGRect {
        guard let underlineStyle = delegate?.cellStyle.underline,
              let selectedItem = layoutAttributesForItem(at: index) else {
                  return .zero
              }

        let selectedItemFrame = selectedItem.frame
        let cellCenter = selectedItemFrame.minX + selectedItemFrame.width / 2

        let underlineWidth = underlineStyle.width ?? selectedItemFrame.width
        let underlineHeight = underlineStyle.height
        let underlineY = selectedItemFrame.maxY - underlineHeight
        let underlineX = ceil(cellCenter - underlineWidth / 2)

        return CGRect(x: underlineX, y: underlineY, width: underlineWidth, height: underlineHeight)
    }
}
