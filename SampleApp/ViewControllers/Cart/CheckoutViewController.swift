import UIKit
import Lottie
import Hero

class CheckoutViewController: UIViewController {

    // MARK: - UI Elements

    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    private let contentStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    // Shipping fields
    private lazy var nameField: UITextField = {
        let field = UIHelpers.makeTextField(placeholder: "Name")
        field.text = "John Appleseed"
        return field
    }()

    private lazy var streetField: UITextField = {
        let field = UIHelpers.makeTextField(placeholder: "Street")
        field.text = "1 Infinite Loop"
        return field
    }()

    private lazy var cityField: UITextField = {
        let field = UIHelpers.makeTextField(placeholder: "City")
        field.text = "Cupertino"
        return field
    }()

    private lazy var zipField: UITextField = {
        let field = UIHelpers.makeTextField(placeholder: "Zip")
        field.text = "95014"
        return field
    }()

    private lazy var countryField: UITextField = {
        let field = UIHelpers.makeTextField(placeholder: "Country")
        field.text = "United States"
        return field
    }()

    // Payment
    private lazy var paymentSegment: UISegmentedControl = {
        let sc = UISegmentedControl(items: ["Credit Card", "PayPal", "Apple Pay"])
        sc.selectedSegmentIndex = 0
        sc.translatesAutoresizingMaskIntoConstraints = false
        sc.addTarget(self, action: #selector(paymentMethodChanged), for: .valueChanged)
        return sc
    }()

    private let paymentContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    // Credit card fields
    private lazy var cardNumberField: UITextField = {
        let field = UIHelpers.makeTextField(placeholder: "4242 4242 4242 4242")
        return field
    }()

    private lazy var expiryField: UITextField = {
        let field = UIHelpers.makeTextField(placeholder: "MM/YY")
        return field
    }()

    private lazy var cvvField: UITextField = {
        let field = UIHelpers.makeTextField(placeholder: "123")
        return field
    }()

    // Order summary container
    private let orderSummaryStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    // Place Order
    private lazy var placeOrderButton: UIButton = {
        let button = UIHelpers.makePrimaryButton(title: "Place Order")
        button.addTarget(self, action: #selector(placeOrderTapped), for: .touchUpInside)
        return button
    }()

    // Payment detail views (lazy so we build once)
    private lazy var creditCardStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [cardNumberField, expiryField, cvvField])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    private lazy var paypalLabel: UILabel = {
        let label = UILabel()
        label.text = "You'll be redirected to PayPal"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .brandMutedText
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private lazy var applePayLabel: UILabel = {
        let label = UILabel()
        label.text = "You'll be redirected to Apple Pay"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .brandMutedText
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // Track payment container height constraint for dynamic resizing
    private var paymentContainerHeightConstraint: NSLayoutConstraint?

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Checkout"
        view.backgroundColor = .white
        setupLayout()
        showPaymentMethod(index: 0)

        // MARK: - UXCam Sensitive Data Occlusion
        // WHY HERE: Checkout fields contain PCI-DSS sensitive data (card number, CVV, expiry).
        // These MUST be explicitly occluded — unlike password fields which have isSecureTextEntry,
        // regular text fields have no automatic protection.
        // TODO: Occlude all checkout form fields
        // UXCam.occludeSensitiveView(cardNumberField)
        // UXCam.occludeSensitiveView(expiryField)
        // UXCam.occludeSensitiveView(cvvField)
        // UXCam.occludeSensitiveView(nameField)
        // UXCam.occludeSensitiveView(streetField)
        // UXCam.occludeSensitiveView(cityField)
        // UXCam.occludeSensitiveView(zipField)
        // UXCam.occludeSensitiveView(countryField)

        // Parallax slide: checkout content slides in from the right
        scrollView.hero.modifiers = [.fade, .translate(x: 30)]
    }

    // MARK: - UXCam Screen Tagging
    // TODO: Add screen tagging
    // override func viewWillAppear(_ animated: Bool) {
    //     super.viewWillAppear(animated)
    //     UXCam.tagScreenName("Checkout")
    // }

    // MARK: - Layout

    private func setupLayout() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentStack)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            contentStack.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 20),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -20),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -20),
            contentStack.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -40)
        ])

        // Section 1 — Shipping Address
        contentStack.addArrangedSubview(UIHelpers.makeSectionHeader(title: "Shipping Address"))
        contentStack.addArrangedSubview(nameField)
        contentStack.addArrangedSubview(streetField)
        contentStack.addArrangedSubview(cityField)
        contentStack.addArrangedSubview(zipField)
        contentStack.addArrangedSubview(countryField)

        // Spacing before Payment section
        contentStack.addArrangedSubview(makeSpacer(height: 12))

        // Section 2 — Payment
        contentStack.addArrangedSubview(UIHelpers.makeSectionHeader(title: "Payment"))
        contentStack.addArrangedSubview(paymentSegment)
        contentStack.addArrangedSubview(paymentContainer)

        // Spacing before Order Summary
        contentStack.addArrangedSubview(makeSpacer(height: 12))

        // Section 3 — Order Summary
        contentStack.addArrangedSubview(UIHelpers.makeSectionHeader(title: "Order Summary"))
        contentStack.addArrangedSubview(orderSummaryStack)
        buildOrderSummary()

        // Section 4 — Place Order
        contentStack.addArrangedSubview(makeSpacer(height: 24))
        contentStack.addArrangedSubview(placeOrderButton)
    }

    // MARK: - Order Summary

    private func buildOrderSummary() {
        orderSummaryStack.arrangedSubviews.forEach { $0.removeFromSuperview() }

        let cart = CartManager.shared

        // Item rows
        for item in cart.items {
            let total = item.product.price * Double(item.quantity)
            let row = makeOrderRow(
                left: "\(item.product.name) \u{00D7}\(item.quantity)",
                right: String(format: "$%.2f", total),
                bold: false
            )
            orderSummaryStack.addArrangedSubview(row)
        }

        // Separator
        let separator = UIView()
        separator.translatesAutoresizingMaskIntoConstraints = false
        separator.backgroundColor = .brandBorder
        separator.heightAnchor.constraint(equalToConstant: 1).isActive = true
        orderSummaryStack.addArrangedSubview(separator)

        let subtotal = cart.subtotal
        let shipping = 5.99
        let tax = subtotal * 0.08
        let total = subtotal + shipping + tax

        orderSummaryStack.addArrangedSubview(
            makeOrderRow(left: "Subtotal", right: String(format: "$%.2f", subtotal), bold: false)
        )
        orderSummaryStack.addArrangedSubview(
            makeOrderRow(left: "Shipping", right: String(format: "$%.2f", shipping), bold: false)
        )
        orderSummaryStack.addArrangedSubview(
            makeOrderRow(left: "Tax (8%)", right: String(format: "$%.2f", tax), bold: false)
        )
        orderSummaryStack.addArrangedSubview(
            makeOrderRow(left: "Total", right: String(format: "$%.2f", total), bold: true)
        )
    }

    private func makeOrderRow(left: String, right: String, bold: Bool) -> UIView {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false

        let leftLabel = UILabel()
        leftLabel.text = left
        leftLabel.font = bold ? .systemFont(ofSize: 16, weight: .bold) : .systemFont(ofSize: 16)
        leftLabel.textColor = bold ? .brandNavy : .brandDarkText
        leftLabel.translatesAutoresizingMaskIntoConstraints = false

        let rightLabel = UILabel()
        rightLabel.text = right
        rightLabel.font = bold ? .systemFont(ofSize: 16, weight: .bold) : .systemFont(ofSize: 16)
        rightLabel.textColor = bold ? .brandNavy : .brandDarkText
        rightLabel.textAlignment = .right
        rightLabel.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(leftLabel)
        container.addSubview(rightLabel)

        NSLayoutConstraint.activate([
            leftLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            leftLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            leftLabel.trailingAnchor.constraint(lessThanOrEqualTo: rightLabel.leadingAnchor, constant: -8),

            rightLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            rightLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),

            container.heightAnchor.constraint(equalToConstant: 28)
        ])

        return container
    }

    // MARK: - Payment Method Switching

    @objc private func paymentMethodChanged() {
        // MARK: - UXCam Custom Event
        // TODO: Log payment method change
        // let methods = ["credit_card", "paypal", "apple_pay"]
        // let method = methods[paymentSegment.selectedSegmentIndex]
        // UXCam.logEvent("payment_method_changed", withProperties: ["method": method])

        // Cross-dissolve transition when switching payment methods
        UIView.transition(
            with: paymentContainer,
            duration: 0.25,
            options: .transitionCrossDissolve,
            animations: {
                self.showPaymentMethod(index: self.paymentSegment.selectedSegmentIndex)
            }
        )
    }

    private func showPaymentMethod(index: Int) {
        // Remove existing content
        paymentContainer.subviews.forEach { $0.removeFromSuperview() }
        paymentContainerHeightConstraint?.isActive = false

        switch index {
        case 0:
            // Credit Card
            paymentContainer.addSubview(creditCardStack)
            NSLayoutConstraint.activate([
                creditCardStack.topAnchor.constraint(equalTo: paymentContainer.topAnchor, constant: 8),
                creditCardStack.leadingAnchor.constraint(equalTo: paymentContainer.leadingAnchor),
                creditCardStack.trailingAnchor.constraint(equalTo: paymentContainer.trailingAnchor),
                creditCardStack.bottomAnchor.constraint(equalTo: paymentContainer.bottomAnchor)
            ])
        case 1:
            // PayPal
            paymentContainer.addSubview(paypalLabel)
            NSLayoutConstraint.activate([
                paypalLabel.topAnchor.constraint(equalTo: paymentContainer.topAnchor, constant: 8),
                paypalLabel.leadingAnchor.constraint(equalTo: paymentContainer.leadingAnchor),
                paypalLabel.trailingAnchor.constraint(equalTo: paymentContainer.trailingAnchor),
                paypalLabel.bottomAnchor.constraint(equalTo: paymentContainer.bottomAnchor)
            ])
        case 2:
            // Apple Pay
            paymentContainer.addSubview(applePayLabel)
            NSLayoutConstraint.activate([
                applePayLabel.topAnchor.constraint(equalTo: paymentContainer.topAnchor, constant: 8),
                applePayLabel.leadingAnchor.constraint(equalTo: paymentContainer.leadingAnchor),
                applePayLabel.trailingAnchor.constraint(equalTo: paymentContainer.trailingAnchor),
                applePayLabel.bottomAnchor.constraint(equalTo: paymentContainer.bottomAnchor)
            ])
        default:
            break
        }
    }

    // MARK: - Place Order

    @objc private func placeOrderTapped() {
        let subtotal = CartManager.shared.subtotal
        let shipping = 5.99
        let tax = subtotal * 0.08
        let total = subtotal + shipping + tax

        print(String(format: "Order placed! Total: $%.2f", total))

        // MARK: - UXCam Custom Event
        // TODO: Log order placed event — this is a key conversion event
        // let methods = ["credit_card", "paypal", "apple_pay"]
        // let method = methods[paymentSegment.selectedSegmentIndex]
        // UXCam.logEvent("order_placed", withProperties: [
        //     "total": total,
        //     "payment_method": method,
        //     "item_count": CartManager.shared.itemCount
        // ])

        showSuccessOverlay()
    }

    private func showSuccessOverlay() {
        let overlay = UIView()
        overlay.backgroundColor = .white
        overlay.translatesAutoresizingMaskIntoConstraints = false
        overlay.alpha = 0

        // Lottie checkmark animation
        let checkmarkView = LottieAnimationView(name: "checkmark-success")
        checkmarkView.contentMode = .scaleAspectFit
        checkmarkView.loopMode = .playOnce
        checkmarkView.translatesAutoresizingMaskIntoConstraints = false
        checkmarkView.alpha = 0

        let titleLabel = UILabel()
        titleLabel.text = "Order Placed!"
        titleLabel.font = .boldSystemFont(ofSize: 28)
        titleLabel.textColor = .brandNavy
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.alpha = 0
        titleLabel.transform = CGAffineTransform(translationX: 0, y: 15)

        let subtitleLabel = UILabel()
        subtitleLabel.text = "Thank you for your purchase"
        subtitleLabel.font = .systemFont(ofSize: 16)
        subtitleLabel.textColor = .brandMutedText
        subtitleLabel.textAlignment = .center
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.alpha = 0
        subtitleLabel.transform = CGAffineTransform(translationX: 0, y: 15)

        let continueButton = UIHelpers.makePrimaryButton(title: "Continue Shopping")
        continueButton.addTarget(self, action: #selector(continueShoppingTapped), for: .touchUpInside)
        continueButton.alpha = 0
        continueButton.transform = CGAffineTransform(translationX: 0, y: 20)

        let stack = UIStackView(arrangedSubviews: [
            checkmarkView, titleLabel, subtitleLabel, makeSpacer(height: 24), continueButton
        ])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false

        overlay.addSubview(stack)
        view.addSubview(overlay)

        NSLayoutConstraint.activate([
            overlay.topAnchor.constraint(equalTo: view.topAnchor),
            overlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlay.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            stack.centerYAnchor.constraint(equalTo: overlay.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: overlay.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: overlay.trailingAnchor, constant: -20),

            checkmarkView.widthAnchor.constraint(equalToConstant: 80),
            checkmarkView.heightAnchor.constraint(equalToConstant: 80),

            continueButton.widthAnchor.constraint(equalToConstant: 280)
        ])

        // Hide the navigation bar so the overlay is truly fullscreen
        navigationController?.setNavigationBarHidden(true, animated: false)

        // Animated sequence
        // 1. Fade in overlay (0.3s)
        UIView.animate(withDuration: 0.3) {
            overlay.alpha = 1
        }

        // 2. Show + play Lottie checkmark (0.3s delay)
        UIView.animate(withDuration: 0.2, delay: 0.3, options: .curveEaseOut, animations: {
            checkmarkView.alpha = 1
        }, completion: { _ in
            checkmarkView.play()
        })

        // 3. Stagger title (0.8s)
        titleLabel.animateEntrance(delay: 0.8)

        // 4. Subtitle (1.0s)
        subtitleLabel.animateEntrance(delay: 1.0)

        // 5. Button slide-up (1.2s)
        continueButton.animateEntrance(delay: 1.2)
    }

    @objc private func continueShoppingTapped() {
        // MARK: - UXCam Custom Event
        // TODO: Log continue shopping after order
        // UXCam.logEvent("continue_shopping")

        CartManager.shared.clearCart()
        navigationController?.setNavigationBarHidden(false, animated: false)
        navigationController?.popToRootViewController(animated: false)
        tabBarController?.selectedIndex = 0
    }

    // MARK: - Helpers

    private func makeSpacer(height: CGFloat) -> UIView {
        let spacer = UIView()
        spacer.translatesAutoresizingMaskIntoConstraints = false
        spacer.heightAnchor.constraint(equalToConstant: height).isActive = true
        return spacer
    }
}
