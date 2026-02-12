import UIKit
import Hero

class SceneDelegate: UIResponder, UIWindowSceneDelegate, UITabBarControllerDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }

        let window = UIWindow(windowScene: windowScene)
        self.window = window

        // Always show splash screen first
        let splashVC = SplashViewController()
        splashVC.onComplete = { [weak self] in
            self?.transitionToApp()
        }
        window.rootViewController = splashVC

        window.makeKeyAndVisible()
    }

    // MARK: - App Routing

    private func transitionToApp() {
        guard let window = window else { return }

        let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")

        let destination: UIViewController
        if isLoggedIn {
            destination = createTabBarController()
        } else {
            let loginVC = LoginViewController()
            loginVC.onLoginSuccess = { [weak self] in
                self?.switchToMainApp()
            }
            destination = loginVC
        }

        window.rootViewController = destination
        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: nil)
    }

    // MARK: - Tab Bar

    func createTabBarController() -> UITabBarController {
        let homeNav = UINavigationController(rootViewController: HomeViewController())
        homeNav.tabBarItem = UITabBarItem(title: "Home", image: UIImage(systemName: "house.fill"), tag: 0)

        let cartNav = UINavigationController(rootViewController: CartViewController())
        cartNav.tabBarItem = UITabBarItem(title: "Cart", image: UIImage(systemName: "cart.fill"), tag: 1)

        let componentsNav = UINavigationController(rootViewController: ComponentsViewController())
        componentsNav.tabBarItem = UITabBarItem(title: "Components", image: UIImage(systemName: "square.grid.2x2.fill"), tag: 2)

        let moreNav = UINavigationController(rootViewController: MoreViewController())
        moreNav.tabBarItem = UITabBarItem(title: "More", image: UIImage(systemName: "ellipsis.circle.fill"), tag: 3)

        // Enable Hero transitions on each navigation controller
        homeNav.hero.isEnabled = true
        homeNav.hero.navigationAnimationType = .fade
        cartNav.hero.isEnabled = true
        cartNav.hero.navigationAnimationType = .fade
        componentsNav.hero.isEnabled = true
        componentsNav.hero.navigationAnimationType = .fade
        moreNav.hero.isEnabled = true
        moreNav.hero.navigationAnimationType = .fade

        let tabBar = UITabBarController()
        tabBar.viewControllers = [homeNav, cartNav, componentsNav, moreNav]
        tabBar.tabBar.tintColor = .brandBlue
        tabBar.tabBar.unselectedItemTintColor = .brandPlaceholder
        tabBar.tabBar.backgroundColor = .white
        tabBar.delegate = self

        return tabBar
    }

    func switchToMainApp() {
        guard let window = window else { return }
        let tabBar = createTabBarController()
        window.rootViewController = tabBar
        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: nil)
    }

    // MARK: - UITabBarControllerDelegate (Tab Bounce)

    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
        guard let tabBarItems = tabBarController.tabBar.items,
              let selectedIndex = tabBarItems.firstIndex(of: viewController.tabBarItem) else { return }

        // Find the tab bar button views (they are subviews of the tab bar, sorted by frame.x)
        let tabBarButtons = tabBarController.tabBar.subviews
            .filter { String(describing: type(of: $0)).contains("TabBarButton") }
            .sorted { $0.frame.origin.x < $1.frame.origin.x }

        guard selectedIndex < tabBarButtons.count else { return }

        // Find the image view inside the tab bar button
        if let imageView = tabBarButtons[selectedIndex].subviews.compactMap({ $0 as? UIImageView }).first {
            imageView.animateBounce(scale: 1.15)
        } else {
            tabBarButtons[selectedIndex].animateBounce(scale: 1.15)
        }
    }
}
