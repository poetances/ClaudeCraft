import UIKit

final class MainCoordinator: Coordinator {
    // MARK: - Properties

    var childCoordinators: [Coordinator] = []
    var navigationController: UINavigationController
    weak var parentCoordinator: AppCoordinator?

    // MARK: - Initialization

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    // MARK: - Coordinator

    func start() {
        let viewModel = MainViewModel()
        let viewController = MainViewController(viewModel: viewModel)
        viewController.coordinator = self
        navigationController.pushViewController(viewController, animated: false)
    }

    // MARK: - Navigation Methods

    /// Navigate to detail screen
    func showDetail(id: String) {
        // Implement detail navigation
        // let detailVC = DetailViewController()
        // navigationController.pushViewController(detailVC, animated: true)
    }

    /// Present modal screen
    func presentModal() {
        // Implement modal presentation
        // let modalVC = ModalViewController()
        // navigationController.present(modalVC, animated: true)
    }

    /// Handle logout
    func logout() {
        UserDefaultsManager.shared.clearUserData()
        parentCoordinator?.childDidFinish(self)
        // Navigate to login screen
    }
}
