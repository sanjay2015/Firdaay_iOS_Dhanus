//  UIView.swift
//  Ishika

import UIKit

@IBDesignable
final class ScrollableNavigationView: UIView, HairlineBindable {

    private let collectionView = UICollectionView(frame: CGRect.zero, collectionViewLayout: UICollectionViewFlowLayout())
    var viewModel: ScrollableNavigationViewModel? {
        didSet {
            viewModel?.configure(collectionView: collectionView)
            backgroundColor = viewModel?.style.backgroundColor
            collectionView.collectionViewLayout.invalidateLayout()
        }
    }

    var observation: NSKeyValueObservation?
    var constraintWidth: NSLayoutConstraint?

    private func configure() {
        addSubview(collectionView)
        translatesAutoresizingMaskIntoConstraints = false
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        collectionView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        collectionView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
        collectionView.allowsMultipleSelection = false
        collectionView.backgroundColor = .red
        setupWidthContraint()
    }

    private func setupWidthContraint() {
        updateWidthConstrain()
        observation = collectionView.observe(\.contentSize, options: [.new, .old]) { [weak self] _, _ in
            guard let self = self else {
                return
            }

            self.updateWidthConstrain()
            //contentSize is updated during scroll. That is why I setup gradient here.
            //In case of any troubles we can inherite from CollectionView and overrride layoutsubviews
            self.viewModel?.setGradient(in: self.collectionView)
        }
    }

    private func updateWidthConstrain() {
        if let constraintWidth = constraintWidth {
            collectionView.removeConstraint(constraintWidth)
            removeConstraint(constraintWidth)
            self.constraintWidth = nil
        }
        let newWidth = collectionView.contentSize.width
        let contentInsets = viewModel?.style.contentInsets ?? .zero
        let contentInsetsWidth = contentInsets.left + contentInsets.right

        if !(viewModel?.style.centerNavBar ?? false) || newWidth == 0 || frame.width < newWidth + contentInsetsWidth {
            constraintWidth = collectionView.widthAnchor.constraint(equalTo: widthAnchor)
        } else {
            constraintWidth = collectionView.widthAnchor.constraint(equalToConstant: newWidth + contentInsetsWidth)
        }
        constraintWidth?.isActive = true
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        configure()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    func apply(style: ScrollableNavigationStyle) {
        viewModel?.apply(style: style, with: collectionView)
        setupWidthContraint()
    }

    func selectFirstIndex() {
        viewModel?.selectFirstIndex(in: collectionView)
    }

    func selectIndex(_ index: Int) {
        if index == 0 {
            // selectFirstIndex(in: collectionView) internally checks
            // if first index is selected and ignores selecting if needed
            selectFirstIndex()
        } else {
            viewModel?.selectIndex(index, in: collectionView)
        }
    }
}
