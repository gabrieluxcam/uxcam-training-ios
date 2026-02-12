import UIKit
import Hero

class CartViewController: UIViewController {

    // MARK: - UI Elements (Empty State)

    private let emptyStateContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.alpha = 0
        return view
    }()

    private let emptyLabel: UILabel = {
        let label = UILabel()
        label.text = "Your cart is empty"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .brandMutedText
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private lazy var startShoppingButton: UIButton = {
        let button = UIHelpers.makePrimaryButton(title: "Start Shopping")
        button.addTarget(self, action: #selector(startShoppingTapped), for: .touchUpInside)
        return button
    }()

    // MARK: - UI Elements (Populated State)

    private let populatedStateContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.alpha = 0
        return view
    }()

    private let tableView: UITableView = {
        let table = UITableView(frame: .zero, style: .plain)
        table.translatesAutoresizingMaskIntoConstraints = false
        table.register(UITableViewCell.self, forCellReuseIdentifier: "CartCell")
        return table
    }()

    private let bottomBar: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        return view
    }()

    private let bottomBorder: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .brandBorder
        return view
    }()

    private let subtotalLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18, weight: .semibold)
        label.textColor = .brandNavy
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private lazy var checkoutButton: UIButton = {
        let button = UIHelpers.makePrimaryButton(title: "Proceed to Checkout")
        button.addTarget(self, action: #selector(checkoutTapped), for: .touchUpInside)
        return button
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Cart"
        view.backgroundColor = .white
        setupLayout()
        setupTableView()
        observeCart()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        // MARK: - UXCam Screen Tagging
        // TODO: Tag screen name — Cart already has viewWillAppear, so add it inline
        // UXCam.tagScreenName("Cart")

        reloadCart()
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    // MARK: - Layout

    private func setupLayout() {
        // Empty state
        view.addSubview(emptyStateContainer)
        emptyStateContainer.addSubview(emptyLabel)
        emptyStateContainer.addSubview(startShoppingButton)

        NSLayoutConstraint.activate([
            emptyStateContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            emptyStateContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            emptyStateContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            emptyLabel.centerXAnchor.constraint(equalTo: emptyStateContainer.centerXAnchor),
            emptyLabel.topAnchor.constraint(equalTo: emptyStateContainer.topAnchor),

            startShoppingButton.topAnchor.constraint(equalTo: emptyLabel.bottomAnchor, constant: 16),
            startShoppingButton.centerXAnchor.constraint(equalTo: emptyStateContainer.centerXAnchor),
            startShoppingButton.widthAnchor.constraint(equalToConstant: 200),
            startShoppingButton.bottomAnchor.constraint(equalTo: emptyStateContainer.bottomAnchor)
        ])

        // Populated state
        view.addSubview(populatedStateContainer)
        populatedStateContainer.addSubview(tableView)
        populatedStateContainer.addSubview(bottomBar)
        bottomBar.addSubview(bottomBorder)
        bottomBar.addSubview(subtotalLabel)
        bottomBar.addSubview(checkoutButton)

        NSLayoutConstraint.activate([
            populatedStateContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            populatedStateContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            populatedStateContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            populatedStateContainer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            bottomBar.leadingAnchor.constraint(equalTo: populatedStateContainer.leadingAnchor),
            bottomBar.trailingAnchor.constraint(equalTo: populatedStateContainer.trailingAnchor),
            bottomBar.bottomAnchor.constraint(equalTo: populatedStateContainer.bottomAnchor),

            bottomBorder.topAnchor.constraint(equalTo: bottomBar.topAnchor),
            bottomBorder.leadingAnchor.constraint(equalTo: bottomBar.leadingAnchor),
            bottomBorder.trailingAnchor.constraint(equalTo: bottomBar.trailingAnchor),
            bottomBorder.heightAnchor.constraint(equalToConstant: 1),

            subtotalLabel.topAnchor.constraint(equalTo: bottomBorder.bottomAnchor, constant: 16),
            subtotalLabel.leadingAnchor.constraint(equalTo: bottomBar.leadingAnchor, constant: 16),
            subtotalLabel.trailingAnchor.constraint(equalTo: bottomBar.trailingAnchor, constant: -16),

            checkoutButton.topAnchor.constraint(equalTo: subtotalLabel.bottomAnchor, constant: 12),
            checkoutButton.leadingAnchor.constraint(equalTo: bottomBar.leadingAnchor, constant: 16),
            checkoutButton.trailingAnchor.constraint(equalTo: bottomBar.trailingAnchor, constant: -16),
            checkoutButton.bottomAnchor.constraint(equalTo: bottomBar.bottomAnchor, constant: -16),

            tableView.topAnchor.constraint(equalTo: populatedStateContainer.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: populatedStateContainer.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: populatedStateContainer.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: bottomBar.topAnchor)
        ])
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
    }

    // MARK: - Cart Observation

    private func observeCart() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(cartDidUpdate),
            name: .cartDidUpdate,
            object: nil
        )
    }

    @objc private func cartDidUpdate() {
        reloadCart()
    }

    private func reloadCart() {
        let cart = CartManager.shared
        let isEmpty = cart.items.isEmpty

        if !isEmpty {
            tableView.reloadData()
            subtotalLabel.text = String(format: "Subtotal: $%.2f", cart.subtotal)
        }

        // Animated cross-fade state transition
        UIView.animate(withDuration: 0.3, delay: 0, options: .curveEaseInOut, animations: {
            self.emptyStateContainer.alpha = isEmpty ? 1 : 0
            self.populatedStateContainer.alpha = isEmpty ? 0 : 1
        })

        updateBadge()
    }

    private func updateBadge() {
        let count = CartManager.shared.itemCount
        navigationController?.tabBarItem.badgeValue = count > 0 ? "\(count)" : nil
    }

    // MARK: - Actions

    @objc private func startShoppingTapped() {
        // MARK: - UXCam Custom Event
        // TODO: Log start shopping event from empty cart
        // UXCam.logEvent("start_shopping")

        tabBarController?.selectedIndex = 0
    }

    @objc private func checkoutTapped() {
        // MARK: - UXCam Custom Event
        // TODO: Log checkout started event with cart summary
        // UXCam.logEvent("checkout_started", withProperties: [
        //     "item_count": CartManager.shared.itemCount,
        //     "subtotal": CartManager.shared.subtotal
        // ])

        // Parallax slide: cart slides out left, checkout slides in from right
        tableView.hero.modifiers = [.fade, .translate(x: -30)]
        bottomBar.hero.modifiers = [.fade, .translate(x: -30)]

        let checkoutVC = CheckoutViewController()
        checkoutVC.hero.isEnabled = true
        navigationController?.pushViewController(checkoutVC, animated: true)
    }
}

