import UIKit
import IQKeyboardManagerSwift

final class AppConfig {
    // MARK: - Singleton

    static let shared = AppConfig()

    // MARK: - Properties

    private(set) var isDebugMode: Bool = false

    // MARK: - Initialization

    private init() {
        #if DEBUG
        isDebugMode = true
        #endif
    }

    // MARK: - Configuration

    func configure() {
        configureAppearance()
        configureThirdPartyLibs()
    }

    // MARK: - Private Methods

    private func configureAppearance() {
        // Configure global appearance
        UIView.appearance().tintColor = .themePrimary
    }

    private func configureThirdPartyLibs() {
        // Configure IQKeyboardManager
        IQKeyboardManager.shared.isEnabled = true
    }
}
