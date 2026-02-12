import UIKit

class MoreViewController: UIViewController {

    // MARK: - Data

    private struct Row {
        let title: String
        let icon: String
        let textColor: UIColor
    }

    private struct Section {
        let header: String
        let rows: [Row]
    }

    private let sections: [Section] = [
        Section(header: "Explore", rows: [
            Row(title: "Visit UXCam Website", icon: "safari", textColor: .brandDarkText),
            Row(title: "Custom Actions", icon: "hand.tap", textColor: .brandDarkText)
        ]),
        Section(header: "Account", rows: [
            Row(title: "Profile", icon: "person.circle", textColor: .brandDarkText),
            Row(title: "Order History", icon: "clock", textColor: .brandDarkText),
            Row(title: "Settings", icon: "gear", textColor: .brandDarkText)
        ]),
        Section(header: "Session", rows: [
            Row(title: "Sign Out", icon: "arrow.right.square", textColor: .brandDanger)
        ])
    ]

    // MARK: - UI Elements

    private lazy var tableView: UITableView = {
        let table = UITableView(frame: .zero, style: .insetGrouped)
        table.translatesAutoresizingMaskIntoConstraints = false
        table.dataSource = self
        table.delegate = self
        table.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        return table
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "More"
        view.backgroundColor = .white
        navigationController?.navigationBar.prefersLargeTitles = true
        setupLayout()
    }

    // MARK: - UXCam Screen Tagging
    // TODO: Add screen tagging
    // override func viewWillAppear(_ animated: Bool) {
    //     super.viewWillAppear(animated)
    //     UXCam.tagScreenName("More")
    // }

    // MARK: - Layout

    private func setupLayout() {
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    // MARK: - Helpers

    private func showComingSoonAlert(feature: String) {
        let alert = UIAlertController(
            title: nil,
            message: "\(feature) coming soon",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    private func handleSignOut() {
        // MARK: - UXCam Custom Event
        // TODO: Log sign-out event before clearing user state
        // UXCam.logEvent("sign_out")

        UserDefaults.standard.set(false, forKey: "isLoggedIn")
        print("User signed out")
        let loginVC = LoginViewController()
        loginVC.onLoginSuccess = {
            // After re-login, reset to main app
            guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                  let sceneDelegate = windowScene.delegate as? SceneDelegate else { return }
            sceneDelegate.switchToMainApp()
        }
        // Present login modally full screen
        loginVC.modalPresentationStyle = .fullScreen
        // Present from the root to cover everything
        view.window?.rootViewController?.present(loginVC, animated: true)
    }
}

// MARK: - UITableViewDataSource

extension MoreViewController: UITableViewDataSource {

    func numberOfSections(in tableView: UITableView) -> Int {
        sections.count
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        sections[section].rows.count
    }

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        sections[section].header
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        let row = sections[indexPath.section].rows[indexPath.row]

        var content = cell.defaultContentConfiguration()
        content.text = row.title
        content.textProperties.color = row.textColor
        content.image = UIImage(systemName: row.icon)
        content.imageProperties.tintColor = row.textColor
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator

        return cell
    }
}

// MARK: - UITableViewDelegate

extension MoreViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        switch (indexPath.section, indexPath.row) {
        case (0, 0):
            // MARK: - UXCam Custom Event
            // TODO: Log navigation event
            // UXCam.logEvent("visit_uxcam_website_tapped")

            let webVC = WebViewController()
            navigationController?.pushViewController(webVC, animated: true)
        case (0, 1):
            // MARK: - UXCam Custom Event
            // TODO: Log navigation event
            // UXCam.logEvent("custom_actions_tapped")

            let actionsVC = ActionsViewController()
            navigationController?.pushViewController(actionsVC, animated: true)
        case (1, 0):
            // MARK: - UXCam Custom Event
            // TODO: Log navigation event
            // UXCam.logEvent("profile_tapped")

            showComingSoonAlert(feature: "Profile")
        case (1, 1):
            // MARK: - UXCam Custom Event
            // TODO: Log navigation event
            // UXCam.logEvent("order_history_tapped")

            showComingSoonAlert(feature: "Order history")
        case (1, 2):
            // MARK: - UXCam Custom Event
            // TODO: Log navigation event
            // UXCam.logEvent("settings_tapped")

            showComingSoonAlert(feature: "Settings")
        case (2, 0):
            // MARK: - UXCam Custom Event
            // TODO: Log sign-out tap (distinct from actual sign_out event)
            // UXCam.logEvent("sign_out_tapped")

            handleSignOut()
        default:
            break
        }
    }
}
