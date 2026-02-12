import UIKit
// TODO: import UXCam

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        configureNavigationBarAppearance()
        configureTabBarAppearance()

        // MARK: - UXCam Initialization
        // WHY HERE: didFinishLaunchingWithOptions is the earliest point after the app process
        // starts. Initializing UXCam here ensures session recording begins before any UI appears,
        // capturing the complete user journey from the first frame.

        // TODO: Step 1 — Opt into schematic recordings (required before start)
        // UXCam.optIntoSchematicRecordings()

        // TODO: Step 2 — Create configuration with your app key
        // let config = UXCamConfiguration(appKey: "<YOUR_APP_KEY>")

        // TODO: Step 3 — Configure SDK options
        // config.enableAutomaticScreenNameTagging = false
        // config.enableAdvancedGestureRecognition = true
        // config.enableCrashHandling = true
        // config.enableIntegrationLogging = true

        // TODO: Step 4 — Configure sensitive screen occlusion at init time
        // let loginOcclusion = UXCamOcclusionSetting(name: "Login", type: .overlay, hideGestures: true)
        // let signUpOcclusion = UXCamOcclusionSetting(name: "SignUp", type: .overlay, hideGestures: true)
        // let checkoutOcclusion = UXCamOcclusionSetting(name: "Checkout", type: .overlay, hideGestures: true)
        // config.occlusions = [loginOcclusion, signUpOcclusion, checkoutOcclusion]

        // TODO: Step 5 — Start UXCam
        // UXCam.start(with: config)

        // MARK: - UXCam User Identity Restoration
        // TODO: Restore user identity for returning users
        // If the user was previously logged in, re-associate their identity with this new session.
        // if UserDefaults.standard.bool(forKey: "isLoggedIn") {
        //     let email = UserDefaults.standard.string(forKey: "userEmail") ?? "unknown"
        //     UXCam.setUserIdentity(email)
        // }

        return true
    }

    private func configureNavigationBarAppearance() {
        let navBarAppearance = UINavigationBarAppearance()
        navBarAppearance.configureWithOpaqueBackground()
        navBarAppearance.backgroundColor = .brandNavy
        navBarAppearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        navBarAppearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        UINavigationBar.appearance().standardAppearance = navBarAppearance
        UINavigationBar.appearance().scrollEdgeAppearance = navBarAppearance
        UINavigationBar.appearance().tintColor = .white
    }

    private func configureTabBarAppearance() {
        let tabBarAppearance = UITabBarAppearance()
        tabBarAppearance.configureWithOpaqueBackground()
        tabBarAppearance.backgroundColor = .white
        UITabBar.appearance().standardAppearance = tabBarAppearance
        UITabBar.appearance().scrollEdgeAppearance = tabBarAppearance
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
    }
}
