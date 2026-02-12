import UIKit

class ComponentsViewController: UIViewController,
                                UIPickerViewDataSource,
                                UIPickerViewDelegate,
                                UITableViewDataSource {

    // MARK: - Data

    private let pickerOptions = ["Option A", "Option B", "Option C"]
    private let tableItems = ["First Item", "Second Item", "Third Item"]

    // MARK: - Mutable labels for controls

    private let sliderValueLabel = UILabel()
    private let stepperValueLabel = UILabel()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "UI Components"
        view.backgroundColor = .white
        setupLayout()
    }

    // MARK: - UXCam Screen Tagging
    // TODO: Add screen tagging
    // override func viewWillAppear(_ animated: Bool) {
    //     super.viewWillAppear(animated)
    //     UXCam.tagScreenName("Components")
    // }

    // MARK: - Layout

    private func setupLayout() {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(stack)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            stack.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -20),
            stack.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -40)
        ])

        // ── Buttons ──
        addSection(to: stack, title: "Buttons", isFirst: true)
        addButtonsSection(to: stack)

        // ── Text Inputs ──
        addSection(to: stack, title: "Text Inputs")
        addTextInputsSection(to: stack)

        // ── Controls ──
        addSection(to: stack, title: "Controls")
        addControlsSection(to: stack)

        // ── Selection ──
        addSection(to: stack, title: "Selection")
        addSelectionSection(to: stack)

        // ── Feedback ──
        addSection(to: stack, title: "Feedback")
        addFeedbackSection(to: stack)

        // ── Display ──
        addSection(to: stack, title: "Display")
        addDisplaySection(to: stack)
    }

    // MARK: - Section Header Helper

    private func addSection(to stack: UIStackView, title: String, isFirst: Bool = false) {
        let header = UIHelpers.makeSectionHeader(title: title)
        if !isFirst {
            stack.setCustomSpacing(24, after: stack.arrangedSubviews.last!)
        }
        stack.addArrangedSubview(header)
    }

    // MARK: - Buttons Section

    private func addButtonsSection(to stack: UIStackView) {
        // Primary
        let primaryButton = UIHelpers.makePrimaryButton(title: "Primary Button")
        stack.addArrangedSubview(primaryButton)

        // Secondary
        let secondaryButton = UIHelpers.makeSecondaryButton(title: "Secondary Button")
        stack.addArrangedSubview(secondaryButton)

        // Destructive
        let destructiveButton = UIButton(type: .system)
        destructiveButton.setTitle("Delete Item", for: .normal)
        destructiveButton.setTitleColor(.white, for: .normal)
        destructiveButton.backgroundColor = .brandDanger
        destructiveButton.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        destructiveButton.layer.cornerRadius = 12
        destructiveButton.translatesAutoresizingMaskIntoConstraints = false
        destructiveButton.heightAnchor.constraint(equalToConstant: 50).isActive = true
        stack.addArrangedSubview(destructiveButton)

        // Disabled
        let disabledButton = UIHelpers.makePrimaryButton(title: "Disabled Button")
        disabledButton.isEnabled = false
        disabledButton.alpha = 0.5
        stack.addArrangedSubview(disabledButton)

        // Small pill
        let pillButton = UIButton(type: .system)
        pillButton.setTitle("Pill Button", for: .normal)
        pillButton.setTitleColor(.white, for: .normal)
        pillButton.backgroundColor = .brandBlue
        pillButton.titleLabel?.font = .systemFont(ofSize: 14, weight: .semibold)
        pillButton.translatesAutoresizingMaskIntoConstraints = false
        pillButton.heightAnchor.constraint(equalToConstant: 34).isActive = true
        pillButton.layer.cornerRadius = 17
        pillButton.contentEdgeInsets = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 20)
        stack.addArrangedSubview(pillButton)
    }

    // MARK: - Text Inputs Section

    private func addTextInputsSection(to stack: UIStackView) {
        // Standard
        let nameField = UIHelpers.makeTextField(placeholder: "Enter your name")
        stack.addArrangedSubview(nameField)

        // Secure
        let passwordField = UIHelpers.makeTextField(placeholder: "Password")
        passwordField.isSecureTextEntry = true
        stack.addArrangedSubview(passwordField)

        // Clear button
        let searchField = UIHelpers.makeTextField(placeholder: "Search...")
        searchField.clearButtonMode = .whileEditing
        stack.addArrangedSubview(searchField)

        // Multi-line text view
        let textView = UITextView()
        textView.text = "This is a multi-line text view. You can type multiple lines of text here."
        textView.font = .systemFont(ofSize: 16)
        textView.backgroundColor = .brandSurface
        textView.layer.cornerRadius = 10
        textView.layer.borderWidth = 1
        textView.layer.borderColor = UIColor.brandBorder.cgColor
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.heightAnchor.constraint(equalToConstant: 100).isActive = true
        stack.addArrangedSubview(textView)
    }

    // MARK: - Controls Section

    private func addControlsSection(to stack: UIStackView) {
        // Switch + label
        let switchControl = UISwitch()
        switchControl.addTarget(self, action: #selector(notificationsSwitchToggled(_:)), for: .valueChanged)

        let switchLabel = UILabel()
        switchLabel.text = "Enable notifications"
        switchLabel.font = .systemFont(ofSize: 16)
        switchLabel.textColor = .brandDarkText

        let switchStack = UIStackView(arrangedSubviews: [switchControl, switchLabel])
        switchStack.axis = .horizontal
        switchStack.spacing = 12
        switchStack.alignment = .center
        stack.addArrangedSubview(switchStack)

        // Slider + value label
        sliderValueLabel.text = "50"
        sliderValueLabel.font = .systemFont(ofSize: 16)
        sliderValueLabel.textColor = .brandDarkText
        sliderValueLabel.setContentHuggingPriority(.required, for: .horizontal)

        let slider = UISlider()
        slider.minimumValue = 0
        slider.maximumValue = 100
        slider.value = 50
        slider.minimumTrackTintColor = .brandBlue
        slider.addTarget(self, action: #selector(sliderValueChanged(_:)), for: .valueChanged)

        let sliderStack = UIStackView(arrangedSubviews: [slider, sliderValueLabel])
        sliderStack.axis = .horizontal
        sliderStack.spacing = 12
        sliderStack.alignment = .center
        stack.addArrangedSubview(sliderStack)

        // Stepper + value label
        stepperValueLabel.text = "3"
        stepperValueLabel.font = .systemFont(ofSize: 16)
        stepperValueLabel.textColor = .brandDarkText

        let stepper = UIStepper()
        stepper.minimumValue = 0
        stepper.maximumValue = 20
        stepper.value = 3
        stepper.addTarget(self, action: #selector(stepperValueChanged(_:)), for: .valueChanged)

        let stepperStack = UIStackView(arrangedSubviews: [stepper, stepperValueLabel])
        stepperStack.axis = .horizontal
        stepperStack.spacing = 12
        stepperStack.alignment = .center
        stack.addArrangedSubview(stepperStack)

        // Segmented control
        let segmentedControl = UISegmentedControl(items: ["Daily", "Weekly", "Monthly"])
        segmentedControl.selectedSegmentIndex = 0
        segmentedControl.selectedSegmentTintColor = .brandBlue
        stack.addArrangedSubview(segmentedControl)
    }

    // MARK: - Selection Section

    private func addSelectionSection(to stack: UIStackView) {
        // Date picker
        let datePicker = UIDatePicker()
        datePicker.preferredDatePickerStyle = .compact
        datePicker.datePickerMode = .date
        stack.addArrangedSubview(datePicker)

        // Picker view
        let pickerView = UIPickerView()
        pickerView.dataSource = self
        pickerView.delegate = self
        pickerView.translatesAutoresizingMaskIntoConstraints = false
        pickerView.heightAnchor.constraint(equalToConstant: 120).isActive = true
        stack.addArrangedSubview(pickerView)
    }

    // MARK: - Feedback Section

    private func addFeedbackSection(to stack: UIStackView) {
        // Activity indicator + label
        let spinner = UIActivityIndicatorView(style: .medium)
        spinner.startAnimating()

        let loadingLabel = UILabel()
        loadingLabel.text = "Loading..."
        loadingLabel.font = .systemFont(ofSize: 16)
        loadingLabel.textColor = .brandDarkText

        let loadingStack = UIStackView(arrangedSubviews: [spinner, loadingLabel])
        loadingStack.axis = .horizontal
        loadingStack.spacing = 8
        loadingStack.alignment = .center
        stack.addArrangedSubview(loadingStack)

        // Progress view + label
        let progressView = UIProgressView(progressViewStyle: .default)
        progressView.progress = 0.65
        progressView.progressTintColor = .brandBlue
        stack.addArrangedSubview(progressView)

        let progressLabel = UILabel()
        progressLabel.text = "65% Complete"
        progressLabel.font = .systemFont(ofSize: 14)
        progressLabel.textColor = .brandMutedText
        stack.addArrangedSubview(progressLabel)

        // Show Alert button
        let alertButton = UIHelpers.makePrimaryButton(title: "Show Alert")
        alertButton.addTarget(self, action: #selector(showAlertTapped), for: .touchUpInside)
        stack.addArrangedSubview(alertButton)
    }

    // MARK: - Display Section

    private func addDisplaySection(to stack: UIStackView) {
        // Embedded table view
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.isScrollEnabled = false
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.heightAnchor.constraint(equalToConstant: 150).isActive = true
        stack.addArrangedSubview(tableView)

        // Image view with SF Symbol
        let imageView = UIImageView(image: UIImage(systemName: "photo.on.rectangle.angled"))
        imageView.tintColor = .brandBlueDark
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.heightAnchor.constraint(equalToConstant: 80).isActive = true
        stack.addArrangedSubview(imageView)

        // Attributed text label
        let attributedLabel = UILabel()
        let attributedText = NSMutableAttributedString()
        attributedText.append(NSAttributedString(
            string: "Bold and ",
            attributes: [
                .font: UIFont.boldSystemFont(ofSize: 16),
                .foregroundColor: UIColor.brandDarkText
            ]
        ))
        attributedText.append(NSAttributedString(
            string: "regular text",
            attributes: [
                .font: UIFont.systemFont(ofSize: 16),
                .foregroundColor: UIColor.brandDarkText
            ]
        ))
        attributedText.append(NSAttributedString(
            string: " mixed together",
            attributes: [
                .font: UIFont.systemFont(ofSize: 16),
                .foregroundColor: UIColor.brandMutedText
            ]
        ))
        attributedLabel.attributedText = attributedText
        stack.addArrangedSubview(attributedLabel)

        // Colored squares
        let blueSquare = makeColorSquare(color: .brandBlue)
        let greenSquare = makeColorSquare(color: .brandSuccess)
        let redSquare = makeColorSquare(color: .brandDanger)

        let squaresStack = UIStackView(arrangedSubviews: [blueSquare, greenSquare, redSquare])
        squaresStack.axis = .horizontal
        squaresStack.spacing = 12
        squaresStack.alignment = .center

        // Wrap in a container to center the stack
        let squaresContainer = UIStackView(arrangedSubviews: [squaresStack])
        squaresContainer.axis = .horizontal
        squaresContainer.alignment = .center
        squaresContainer.distribution = .equalCentering
        stack.addArrangedSubview(squaresContainer)
    }

    private func makeColorSquare(color: UIColor) -> UIView {
        let square = UIView()
        square.backgroundColor = color
        square.layer.cornerRadius = 8
        square.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            square.widthAnchor.constraint(equalToConstant: 40),
            square.heightAnchor.constraint(equalToConstant: 40)
        ])
        return square
    }

    // MARK: - Actions

    @objc private func notificationsSwitchToggled(_ sender: UISwitch) {
        print("Notifications toggled: \(sender.isOn)")

        // MARK: - UXCam Custom Event
        // TODO: Log notification toggle with current state
        // UXCam.logEvent("notifications_toggled", withProperties: ["enabled": sender.isOn])
    }

    @objc private func sliderValueChanged(_ sender: UISlider) {
        sliderValueLabel.text = String(Int(sender.value))

        // MARK: - UXCam Custom Event
        // TODO: Log slider value change
        // UXCam.logEvent("slider_changed", withProperties: ["value": Int(sender.value)])
    }

    @objc private func stepperValueChanged(_ sender: UIStepper) {
        stepperValueLabel.text = String(Int(sender.value))

        // MARK: - UXCam Custom Event
        // TODO: Log stepper value change
        // UXCam.logEvent("stepper_changed", withProperties: ["value": Int(sender.value)])
    }

    @objc private func showAlertTapped() {
        // MARK: - UXCam Custom Event
        // TODO: Log alert display event
        // UXCam.logEvent("show_alert_tapped")

        let alert = UIAlertController(title: "Alert", message: "This is a sample alert with two actions.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }

    // MARK: - UIPickerViewDataSource

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return pickerOptions.count
    }

    // MARK: - UIPickerViewDelegate

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return pickerOptions[row]
    }

    // MARK: - UITableViewDataSource

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tableItems.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        cell.textLabel?.text = tableItems[indexPath.row]
        return cell
    }
}
