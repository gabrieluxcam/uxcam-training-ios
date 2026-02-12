import UIKit
import Hero

class LoginViewController: UIViewController {

    // MARK: - Public

    var onLoginSuccess: (() -> Void)?

    // MARK: - UI Elements

    private let logoLabel: UILabel = {
        let label = UILabel()
        label.text = "UXCam Shop"
        label.font = .boldSystemFont(ofSize: 32)
        label.textColor = .brandNavy
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Sign in to continue"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .brandMutedText
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private lazy var emailField: UITextField = {
        let field = UIHelpers.makeTextField(placeholder: "Email address")
        field.keyboardType = .emailAddress
        field.autocapitalizationType = .none
        return field
    }()

    private lazy var passwordField: UITextField = {
        let field = UIHelpers.makeTextField(placeholder: "Password")
        field.isSecureTextEntry = true
        return field
    }()

    private lazy var signInButton: UIButton = {
        let button = UIHelpers.makePrimaryButton(title: "Sign In")
        button.addTarget(self, action: #selector(signInTapped), for: .touchUpInside)
        return button
    }()

    private lazy var createAccountButton: UIButton = {
        let button = UIHelpers.makeSecondaryButton(title: "Create Account")
        button.addTarget(self, action: #selector(createAccountTapped), for: .touchUpInside)
        return button
    }()

    /// Elements that participate in the staggered entrance animation
    private var animatableElements: [UIView] {
        [logoLabel, subtitleLabel, emailField, passwordField, signInButton, createAccountButton]
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupLayout()

        // Prepare elements for entrance animation
        for element in animatableElements {
            element.alpha = 0
            element.transform = CGAffineTransform(translationX: 0, y: 20)
        }
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // Stagger entrance animations
        for (index, element) in animatableElements.enumerated() {
            element.animateEntrance(delay: Double(index) * AnimationConstants.staggerDelay)
        }
    }

    // MARK: - Layout

    private func setupLayout() {
        let spacer24Top = UIView()
        spacer24Top.translatesAutoresizingMaskIntoConstraints = false
        spacer24Top.heightAnchor.constraint(equalToConstant: 24).isActive = true

        let spacer12Fields = UIView()
        spacer12Fields.translatesAutoresizingMaskIntoConstraints = false
        spacer12Fields.heightAnchor.constraint(equalToConstant: 12).isActive = true

        let spacer24Button = UIView()
        spacer24Button.translatesAutoresizingMaskIntoConstraints = false
        spacer24Button.heightAnchor.constraint(equalToConstant: 24).isActive = true

        let spacer12Buttons = UIView()
        spacer12Buttons.translatesAutoresizingMaskIntoConstraints = false
        spacer12Buttons.heightAnchor.constraint(equalToConstant: 12).isActive = true

        let stack = UIStackView(arrangedSubviews: [
            logoLabel,
            subtitleLabel,
            spacer24Top,
            emailField,
            spacer12Fields,
            passwordField,
            spacer24Button,
            signInButton,
            spacer12Buttons,
            createAccountButton
        ])
        stack.axis = .vertical
        stack.alignment = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    // MARK: - Actions

    @objc private func signInTapped() {
        let email = emailField.text ?? ""
        let password = passwordField.text ?? ""

        guard !email.isEmpty else {
            emailField.animateShake()
            return
        }
        guard !password.isEmpty else {
            passwordField.animateShake()
            return
        }

        UserDefaults.standard.set(true, forKey: "isLoggedIn")
        print("User signed in")
        onLoginSuccess?()
    }

    @objc private func createAccountTapped() {
        let signUpVC = SignUpViewController()
        signUpVC.onSignUpSuccess = { [weak self] in
            self?.onLoginSuccess?()
        }
        let nav = UINavigationController(rootViewController: signUpVC)
        nav.modalPresentationStyle = .fullScreen
        nav.hero.isEnabled = true
        nav.hero.modalAnimationType = .pageIn(direction: .left)
        present(nav, animated: true)
    }
}
