import UIKit
import WebKit
import Lottie

class WebViewController: UIViewController, WKNavigationDelegate {

    private let webView = WKWebView()
    private let spinnerView: LottieAnimationView = {
        let view = LottieAnimationView(name: "loading-spinner")
        view.contentMode = .scaleAspectFit
        view.loopMode = .loop
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isHidden = true
        return view
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "UXCam"
        view.backgroundColor = .white

        setupLayout()
        setupNavigation()
        loadWebsite()
    }

    // MARK: - UXCam Screen Tagging
    // TODO: Add screen tagging
    // override func viewWillAppear(_ animated: Bool) {
    //     super.viewWillAppear(animated)
    //     UXCam.tagScreenName("WebView")
    // }

    // MARK: - Layout

    private func setupLayout() {
        webView.navigationDelegate = self
        webView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(webView)

        view.addSubview(spinnerView)

        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.topAnchor),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            spinnerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            spinnerView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            spinnerView.widthAnchor.constraint(equalToConstant: 60),
            spinnerView.heightAnchor.constraint(equalToConstant: 60)
        ])
    }

    private func setupNavigation() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "square.and.arrow.up"),
            style: .plain,
            target: self,
            action: #selector(shareTapped)
        )
    }

    private func loadWebsite() {
        guard let url = URL(string: "https://uxcam.com") else { return }
        let request = URLRequest(url: url)
        webView.load(request)
    }

    // MARK: - Actions

    @objc private func shareTapped() {
        guard let url = webView.url else { return }

        // MARK: - UXCam Custom Event
        // TODO: Log share action with the current URL
        // UXCam.logEvent("share_tapped", withProperties: ["url": url.absoluteString])

        let activityVC = UIActivityViewController(activityItems: [url], applicationActivities: nil)
        present(activityVC, animated: true)
    }

    // MARK: - WKNavigationDelegate

    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        spinnerView.isHidden = false
        spinnerView.alpha = 1
        spinnerView.play()
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        // MARK: - UXCam Screen Tagging
        // TODO: Optionally update screen name with the page title after load
        // if let pageTitle = webView.title, !pageTitle.isEmpty {
        //     UXCam.tagScreenName("WebView - \(pageTitle)")
        // }

        UIView.animate(withDuration: 0.2, animations: {
            self.spinnerView.alpha = 0
        }, completion: { _ in
            self.spinnerView.isHidden = true
            self.spinnerView.stop()
        })
    }
}
