import UIKit
import SnapKit

final class ToastView: UIView {
    // MARK: - UI Components

    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.8)
        view.layer.cornerRadius = 8
        return view
    }()

    private let messageLabel: UILabel = {
        let label = UILabel()
        label.font = .themeSubheadline
        label.textColor = .white
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    // MARK: - Properties

    private static var toastViews: [ToastView] = []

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
        addSubview(containerView)
        containerView.addSubview(messageLabel)

        containerView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(16)
        }

        messageLabel.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(12)
        }
    }

    // MARK: - Public Methods

    func show(message: String, in view: UIView, duration: TimeInterval = 2.0) {
        messageLabel.text = message

        view.addSubview(self)
        snp.makeConstraints { make in
            make.leading.greaterThanOrEqualToSuperview().offset(32)
            make.trailing.lessThanOrEqualToSuperview().offset(-32)
            make.centerX.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-100)
        }

        alpha = 0
        transform = CGAffineTransform(translationX: 0, y: 20)

        UIView.animate(withDuration: 0.3) {
            self.alpha = 1
            self.transform = .identity
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + duration) { [weak self] in
            self?.dismiss()
        }
    }

    func dismiss() {
        UIView.animate(withDuration: 0.3, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(translationX: 0, y: -20)
        }, completion: { _ in
            self.removeFromSuperview()
            ToastView.toastViews.removeAll { $0 === self }
        })
    }

    // MARK: - Static Methods

    static func show(message: String, in view: UIView, duration: TimeInterval = 2.0) {
        let toast = ToastView()
        toast.show(message: message, in: view, duration: duration)
        toastViews.append(toast)
    }

    static func showSuccess(message: String, in view: UIView) {
        let toast = ToastView()
        toast.containerView.backgroundColor = UIColor.themeSuccess.withAlphaComponent(0.9)
        toast.show(message: message, in: view)
    }

    static func showError(message: String, in view: UIView) {
        let toast = ToastView()
        toast.containerView.backgroundColor = UIColor.themeError.withAlphaComponent(0.9)
        toast.show(message: message, in: view)
    }

    static func hideAll(in view: UIView) {
        view.subviews.compactMap { $0 as? ToastView }.forEach { $0.dismiss() }
    }
}
