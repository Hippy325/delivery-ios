//
//  BaseTextField.swift
//  Delivery
//
//  Created by Tigran Garibyan on 28.11.2026.
//

import UIKit

final class BaseTextField: UIView {

    // MARK: - Nested types

    enum Size: CGFloat {
        case normal = 52
        case compact = 48
    }

    enum MessageStyle {
        case hint
        case success
        case error
    }

    // MARK: - View

    private let titleLabel = UILabel()
    private let messageLabel = UILabel()
    private let fieldContainer = UIView()
    private let contentStack = UIStackView()
    private let rootStack = UIStackView()
    private let iconImageView = UIImageView()
    private let textField = UITextField()

    // MARK: - Public properties

    var text: String {
        get { textField.text ?? "" }
        set { textField.text = newValue }
    }

    var title: String? {
        didSet {
            let hasTitle = !(title?.isEmpty ?? true)
            titleLabel.text = title
            titleLabel.isHidden = !hasTitle
            textField.accessibilityLabel = hasTitle ? title : placeholder
        }
    }

    var placeholder: String? {
        didSet {
            updatePlaceholder()
            let hasTitle = !(title?.isEmpty ?? true)
            textField.accessibilityLabel = hasTitle ? title : placeholder
        }
    }

    var icon: UIImage? {
        didSet {
            iconImageView.image = icon?.withRenderingMode(.alwaysTemplate)
            iconImageView.isHidden = icon == nil
        }
    }

    private(set) var message: String?
    private(set) var messageStyle: MessageStyle = .hint

    var isEnabled: Bool = true {
        didSet {
            textField.isEnabled = isEnabled
            alpha = isEnabled ? 1.0 : 0.5
            updateFieldAppearance()
        }
    }

    var keyboardType: UIKeyboardType = .default {
        didSet { textField.keyboardType = keyboardType }
    }

    var textContentType: UITextContentType? {
        didSet { textField.textContentType = textContentType }
    }

    var returnKeyType: UIReturnKeyType = .next {
        didSet { textField.returnKeyType = returnKeyType }
    }

    var autocapitalizationType: UITextAutocapitalizationType = .sentences {
        didSet { textField.autocapitalizationType = autocapitalizationType }
    }

    var autocorrectionType: UITextAutocorrectionType = .no {
        didSet { textField.autocorrectionType = autocorrectionType }
    }

    var clearButtonMode: UITextField.ViewMode = .never {
        didSet { textField.clearButtonMode = clearButtonMode }
    }

    var isSecureTextEntry: Bool = false {
        didSet { textField.isSecureTextEntry = isSecureTextEntry }
    }

    var isEditing: Bool {
        textField.isEditing
    }

    var onTextChanged: ((String) -> Void)?
    var onReturn: (() -> Void)?
    var onEditingBegan: (() -> Void)?
    var onEditingEnded: (() -> Void)?

    // MARK: - Private properties

    private let fieldSize: Size

    // MARK: - Init

