import UIKit
import SnapKit

class BaseView: UIView {

    // MARK: - Initialization

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
        setupConstraints()
    }

    // MARK: - Setup Methods

    /// Subclasses should override to setup UI components
    func setupUI() {
        // Override in subclasses
    }

    /// Subclasses should override to setup constraints
    func setupConstraints() {
        // Override in subclasses
    }
}
