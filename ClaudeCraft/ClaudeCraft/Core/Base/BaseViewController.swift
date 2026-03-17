import UIKit

class BaseViewController: UIViewController {

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        bindViewModel()
    }

    // MARK: - Setup Methods

    /// Subclasses should override to setup UI components
    func setupUI() {
        view.backgroundColor = .systemBackground
    }

    /// Subclasses should override to setup constraints
    func setupConstraints() {
        // Override in subclasses
    }

    /// Subclasses should override to bind view model
    func bindViewModel() {
        // Override in subclasses
    }

    // MARK: - Public Methods

    func showLoading() {
        LoadingView.show(in: view)
    }

    func hideLoading() {
        LoadingView.hide(from: view)
    }

    func showToast(_ message: String) {
        ToastView.show(message: message, in: view)
    }

    func showEmptyView(message: String, action: (() -> Void)? = nil) {
        EmptyView.show(message: message, action: action, in: view)
    }

    func hideEmptyView() {
        EmptyView.hide(from: view)
    }
}
