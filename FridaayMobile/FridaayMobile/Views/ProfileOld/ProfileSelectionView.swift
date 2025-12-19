import UIKit

final class ProfileSelectionView: UIView {
    enum Constants {
        static let spacing: CGFloat = 40
    }
    private var viewModel: ProfileSelectionViewModel?
    private let mainStackView = UIStackView()
    private let firstLineToolbar = Toolbar()
    private let secondLineToolbar = Toolbar()
    private let thirdLineToolbar = Toolbar()

    func configure(viewModel: ProfileSelectionViewModel?) {
        guard let newViewModel = viewModel else {
            clearViewModel()
            return
        }
        self.viewModel = newViewModel
        firstLineToolbar.apply(style: newViewModel.style, configureForProfile: true)
        secondLineToolbar.apply(style: newViewModel.style, configureForProfile: true)
        thirdLineToolbar.apply(style: newViewModel.style, configureForProfile: true)
        firstLineToolbar.items = newViewModel.firstLineItems
        secondLineToolbar.items = newViewModel.secondLineItems
        thirdLineToolbar.items = newViewModel.thirdLineItems
    }

    func clearViewModel() {
        viewModel = nil
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupUI()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    private func setupUI() {
        addSubview(mainStackView)
        backgroundColor = .clear
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        firstLineToolbar.translatesAutoresizingMaskIntoConstraints = false
        secondLineToolbar.translatesAutoresizingMaskIntoConstraints = false
        thirdLineToolbar.translatesAutoresizingMaskIntoConstraints = false

        mainStackView.pinEdges(to: self)
        mainStackView.addArrangedSubview(firstLineToolbar)
        mainStackView.addArrangedSubview(secondLineToolbar)
        mainStackView.addArrangedSubview(thirdLineToolbar)
        mainStackView.axis = .vertical
        mainStackView.isLayoutMarginsRelativeArrangement = true
        mainStackView.alignment = .center
        mainStackView.spacing = Constants.spacing
    }

    override var preferredFocusEnvironments: [UIFocusEnvironment] {
        if let index = getActiveProfileIndex() {
            return [firstLineToolbar.arrangedSubviews[index]]
        }
        return []
    }

    private func getActiveProfileIndex() -> Int? {
        viewModel?.firstLineItems.firstIndex { $0.isActive }
    }
}
