import UIKit
import SnapKit

final class EmptyView: UIView {
    // MARK: - UI Components

    private let containerView: UIView = {
        let view = UIView()
        return view
    }()

    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .themeTextSecondary
        return imageView
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .themeHeadline
        label.textColor = .themeTextPrimary
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let messageLabel: UILabel = {
        let label = UILabel()
        label.font = .themeSubheadline
        label.textColor = .themeTextSecondary
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let actionButton: UIButton = {
        let button = UIButton(type: .system)
        button.titleLabel?.font = .themeHeadline
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .themePrimary
        button.layer.cornerRadius = 8
        button.isHidden = true
        return button
    }()

    // MARK: - Properties

    private var action: (() -> Void)?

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

        addSubview(containerView)
        containerView.addSubview(imageView)
        containerView.addSubview(titleLabel)
        containerView.addSubview(messageLabel)
        containerView.addSubview(actionButton)

        containerView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.leading.greaterThanOrEqualToSuperview().offset(32)
            make.trailing.lessThanOrEqualToSuperview().offset(-32)
        }

        imageView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.centerX.equalToSuperview()
            make.size.equalTo(80)
        }

        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(16)
            make.leading.trailing.equalToSuperview()
        }

        messageLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(8)
            make.leading.trailing.equalToSuperview()
        }

        actionButton.snp.makeConstraints { make in
            make.top.equalTo(messageLabel.snp.bottom).offset(24)
            make.centerX.equalToSuperview()
            make.width.greaterThanOrEqualTo(120)
            make.height.equalTo(44)
            make.bottom.equalToSuperview()
        }

        actionButton.addTarget(self, action: #selector(actionButtonTapped), for: .touchUpInside)
    }

    // MARK: - Actions

    @objc private func actionButtonTapped() {
        action?()
    }

    // MARK: - Public Methods

    func configure(
        image: UIImage? = UIImage(systemName: "tray"),
        title: String? = nil,
        message: String,
        buttonTitle: String? = nil,
        action: (() -> Void)? = nil
    ) {
        imageView.image = image
        titleLabel.text = title
        titleLabel.isHidden = title == nil
        messageLabel.text = message
        self.action = action

        if let buttonTitle = buttonTitle {
            actionButton.setTitle(buttonTitle, for: .normal)
            actionButton.isHidden = false
        } else {
            actionButton.isHidden = true
        }
    }

    // MARK: - Static Methods

    static func show(
        image: UIImage? = UIImage(systemName: "tray"),
        title: String? = nil,
        message: String,
        buttonTitle: String? = nil,
        action: (() -> Void)? = nil,
        in view: UIView
    ) {
        hide(from: view)

        let emptyView = EmptyView()
        emptyView.configure(
            image: image,
            title: title,
            message: message,
            buttonTitle: buttonTitle,
            action: action
        )
        view.addSubview(emptyView)
        emptyView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    static func show(
        message: String,
        action: (() -> Void)? = nil,
        in view: UIView
    ) {
        show(
            image: UIImage(systemName: "tray"),
            title: nil,
            message: message,
            buttonTitle: "Refresh",
            action: action,
            in: view
        )
    }

    static func hide(from view: UIView) {
        view.subviews.compactMap { $0 as? EmptyView }.forEach { $0.removeFromSuperview() }
    }
}
