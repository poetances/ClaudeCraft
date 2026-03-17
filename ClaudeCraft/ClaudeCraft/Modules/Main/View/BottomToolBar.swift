import UIKit
import SnapKit

final class BottomToolBar: UIView {
    // MARK: - Constants

    private enum Constants {
        static let buttonHeight: CGFloat = 50
        static let imagePadding: CGFloat = 4
        static let separatorHeight: CGFloat = 0.5
    }

    // MARK: - UI Components

    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.distribution = .fillEqually
        stack.alignment = .center
        stack.spacing = 0
        return stack
    }()

    private let separatorView: UIView = {
        let view = UIView()
        view.backgroundColor = .themeSeparator
        return view
    }()

    // MARK: - Properties

    private var buttons: [UIButton] = []
    private var _selectedIndex: Int?

    var onButtonTapped: ((Int) -> Void)?

    var selectedIndex: Int? {
        get { _selectedIndex }
        set {
            _selectedIndex = newValue
            updateButtonStyles()
        }
    }

    // MARK: - Initialization

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    // MARK: - Setup

    private func setupUI() {
        backgroundColor = .themeBackground

        addSubview(separatorView)
        addSubview(stackView)

        separatorView.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
            make.height.equalTo(Constants.separatorHeight)
        }

        stackView.snp.makeConstraints { make in
            make.top.equalTo(separatorView.snp.bottom)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalTo(safeAreaLayoutGuide)
            make.height.equalTo(Constants.buttonHeight)
        }
    }

    // MARK: - Public Methods

    func configure(buttons: [(icon: String, title: String)]) {
        self.buttons.forEach { $0.removeFromSuperview() }
        self.buttons.removeAll()
        _selectedIndex = nil

        for (index, buttonConfig) in buttons.enumerated() {
            let button = createToolBarButton(icon: buttonConfig.icon, title: buttonConfig.title, tag: index)
            stackView.addArrangedSubview(button)
        }
    }

    func setEnabled(_ enabled: Bool, forIndex index: Int) {
        guard index >= 0, index < buttons.count else { return }
        buttons[index].isEnabled = enabled
        buttons[index].alpha = enabled ? 1.0 : 0.5
    }

    func isEnabled(forIndex index: Int) -> Bool {
        guard index >= 0, index < buttons.count else { return false }
        return buttons[index].isEnabled
    }

    // MARK: - Private Methods

    private func createToolBarButton(icon: String, title: String, tag: Int) -> UIButton {
        let button = UIButton(type: .system)
        button.tag = tag

        var config = UIButton.Configuration.plain()
        config.image = UIImage(systemName: icon)
        config.title = title
        config.imagePlacement = .top
        config.imagePadding = Constants.imagePadding

        button.configuration = config
        button.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)

        updateButtonStyle(button, isSelected: false)

        return button
    }

    private func updateButtonStyles() {
        for (index, button) in buttons.enumerated() {
            let isSelected = (index == _selectedIndex)
            updateButtonStyle(button, isSelected: isSelected)
        }
    }

    private func updateButtonStyle(_ button: UIButton, isSelected: Bool) {
        button.configuration?.baseForegroundColor = isSelected ? .themeTextPrimary : .themeTextSecondary
    }

    // MARK: - Actions

    @objc private func buttonTapped(_ sender: UIButton) {
        guard sender.isEnabled else { return }
        selectedIndex = sender.tag
        onButtonTapped?(sender.tag)
    }
}
