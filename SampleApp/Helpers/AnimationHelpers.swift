import UIKit

// MARK: - Animation Constants

enum AnimationConstants {
    static let springDamping: CGFloat = 0.7
    static let quickDuration: TimeInterval = 0.2
    static let standardDuration: TimeInterval = 0.35
    static let staggerDelay: TimeInterval = 0.06
}

// MARK: - UIView Animation Extensions

extension UIView {

    /// Fade + slide-up entrance with spring physics
    func animateEntrance(delay: TimeInterval = 0, yOffset: CGFloat = 20, duration: TimeInterval = AnimationConstants.standardDuration) {
        self.alpha = 0
        self.transform = CGAffineTransform(translationX: 0, y: yOffset)
        UIView.animate(
            withDuration: duration,
            delay: delay,
            usingSpringWithDamping: AnimationConstants.springDamping,
            initialSpringVelocity: 0.5,
            options: .curveEaseOut,
            animations: {
                self.alpha = 1
                self.transform = .identity
            }
        )
    }

    /// Quick scale-up then spring back — great for tab bar icons, buttons
    func animateBounce(scale: CGFloat = 1.15) {
        UIView.animate(
            withDuration: AnimationConstants.quickDuration,
            delay: 0,
            usingSpringWithDamping: 0.5,
            initialSpringVelocity: 0.8,
            options: .allowUserInteraction,
            animations: {
                self.transform = CGAffineTransform(scaleX: scale, y: scale)
            },
            completion: { _ in
                UIView.animate(
                    withDuration: AnimationConstants.quickDuration,
                    delay: 0,
                    usingSpringWithDamping: AnimationConstants.springDamping,
                    initialSpringVelocity: 0.5,
                    options: .allowUserInteraction,
                    animations: {
                        self.transform = .identity
                    }
                )
            }
        )
    }

    /// Horizontal shake for validation errors (CAKeyframeAnimation)
    func animateShake() {
        let animation = CAKeyframeAnimation(keyPath: "transform.translation.x")
        animation.timingFunction = CAMediaTimingFunction(name: .linear)
        animation.duration = 0.4
        animation.values = [-8, 8, -6, 6, -4, 4, -2, 2, 0]
        layer.add(animation, forKey: "shake")
    }
}

// MARK: - UIButton Touch Feedback

extension UIButton {

    /// Adds scale-down on touchDown and spring-back on touchUp for tactile press feedback
    func addTouchFeedback() {
        addTarget(self, action: #selector(touchFeedbackDown), for: .touchDown)
        addTarget(self, action: #selector(touchFeedbackUp), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    @objc private func touchFeedbackDown() {
        UIView.animate(
            withDuration: 0.1,
            delay: 0,
            options: [.allowUserInteraction, .curveEaseIn],
            animations: {
                self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            }
        )
    }

    @objc private func touchFeedbackUp() {
        UIView.animate(
            withDuration: AnimationConstants.quickDuration,
            delay: 0,
            usingSpringWithDamping: AnimationConstants.springDamping,
            initialSpringVelocity: 0.5,
            options: .allowUserInteraction,
            animations: {
                self.transform = .identity
            }
        )
    }
}
