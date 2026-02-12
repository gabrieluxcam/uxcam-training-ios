import UIKit

enum UIHelpers {

    static func makePrimaryButton(title: String, icon: UIImage? = nil) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .brandBlue
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        button.layer.cornerRadius = 12
        button.translatesAutoresizingMaskIntoConstraints = false
        button.heightAnchor.constraint(equalToConstant: 50).isActive = true
        if let icon = icon {
            button.setImage(icon.withTintColor(.white, renderingMode: .alwaysOriginal), for: .normal)
            button.imageEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 8)
        }
        button.addTouchFeedback()
        return button
    }

    static func makeSecondaryButton(title: String, icon: UIImage? = nil) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.brandBlue, for: .normal)
        button.backgroundColor = .white
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        button.layer.cornerRadius = 12
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.brandBlue.cgColor
        button.translatesAutoresizingMaskIntoConstraints = false
        button.heightAnchor.constraint(equalToConstant: 50).isActive = true
        if let icon = icon {
            button.setImage(icon.withTintColor(.brandBlue, renderingMode: .alwaysOriginal), for: .normal)
            button.imageEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 8)
        }
        button.addTouchFeedback()
        return button
    }

    static func makeTextField(placeholder: String) -> UITextField {
        let field = UITextField()
        field.placeholder = placeholder
        field.backgroundColor = .brandSurface
        field.layer.cornerRadius = 10
        field.layer.borderWidth = 1
        field.layer.borderColor = UIColor.brandBorder.cgColor
        field.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
        field.leftViewMode = .always
        field.font = .systemFont(ofSize: 16)
        field.translatesAutoresizingMaskIntoConstraints = false
        field.heightAnchor.constraint(equalToConstant: 48).isActive = true

        // Set placeholder color
        field.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [.foregroundColor: UIColor.brandPlaceholder]
        )

        // Add focus border animation
        field.addTarget(field, action: #selector(UITextField.animateBorderFocus), for: .editingDidBegin)
        field.addTarget(field, action: #selector(UITextField.animateBorderBlur), for: .editingDidEnd)

        return field
    }

    static func makeSectionHeader(title: String) -> UILabel {
        let label = UILabel()
        label.text = title
        label.font = .systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .brandNavy
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }
}

// MARK: - Text Field Focus Animation

extension UITextField {

    @objc func animateBorderFocus() {
        let animation = CABasicAnimation(keyPath: "borderColor")
        animation.fromValue = UIColor.brandBorder.cgColor
        animation.toValue = UIColor.brandBlue.cgColor
        animation.duration = AnimationConstants.quickDuration
        layer.add(animation, forKey: "borderFocus")
        layer.borderColor = UIColor.brandBlue.cgColor
    }

    @objc func animateBorderBlur() {
        let animation = CABasicAnimation(keyPath: "borderColor")
        animation.fromValue = UIColor.brandBlue.cgColor
        animation.toValue = UIColor.brandBorder.cgColor
        animation.duration = AnimationConstants.quickDuration
        layer.add(animation, forKey: "borderBlur")
        layer.borderColor = UIColor.brandBorder.cgColor
    }
}