    init(
        title: String? = nil,
        placeholder: String? = nil,
        icon: UIImage? = nil,
        size: Size = .normal,
        keyboardType: UIKeyboardType = .default,
        textContentType: UITextContentType? = nil,
        returnKeyType: UIReturnKeyType = .next
    ) {
        self.fieldSize = size
        super.init(frame: .zero)

        self.title = title
        self.placeholder = placeholder
        self.icon = icon
        self.keyboardType = keyboardType
        self.textContentType = textContentType
        self.returnKeyType = returnKeyType

        setupUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Public methods

    func setMessage(_ message: String?, style: MessageStyle = .hint) {
        let message = message?.isEmpty == false ? message : nil

        self.message = message
        self.messageStyle = style

        messageLabel.text = message
        messageLabel.isHidden = message == nil
        textField.accessibilityHint = message

        switch style {
        case .hint:
            messageLabel.textColor = .faint
        case .success:
            messageLabel.textColor = .success
        case .error:
            messageLabel.textColor = .danger
        }

        updateFieldAppearance()
    }

    func clearMessage() {
        setMessage(nil)
    }

    @discardableResult
    override func becomeFirstResponder() -> Bool {
        textField.becomeFirstResponder()
    }

    @discardableResult
    override func resignFirstResponder() -> Bool {
        textField.resignFirstResponder()
    }

    // MARK: - Private methods

    private func setupUI() {
        backgroundColor = .clear

        titleLabel.font = .caption1Medium
        titleLabel.textColor = .muted
        titleLabel.numberOfLines = 1
        titleLabel.isAccessibilityElement = false
        titleLabel.text = title
        titleLabel.isHidden = title?.isEmpty != false

        messageLabel.font = .caption2Regular
        messageLabel.textColor = .faint
        messageLabel.numberOfLines = 0
        messageLabel.isHidden = true
        messageLabel.isAccessibilityElement = false

        fieldContainer.backgroundColor = .surface
        fieldContainer.layer.cornerRadius = 14
        fieldContainer.layer.borderWidth = 1
        fieldContainer.layer.borderColor = UIColor.line.cgColor
        fieldContainer.clipsToBounds = true

        iconImageView.contentMode = .scaleAspectFit
        iconImageView.tintColor = .faint
        iconImageView.image = icon?.withRenderingMode(.alwaysTemplate)
        iconImageView.isHidden = icon == nil
        iconImageView.isUserInteractionEnabled = false
        iconImageView.translatesAutoresizingMaskIntoConstraints = false

        textField.font = .subheadRegular
        textField.textColor = .ink
        textField.tintColor = .primary
        textField.borderStyle = .none
        textField.backgroundColor = .clear
        textField.keyboardType = keyboardType
        textField.textContentType = textContentType
        textField.returnKeyType = returnKeyType
        textField.autocapitalizationType = autocapitalizationType
        textField.autocorrectionType = autocorrectionType
        textField.clearButtonMode = clearButtonMode
        textField.isSecureTextEntry = isSecureTextEntry
        textField.addTarget(self, action: #selector(editingChanged), for: .editingChanged)
        textField.delegate = self

        contentStack.axis = .horizontal
        contentStack.alignment = .center
        contentStack.spacing = 8
        contentStack.isLayoutMarginsRelativeArrangement = true
        contentStack.directionalLayoutMargins = NSDirectionalEdgeInsets(
            top: 0,
            leading: 16,
            bottom: 0,
            trailing: 16
        )
        contentStack.addArrangedSubview(iconImageView)
        contentStack.addArrangedSubview(textField)

        fieldContainer.addSubview(contentStack)

        rootStack.axis = .vertical
        rootStack.spacing = 8
        rootStack.alignment = .fill
        rootStack.addArrangedSubview(titleLabel)
        rootStack.addArrangedSubview(fieldContainer)
        rootStack.addArrangedSubview(messageLabel)

        addSubview(rootStack)

        contentStack.translatesAutoresizingMaskIntoConstraints = false
        rootStack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            iconImageView.widthAnchor.constraint(equalToConstant: 20),
            iconImageView.heightAnchor.constraint(equalToConstant: 20),

            fieldContainer.heightAnchor.constraint(equalToConstant: fieldSize.rawValue),

            contentStack.topAnchor.constraint(equalTo: fieldContainer.topAnchor),
            contentStack.leadingAnchor.constraint(equalTo: fieldContainer.leadingAnchor),
            contentStack.trailingAnchor.constraint(equalTo: fieldContainer.trailingAnchor),
            contentStack.bottomAnchor.constraint(equalTo: fieldContainer.bottomAnchor),

            rootStack.topAnchor.constraint(equalTo: topAnchor),
            rootStack.leadingAnchor.constraint(equalTo: leadingAnchor),
            rootStack.trailingAnchor.constraint(equalTo: trailingAnchor),
            rootStack.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        updatePlaceholder()
        textField.accessibilityLabel = title?.isEmpty == false ? title : placeholder
    }

    private func updatePlaceholder() {
        guard let placeholder, !placeholder.isEmpty else {
            textField.attributedPlaceholder = nil
            return
        }

        textField.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [
                .foregroundColor: UIColor.faint,
                .font: UIFont.subheadRegular
            ]
        )
    }

    private func updateFieldAppearance() {
        if messageStyle == .error, message != nil {
            fieldContainer.layer.borderColor = UIColor.danger.cgColor
        } else if textField.isFirstResponder {
            fieldContainer.layer.borderColor = UIColor.primary.cgColor
        } else {
            fieldContainer.layer.borderColor = UIColor.line.cgColor
        }
    }

    @objc private func editingChanged() {
        onTextChanged?(text)
    }
}

// MARK: - Extension UITextFieldDelegate

extension BaseTextField: UITextFieldDelegate {

    func textFieldDidBeginEditing(_ textField: UITextField) {
        updateFieldAppearance()
        onEditingBegan?()
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        updateFieldAppearance()
        onEditingEnded?()
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if let onReturn {
            onReturn()
            return false
        }

        textField.resignFirstResponder()
        return true
    }
}
