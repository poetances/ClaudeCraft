import UIKit

final class AppCoordinator: Coordinator {
    // MARK: - Properties

    var childCoordinators: [Coordinator] = []
    var navigationController: UINavigationController

    private let window: UIWindow
    private var tabBarController: UITabBarController?

    // MARK: - Initialization

    init(window: UIWindow) {
        self.window = window
        self.navigationController = UINavigationController()
        configureNavigationBar()
    }

    // MARK: - Coordinator

    func start() {
        let tabBarController = UITabBarController()
        self.tabBarController = tabBarController

        // Create Main tab
        let mainNavController = UINavigationController()
        configureNavigationBar(for: mainNavController)
        let mainCoordinator = MainCoordinator(navigationController: mainNavController)
        mainCoordinator.parentCoordinator = self
        addChildCoordinator(mainCoordinator)
        mainCoordinator.start()
        mainNavController.tabBarItem = UITabBarItem(
            title: "首页",
            image: UIImage(systemName: "house"),
            selectedImage: UIImage(systemName: "house.fill")
        )

        // Create Mine tab
        let mineNavController = UINavigationController()
        configureNavigationBar(for: mineNavController)
        let mineCoordinator = MineCoordinator(navigationController: mineNavController)
        mineCoordinator.parentCoordinator = self
        addChildCoordinator(mineCoordinator)
        mineCoordinator.start()
        mineNavController.tabBarItem = UITabBarItem(
            title: "我的",
            image: UIImage(systemName: "person"),
            selectedImage: UIImage(systemName: "person.fill")
        )

        // Set view controllers
        tabBarController.viewControllers = [mainNavController, mineNavController]

        window.rootViewController = tabBarController
        window.makeKeyAndVisible()
    }

    // MARK: - Private Methods

    private func configureNavigationBar() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor.themeTextPrimary,
            .font: UIFont.themeHeadline
        ]
        appearance.largeTitleTextAttributes = [
            .foregroundColor: UIColor.themeTextPrimary,
            .font: UIFont.themeLargeTitle
        ]

        navigationController.navigationBar.standardAppearance = appearance
        navigationController.navigationBar.scrollEdgeAppearance = appearance
        navigationController.navigationBar.compactAppearance = appearance
        navigationController.navigationBar.tintColor = .themePrimary
    }

    private func configureNavigationBar(for navController: UINavigationController) {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor.themeTextPrimary,
            .font: UIFont.themeHeadline
        ]
        appearance.largeTitleTextAttributes = [
            .foregroundColor: UIColor.themeTextPrimary,
            .font: UIFont.themeLargeTitle
        ]

        navController.navigationBar.standardAppearance = appearance
        navController.navigationBar.scrollEdgeAppearance = appearance
        navController.navigationBar.compactAppearance = appearance
        navController.navigationBar.tintColor = .themePrimary
    }

    // MARK: - Public Methods

    func childDidFinish(_ child: Coordinator) {
        removeChildCoordinator(child)
    }
}