// MARK: - UITableViewDataSource

extension CartViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return CartManager.shared.items.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CartCell", for: indexPath)
        let item = CartManager.shared.items[indexPath.row]

        // Remove old subviews to prevent duplication on cell reuse
        cell.contentView.subviews.forEach { $0.removeFromSuperview() }
        cell.selectionStyle = .none

        let nameLabel = UILabel()
        nameLabel.text = item.product.name
        nameLabel.font = .systemFont(ofSize: 16)
        nameLabel.textColor = .brandDarkText
        nameLabel.translatesAutoresizingMaskIntoConstraints = false

        let quantityLabel = UILabel()
        quantityLabel.text = "\u{00D7}\(item.quantity)"
        quantityLabel.font = .systemFont(ofSize: 16)
        quantityLabel.textColor = .brandMutedText
        quantityLabel.textAlignment = .center
        quantityLabel.translatesAutoresizingMaskIntoConstraints = false

        let priceLabel = UILabel()
        priceLabel.text = String(format: "$%.2f", item.product.price * Double(item.quantity))
        priceLabel.font = .systemFont(ofSize: 16, weight: .medium)
        priceLabel.textColor = .brandNavy
        priceLabel.textAlignment = .right
        priceLabel.translatesAutoresizingMaskIntoConstraints = false

        cell.contentView.addSubview(nameLabel)
        cell.contentView.addSubview(quantityLabel)
        cell.contentView.addSubview(priceLabel)

        NSLayoutConstraint.activate([
            nameLabel.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor, constant: 16),
            nameLabel.centerYAnchor.constraint(equalTo: cell.contentView.centerYAnchor),
            nameLabel.trailingAnchor.constraint(lessThanOrEqualTo: quantityLabel.leadingAnchor, constant: -8),

            quantityLabel.centerXAnchor.constraint(equalTo: cell.contentView.centerXAnchor),
            quantityLabel.centerYAnchor.constraint(equalTo: cell.contentView.centerYAnchor),

            priceLabel.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor, constant: -16),
            priceLabel.centerYAnchor.constraint(equalTo: cell.contentView.centerYAnchor),
            priceLabel.leadingAnchor.constraint(greaterThanOrEqualTo: quantityLabel.trailingAnchor, constant: 8)
        ])

        return cell
    }
}

// MARK: - UITableViewDelegate

extension CartViewController: UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        commit editingStyle: UITableViewCell.EditingStyle,
        forRowAt indexPath: IndexPath
    ) {
        if editingStyle == .delete {
            // MARK: - UXCam Custom Event
            // TODO: Log cart item removal — capture details before removing
            // let item = CartManager.shared.items[indexPath.row]
            // UXCam.logEvent("cart_item_removed", withProperties: [
            //     "product_name": item.product.name,
            //     "product_id": item.product.id
            // ])

            CartManager.shared.removeItem(at: indexPath.row)
        }
    }
}
