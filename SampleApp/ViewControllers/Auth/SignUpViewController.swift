import UIKit

class SignUpViewController: UIViewController {

    // MARK: - Public

    var onSignUpSuccess: (() -> Void)?

    // MARK: - UI Elements

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Create Account"
        label.font = .boldSystemFont(ofSize: 32)
        label.textColor = .brandNavy
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Sign up to get started"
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

    private lazy var confirmPasswordField: UITextField = {
        let field = UIHelpers.makeTextField(placeholder: "Confirm Password")
        field.isSecureTextEntry = true
        return field
    }()

    private lazy var signUpButton: UIButton = {
        let button = UIHelpers.makePrimaryButton(title: "Sign Up")
        button.addTarget(self, action: #selector(signUpTapped), for: .touchUpInside)
        return button
    }()

    /// Elements that participate in the staggered entrance animation
    private var animatableElements: [UIView] {
        [titleLabel, subtitleLabel, emailField, passwordField, confirmPasswordField, signUpButton]
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupNavigation()
        setupLayout()

        // MARK: - UXCam Sensitive Data Occlusion
        // TODO: Occlude password fields — both password and confirmation
        // UXCam.occludeSensitiveView(passwordField)
        // UXCam.occludeSensitiveView(confirmPasswordField)

        // Prepare elements for entrance animation
        for element in animatableElements {
            element.alpha = 0
            element.transform = CGAffineTransform(translationX: 0, y: 20)
        }
    }

    // MARK: - UXCam Screen Tagging
    // TODO: Add screen tagging
    // override func viewWillAppear(_ animated: Bool) {
    //     super.viewWillAppear(animated)
    //     UXCam.tagScreenName("SignUp")
    // }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // Stagger entrance animations
        for (index, element) in animatableElements.enumerated() {
            element.animateEntrance(delay: Double(index) * AnimationConstants.staggerDelay)
        }
    }

    // MARK: - Navigation Bar

    private func setupNavigation() {
        if presentingViewController != nil {
            navigationItem.leftBarButtonItem = UIBarButtonItem(
                barButtonSystemItem: .close,
                target: self,
                action: #selector(closeTapped)
            )
        }
    }

    // MARK: - Layout

    private func setupLayout() {
        let spacer24Top = UIView()
        spacer24Top.translatesAutoresizingMaskIntoConstraints = false
        spacer24Top.heightAnchor.constraint(equalToConstant: 24).isActive = true

        let spacer12A = UIView()
        spacer12A.translatesAutoresizingMaskIntoConstraints = false
        spacer12A.heightAnchor.constraint(equalToConstant: 12).isActive = true

        let spacer12B = UIView()
        spacer12B.translatesAutoresizingMaskIntoConstraints = false
        spacer12B.heightAnchor.constraint(equalToConstant: 12).isActive = true

        let spacer24Button = UIView()
        spacer24Button.translatesAutoresizingMaskIntoConstraints = false
        spacer24Button.heightAnchor.constraint(equalToConstant: 24).isActive = true

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            subtitleLabel,
            spacer24Top,
            emailField,
            spacer12A,
            passwordField,
            spacer12B,
            confirmPasswordField,
            spacer24Button,
            signUpButton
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

    @objc private func signUpTapped() {
        let email = emailField.text ?? ""
        let password = passwordField.text ?? ""
        let confirmPassword = confirmPasswordField.text ?? ""

        guard !email.isEmpty else {
            emailField.animateShake()
            return
        }
        guard !password.isEmpty else {
            passwordField.animateShake()
            return
        }
        guard !confirmPassword.isEmpty else {
            confirmPasswordField.animateShake()
            return
        }

        UserDefaults.standard.set(true, forKey: "isLoggedIn")
        print("User signed up")

        // MARK: - UXCam User Identity
        // TODO: Set user identity after successful sign-up
        // UXCam.setUserIdentity(email)
        // TODO: Set user properties — mark as new account for cohort analysis
        // UXCam.setUserProperty("signup_method", value: "email")
        // UXCam.setUserProperty("account_type", value: "new")

        // MARK: - UXCam Custom Event
        // TODO: Log sign-up event
        // UXCam.logEvent("sign_up", withProperties: ["method": "email"])

        onSignUpSuccess?()
        dismiss(animated: true)
    }

    @objc private func closeTapped() {
        dismiss(animated: true)
    }
}
