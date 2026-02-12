import UIKit
import Hero

class HomeViewController: UIViewController {

    private var collectionView: UICollectionView!
    private let products = Product.sampleProducts
    private var animatedCells = Set<IndexPath>()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Shop"
        view.backgroundColor = .white
        navigationController?.navigationBar.prefersLargeTitles = true

        setupCollectionView()
    }

    // MARK: - UXCam Screen Tagging
    // TODO: Add screen tagging
    // override func viewWillAppear(_ animated: Bool) {
    //     super.viewWillAppear(animated)
    //     UXCam.tagScreenName("Home")
    // }

    private func setupCollectionView() {
        let layout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        layout.minimumInteritemSpacing = 12
        layout.minimumLineSpacing = 16

        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .white
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(ProductCell.self, forCellWithReuseIdentifier: ProductCell.reuseID)

        view.addSubview(collectionView)
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}

// MARK: - UICollectionViewDataSource

extension HomeViewController: UICollectionViewDataSource {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        products.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ProductCell.reuseID,
                                                      for: indexPath) as! ProductCell
        cell.configure(with: products[indexPath.item])
        return cell
    }
}

// MARK: - UICollectionViewDelegate

extension HomeViewController: UICollectionViewDelegate {

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let product = products[indexPath.item]

        // MARK: - UXCam Custom Event
        // TODO: Log product viewed event with product details
        // UXCam.logEvent("product_viewed", withProperties: [
        //     "product_name": product.name,
        //     "product_id": product.id,
        //     "product_price": product.price
        // ])

        let detailVC = ProductDetailViewController(product: product)
        navigationController?.pushViewController(detailVC, animated: true)
    }

    func collectionView(_ collectionView: UICollectionView,
                        willDisplay cell: UICollectionViewCell,
                        forItemAt indexPath: IndexPath) {
        // Only animate cells once
        guard !animatedCells.contains(indexPath) else { return }
        animatedCells.insert(indexPath)

        // Stagger: left column (even items) and right column (odd items) offset by 0.08s
        let columnDelay = Double(indexPath.item % 2) * 0.08
        cell.animateEntrance(delay: columnDelay, yOffset: 30)
    }
}

// MARK: - UICollectionViewDelegateFlowLayout

extension HomeViewController: UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let totalHorizontalPadding: CGFloat = 16 * 2 + 12 // left inset + right inset + interitem spacing
        let width = (collectionView.bounds.width - totalHorizontalPadding) / 2
        let height = width + 80
        return CGSize(width: floor(width), height: height)
    }
}

// MARK: - ProductCell

class ProductCell: UICollectionViewCell {

    static let reuseID = "ProductCell"

    private(set) var imageContainer = UIView()
    private(set) var iconImageView = UIImageView()
    private(set) var nameLabel = UILabel()
    private(set) var priceLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Press Highlight

    override var isHighlighted: Bool {
        didSet {
            UIView.animate(
                withDuration: 0.15,
                delay: 0,
                usingSpringWithDamping: 0.8,
                initialSpringVelocity: 0.5,
                options: .allowUserInteraction,
                animations: {
                    self.transform = self.isHighlighted
                        ? CGAffineTransform(scaleX: 0.95, y: 0.95)
                        : .identity
                }
            )
        }
    }

    private func setupCell() {
        // Card style
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 16
        contentView.clipsToBounds = true

        layer.cornerRadius = 16
        layer.shadowColor = UIColor.black.withAlphaComponent(0.08).cgColor
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = 8
        layer.shadowOpacity = 1
        layer.masksToBounds = false

        // Image container (background color set per-product in configure)
        imageContainer.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(imageContainer)

        // Icon (tint color set per-product in configure)
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        imageContainer.addSubview(iconImageView)

        // Name label
        nameLabel.font = .systemFont(ofSize: 14, weight: .semibold)
        nameLabel.textColor = .brandNavy
        nameLabel.numberOfLines = 2
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(nameLabel)

        // Price label
        priceLabel.font = .systemFont(ofSize: 14, weight: .regular)
        priceLabel.textColor = .brandBlue
        priceLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(priceLabel)

        NSLayoutConstraint.activate([
            // Price label pinned to bottom
            priceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            priceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            priceLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),

            // Name label above price
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            nameLabel.bottomAnchor.constraint(equalTo: priceLabel.topAnchor, constant: -4),

            // Image container fills top portion above name label
            imageContainer.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageContainer.bottomAnchor.constraint(equalTo: nameLabel.topAnchor, constant: -8),

            // Icon centered in image container
            iconImageView.centerXAnchor.constraint(equalTo: imageContainer.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: imageContainer.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 40),
            iconImageView.heightAnchor.constraint(equalToConstant: 40)
        ])
    }

    func configure(with product: Product) {
        let config = UIImage.SymbolConfiguration(pointSize: 40)
        iconImageView.image = UIImage(systemName: product.imageName, withConfiguration: config)
        nameLabel.text = product.name
        priceLabel.text = String(format: "$%.2f", product.price)

        // Per-product accent colors
        imageContainer.backgroundColor = product.accentLight
        iconImageView.tintColor = product.accentDark

        // Hero shared-element IDs — only on image views (text labels don't scale well)
        imageContainer.hero.id = "product_image_\(product.id)"
        iconImageView.hero.id = "product_icon_\(product.id)"
    }
}
