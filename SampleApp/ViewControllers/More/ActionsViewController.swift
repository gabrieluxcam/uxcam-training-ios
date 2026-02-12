// =============================================================
// TRAINING NOTE: Each button action below is a placeholder.
// During the UXCam training session, we will add custom event
// tracking calls here, for example:
//
//   UXCam.logEvent("subscribe_newsletter")
//   UXCam.logEvent("rate_app", withProperties: ["rating": 5])
//
// =============================================================

import UIKit

class ActionsViewController: UIViewController {

    // MARK: - Button Definitions

    private struct ButtonDefinition {
        let title: String
        let style: ButtonStyle
        let icon: String
    }

    private enum ButtonStyle {
        case primary
        case secondary
    }

    private let buttonDefinitions: [ButtonDefinition] = [
        ButtonDefinition(title: "Subscribe to Newsletter", style: .primary, icon: "envelope.fill"),
        ButtonDefinition(title: "Rate This App", style: .secondary, icon: "star.fill"),
        ButtonDefinition(title: "Share with Friends", style: .primary, icon: "square.and.arrow.up"),
        ButtonDefinition(title: "Request a Demo", style: .primary, icon: "calendar"),
        ButtonDefinition(title: "Contact Support", style: .secondary, icon: "message.fill"),
        ButtonDefinition(title: "Download Report", style: .secondary, icon: "arrow.down.doc.fill"),
        ButtonDefinition(title: "Apply Discount Code", style: .primary, icon: "tag.fill"),
        ButtonDefinition(title: "Toggle Dark Mode", style: .secondary, icon: "moon.fill")
    ]

    private var actionButtons: [UIButton] = []

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Custom Actions"
        view.backgroundColor = .white
        setupLayout()
    }

    // MARK: - UXCam Screen Tagging
    // TODO: Add screen tagging
    // override func viewWillAppear(_ animated: Bool) {
    //     super.viewWillAppear(animated)
    //     UXCam.tagScreenName("CustomActions")
    // }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // Stagger button entrance
        for (index, button) in actionButtons.enumerated() {
            button.animateEntrance(delay: Double(index) * AnimationConstants.staggerDelay)
        }
    }

    // MARK: - Layout

    private func setupLayout() {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 12
        stackView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(stackView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            stackView.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -20),
            stackView.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -40)
        ])

        // Description label
        let descriptionLabel = UILabel()
        descriptionLabel.text = "These buttons are wired up to custom events. Tap them to trigger analytics events in UXCam."
        descriptionLabel.font = .systemFont(ofSize: 16)
        descriptionLabel.textColor = .brandMutedText
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        stackView.addArrangedSubview(descriptionLabel)
        stackView.setCustomSpacing(8, after: descriptionLabel)

        // Buttons
        for definition in buttonDefinitions {
            let icon = UIImage(systemName: definition.icon)
            let button: UIButton
            switch definition.style {
            case .primary:
                button = UIHelpers.makePrimaryButton(title: definition.title, icon: icon)
            case .secondary:
                button = UIHelpers.makeSecondaryButton(title: definition.title, icon: icon)
            }
            button.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)

            // Prepare for entrance animation
            button.alpha = 0
            button.transform = CGAffineTransform(translationX: 0, y: 20)

            stackView.addArrangedSubview(button)
            actionButtons.append(button)
        }
    }

    // MARK: - Actions

    @objc private func buttonTapped(_ sender: UIButton) {
        guard let title = sender.currentTitle else { return }
        print("Action triggered: \(title)")

        // MARK: - UXCam Custom Event
        // WHY HERE: Convert button title to snake_case for consistent event naming.
        // e.g., "Subscribe to Newsletter" → "subscribe_to_newsletter"
        // This lets you add new buttons without writing new event code.
        // TODO: Log dynamic event from button title
        // let eventName = title
        //     .lowercased()
        //     .replacingOccurrences(of: " ", with: "_")
        // UXCam.logEvent(eventName)

        showToast(message: "\(title) triggered")
    }

    // MARK: - Enhanced Toast

    private func showToast(message: String) {
        let toast = UIView()
        toast.backgroundColor = .brandNavy
        toast.layer.cornerRadius = 10
        toast.layer.shadowColor = UIColor.black.cgColor
        toast.layer.shadowOffset = CGSize(width: 0, height: 4)
        toast.layer.shadowRadius = 12
        toast.layer.shadowOpacity = 0.15
        toast.translatesAutoresizingMaskIntoConstraints = false

        let icon = UIImageView(image: UIImage(systemName: "checkmark.circle.fill"))
        icon.tintColor = .white
        icon.translatesAutoresizingMaskIntoConstraints = false

        let label = UILabel()
        label.text = message
        label.textColor = .white
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false

        toast.addSubview(icon)
        toast.addSubview(label)
        view.addSubview(toast)

        NSLayoutConstraint.activate([
            toast.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            toast.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            toast.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            toast.heightAnchor.constraint(equalToConstant: 44),

            icon.leadingAnchor.constraint(equalTo: toast.leadingAnchor, constant: 14),
            icon.centerYAnchor.constraint(equalTo: toast.centerYAnchor),
            icon.widthAnchor.constraint(equalToConstant: 20),
            icon.heightAnchor.constraint(equalToConstant: 20),

            label.leadingAnchor.constraint(equalTo: icon.trailingAnchor, constant: 8),
            label.centerYAnchor.constraint(equalTo: toast.centerYAnchor),
            label.trailingAnchor.constraint(equalTo: toast.trailingAnchor, constant: -14)
        ])

        // Spring entrance from top
        toast.alpha = 0
        toast.transform = CGAffineTransform(translationX: 0, y: -20)
        UIView.animate(
            withDuration: 0.4,
            delay: 0,
            usingSpringWithDamping: 0.65,
            initialSpringVelocity: 0.8,
            options: .curveEaseOut,
            animations: {
                toast.alpha = 1
                toast.transform = .identity
            }
        )

        // Upward slide exit
        UIView.animate(
            withDuration: 0.25,
            delay: 1.5,
            options: .curveEaseIn,
            animations: {
                toast.alpha = 0
                toast.transform = CGAffineTransform(translationX: 0, y: -10)
            },
            completion: { _ in
                toast.removeFromSuperview()
            }
        )
    }
}
