import UIKit

class SplashViewController: UIViewController {

    // MARK: - Public

    var onComplete: (() -> Void)?

    // MARK: - UI Elements

    private let logoLabel: UILabel = {
        let label = UILabel()
        let attributed = NSMutableAttributedString(
            string: "UXCam",
            attributes: [
                .foregroundColor: UIColor.white,
                .font: UIFont.boldSystemFont(ofSize: 40)
            ]
        )
        attributed.append(NSAttributedString(
            string: " Shop",
            attributes: [
                .foregroundColor: UIColor.brandBlue,
                .font: UIFont.boldSystemFont(ofSize: 40)
            ]
        ))
        label.attributedText = attributed
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        label.alpha = 0
        label.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Your Premium Store"
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .brandPlaceholder
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        label.alpha = 0
        label.transform = CGAffineTransform(translationX: 0, y: 10)
        return label
    }()

    private var dots: [UIView] = []

    private let dotsStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 10
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.alpha = 0
        return stack
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .brandNavy
        setupLayout()
    }

    // MARK: - UXCam Screen Tagging
    // WHY HERE: viewWillAppear is called every time the screen becomes visible, not just once
    // like viewDidLoad. This ensures UXCam captures every visit, including returns via nav stack.
    // TODO: Add screen tagging
    // override func viewWillAppear(_ animated: Bool) {
    //     super.viewWillAppear(animated)
    //     UXCam.tagScreenName("Splash")
    // }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        runAnimationSequence()
    }

    // MARK: - Layout

    private func setupLayout() {
        // Create three dots
        for _ in 0..<3 {
            let dot = UIView()
            dot.backgroundColor = .brandBlue
            dot.layer.cornerRadius = 4
            dot.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                dot.widthAnchor.constraint(equalToConstant: 8),
                dot.heightAnchor.constraint(equalToConstant: 8)
            ])
            dots.append(dot)
            dotsStack.addArrangedSubview(dot)
        }

        view.addSubview(logoLabel)
        view.addSubview(subtitleLabel)
        view.addSubview(dotsStack)

        NSLayoutConstraint.activate([
            logoLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -30),

            subtitleLabel.topAnchor.constraint(equalTo: logoLabel.bottomAnchor, constant: 8),
            subtitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            dotsStack.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 24),
            dotsStack.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    // MARK: - Animation Sequence

    private func runAnimationSequence() {
        // Phase 1: Logo spring-in (0s - 0.5s)
        UIView.animate(
            withDuration: 0.5,
            delay: 0,
            usingSpringWithDamping: 0.65,
            initialSpringVelocity: 0.8,
            options: .curveEaseOut,
            animations: {
                self.logoLabel.alpha = 1
                self.logoLabel.transform = .identity
            }
        )

        // Phase 2: Subtitle slide-in (0.3s - 0.6s)
        UIView.animate(
            withDuration: 0.4,
            delay: 0.3,
            usingSpringWithDamping: 0.7,
            initialSpringVelocity: 0.5,
            options: .curveEaseOut,
            animations: {
                self.subtitleLabel.alpha = 1
                self.subtitleLabel.transform = .identity
            }
        )

        // Phase 3: Dots appear + pulse (0.4s start)
        UIView.animate(withDuration: 0.2, delay: 0.4, options: .curveEaseOut, animations: {
            self.dotsStack.alpha = 1
        })

        // Staggered dot pulse animation
        for (index, dot) in dots.enumerated() {
            let delay = 0.5 + Double(index) * 0.15
            animateDotPulse(dot, delay: delay)
        }

        // Phase 4: Fade out and complete (1.7s - 2.0s)
        UIView.animate(
            withDuration: 0.3,
            delay: 1.7,
            options: .curveEaseIn,
            animations: {
                self.view.alpha = 0
            },
            completion: { _ in
                self.onComplete?()
            }
        )
    }

    private func animateDotPulse(_ dot: UIView, delay: TimeInterval) {
        // Run 3 pulse cycles
        func pulse(cycle: Int) {
            guard cycle < 3 else { return }
            let cycleDelay = delay + Double(cycle) * 0.4

            UIView.animate(
                withDuration: 0.2,
                delay: cycleDelay,
                options: .curveEaseInOut,
                animations: {
                    dot.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
                },
                completion: { _ in
                    UIView.animate(
                        withDuration: 0.2,
                        delay: 0,
                        options: .curveEaseInOut,
                        animations: {
                            dot.transform = .identity
                        }
                    )
                }
            )
            pulse(cycle: cycle + 1)
        }
        pulse(cycle: 0)
    }
}
