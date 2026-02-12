import UIKit
import Hero

class ProductDetailViewController: UIViewController {

    private let product: Product
    private var quantity = 1

    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let quantityLabel = UILabel()
    private var addToCartButton: UIButton!
    private var unmatchedAnimatableViews: [UIView] = []

    init(product: Product) {
        self.product = product
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = product.name
        navigationItem.largeTitleDisplayMode = .never
        view.backgroundColor = .white

        setupScrollView()
        setupContent()
    }

    // MARK: - UXCam Screen Tagging
    // TODO: Add dynamic screen tagging with product name
    // override func viewWillAppear(_ animated: Bool) {
    //     super.viewWillAppear(animated)
    //     UXCam.tagScreenName("ProductDetail - \(product.name)")
    // }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // Stagger fade-in only on unmatched views (Hero handles matched elements)
        for (index, subview) in unmatchedAnimatableViews.enumerated() {
            subview.animateEntrance(delay: Double(index) * 0.05)
        }
    }

    // MARK: - Scroll View

    private func setupScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
    }

    // MARK: - Content

    private func setupContent() {
        // Image placeholder
        let imageContainer = UIView()
        imageContainer.backgroundColor = product.accentLight
        imageContainer.translatesAutoresizingMaskIntoConstraints = false

        let iconConfig = UIImage.SymbolConfiguration(pointSize: 60)
        let iconImageView = UIImageView(image: UIImage(systemName: product.imageName, withConfiguration: iconConfig))
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.tintColor = product.accentDark
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        imageContainer.addSubview(iconImageView)

        contentView.addSubview(imageContainer)

        // Product name
        let nameLabel = UILabel()
        nameLabel.text = product.name
        nameLabel.font = .systemFont(ofSize: 28, weight: .bold)
        nameLabel.textColor = .brandNavy
        nameLabel.numberOfLines = 0
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(nameLabel)

        // Price
        let priceLabel = UILabel()
        priceLabel.text = String(format: "$%.2f", product.price)
        priceLabel.font = .systemFont(ofSize: 20, weight: .semibold)
        priceLabel.textColor = .brandBlue
        priceLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(priceLabel)

        // Description
        let descriptionLabel = UILabel()
        descriptionLabel.text = product.description
        descriptionLabel.font = .systemFont(ofSize: 16, weight: .regular)
        descriptionLabel.textColor = .brandDarkText
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(descriptionLabel)

        // Quantity stepper
        let stepperStack = makeQuantityStepper()
        stepperStack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(stepperStack)

        // Buttons
        let cartButton = UIHelpers.makePrimaryButton(title: "Add to Cart")
        cartButton.addTarget(self, action: #selector(addToCartTapped), for: .touchUpInside)
        contentView.addSubview(cartButton)
        self.addToCartButton = cartButton

        let buyNowButton = UIHelpers.makeSecondaryButton(title: "Buy Now")
        buyNowButton.addTarget(self, action: #selector(buyNowTapped), for: .touchUpInside)
        contentView.addSubview(buyNowButton)

        // Hero: Set matching IDs only on image views (text doesn't scale well as snapshots)
        imageContainer.hero.id = "product_image_\(product.id)"
        iconImageView.hero.id = "product_icon_\(product.id)"

        // Hero: Set modifiers on all non-image views (these fade/slide in during transition)
        nameLabel.hero.modifiers = [.fade, .translate(y: 10)]
        priceLabel.hero.modifiers = [.fade, .translate(y: 15)]
        descriptionLabel.hero.modifiers = [.fade, .translate(y: 20)]
        stepperStack.hero.modifiers = [.fade, .translate(y: 30)]
        cartButton.hero.modifiers = [.fade, .translate(y: 40)]
        buyNowButton.hero.modifiers = [.fade, .translate(y: 50)]

        // Prepare non-image views for entrance animation
        // (image views are handled by Hero's shared-element transition)
        unmatchedAnimatableViews = [nameLabel, priceLabel, descriptionLabel, stepperStack, cartButton, buyNowButton]
        for subview in unmatchedAnimatableViews {
            subview.alpha = 0
            subview.transform = CGAffineTransform(translationX: 0, y: 20)
        }

        // Layout
        NSLayoutConstraint.activate([
            // Image container
            imageContainer.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageContainer.heightAnchor.constraint(equalToConstant: 250),

            iconImageView.centerXAnchor.constraint(equalTo: imageContainer.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: imageContainer.centerYAnchor),

            // Name
            nameLabel.topAnchor.constraint(equalTo: imageContainer.bottomAnchor, constant: 16),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            // Price
            priceLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            priceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            priceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            // Description
            descriptionLabel.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: 12),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            // Stepper
            stepperStack.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 24),
            stepperStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),

            // Add to Cart
            cartButton.topAnchor.constraint(equalTo: stepperStack.bottomAnchor, constant: 16),
            cartButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            cartButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            // Buy Now
            buyNowButton.topAnchor.constraint(equalTo: cartButton.bottomAnchor, constant: 12),
            buyNowButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            buyNowButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            buyNowButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }

    // MARK: - Quantity Stepper

    private func makeQuantityStepper() -> UIStackView {
        let minusButton = UIButton(type: .system)
        minusButton.setTitle("\u{2212}", for: .normal)
        minusButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .medium)
        minusButton.setTitleColor(.brandBlue, for: .normal)
        minusButton.layer.cornerRadius = 8
        minusButton.layer.borderWidth = 1
        minusButton.layer.borderColor = UIColor.brandBlue.cgColor
        minusButton.translatesAutoresizingMaskIntoConstraints = false
        minusButton.widthAnchor.constraint(equalToConstant: 40).isActive = true
        minusButton.heightAnchor.constraint(equalToConstant: 40).isActive = true
        minusButton.addTarget(self, action: #selector(decrementQuantity), for: .touchUpInside)
        minusButton.addTouchFeedback()

        quantityLabel.text = "1"
        quantityLabel.font = .systemFont(ofSize: 18, weight: .semibold)
        quantityLabel.textAlignment = .center
        quantityLabel.translatesAutoresizingMaskIntoConstraints = false
        quantityLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: 40).isActive = true

        let plusButton = UIButton(type: .system)
        plusButton.setTitle("+", for: .normal)
        plusButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .medium)
        plusButton.setTitleColor(.brandBlue, for: .normal)
        plusButton.layer.cornerRadius = 8
        plusButton.layer.borderWidth = 1
        plusButton.layer.borderColor = UIColor.brandBlue.cgColor
        plusButton.translatesAutoresizingMaskIntoConstraints = false
        plusButton.widthAnchor.constraint(equalToConstant: 40).isActive = true
        plusButton.heightAnchor.constraint(equalToConstant: 40).isActive = true
        plusButton.addTarget(self, action: #selector(incrementQuantity), for: .touchUpInside)
        plusButton.addTouchFeedback()

        let stack = UIStackView(arrangedSubviews: [minusButton, quantityLabel, plusButton])
        stack.axis = .horizontal
        stack.spacing = 0
        stack.alignment = .center
        return stack
    }

    // MARK: - Animated Quantity Update

    private func updateQuantityLabel() {
        // Slide out old number, update, slide in new number
        UIView.animate(
            withDuration: 0.1,
            delay: 0,
            options: .curveEaseIn,
            animations: {
                self.quantityLabel.alpha = 0
                self.quantityLabel.transform = CGAffineTransform(translationX: 0, y: -8)
            },
            completion: { _ in
                self.quantityLabel.text = "\(self.quantity)"
                self.quantityLabel.transform = CGAffineTransform(translationX: 0, y: 8)
                UIView.animate(
                    withDuration: 0.1,
                    delay: 0,
                    options: .curveEaseOut,
                    animations: {
                        self.quantityLabel.alpha = 1
                        self.quantityLabel.transform = .identity
                    }
                )
            }
        )
    }

    // MARK: - Toast

    private func showToast(_ message: String) {
        let toast = UIView()
        toast.backgroundColor = .brandSuccess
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
        label.font = .systemFont(ofSize: 15, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false

        toast.addSubview(icon)
        toast.addSubview(label)
        view.addSubview(toast)

        NSLayoutConstraint.activate([
            toast.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            toast.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            toast.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            toast.heightAnchor.constraint(equalToConstant: 48),

            icon.leadingAnchor.constraint(equalTo: toast.leadingAnchor, constant: 14),
            icon.centerYAnchor.constraint(equalTo: toast.centerYAnchor),
            icon.widthAnchor.constraint(equalToConstant: 22),
            icon.heightAnchor.constraint(equalToConstant: 22),

            label.leadingAnchor.constraint(equalTo: icon.trailingAnchor, constant: 8),
            label.centerYAnchor.constraint(equalTo: toast.centerYAnchor),
            label.trailingAnchor.constraint(equalTo: toast.trailingAnchor, constant: -14)
        ])

        // Entrance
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

        // Exit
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

    // MARK: - Actions

    @objc private func decrementQuantity() {
        if quantity > 1 {
            quantity -= 1
            updateQuantityLabel()

            // MARK: - UXCam Custom Event
            // TODO: Log quantity change event
            // UXCam.logEvent("quantity_changed", withProperties: [
            //     "product_name": product.name,
            //     "new_quantity": quantity
            // ])
        }
    }

    @objc private func incrementQuantity() {
        if quantity < 10 {
            quantity += 1
            updateQuantityLabel()

            // MARK: - UXCam Custom Event
            // TODO: Log quantity change event
            // UXCam.logEvent("quantity_changed", withProperties: [
            //     "product_name": product.name,
            //     "new_quantity": quantity
            // ])
        }
    }

    @objc private func addToCartTapped() {
        CartManager.shared.addItem(product, quantity: quantity)
        print("Added to cart: \(product.name) x\(quantity)")

        // MARK: - UXCam Custom Event
        // TODO: Log add to cart event with product and quantity details
        // UXCam.logEvent("add_to_cart", withProperties: [
        //     "product_name": product.name,
        //     "product_id": product.id,
        //     "quantity": quantity,
        //     "total": product.price * Double(quantity)
        // ])

        // Bounce the button + show toast
        addToCartButton.animateBounce(scale: 1.05)
        showToast("Added to cart!")
    }

    @objc private func buyNowTapped() {
        CartManager.shared.addItem(product, quantity: quantity)
        print("Buy now: \(product.name) x\(quantity)")

        // MARK: - UXCam Custom Event
        // TODO: Log buy now event — distinct from add_to_cart to track intent
        // UXCam.logEvent("buy_now", withProperties: [
        //     "product_name": product.name,
        //     "product_id": product.id,
        //     "quantity": quantity
        // ])
        // Switch to cart tab and push checkout
        if let tabBar = self.tabBarController {
            tabBar.selectedIndex = 1
            if let cartNav = tabBar.viewControllers?[1] as? UINavigationController {
                let checkoutVC = CheckoutViewController()
                cartNav.pushViewController(checkoutVC, animated: true)
            }
        }
    }
}
