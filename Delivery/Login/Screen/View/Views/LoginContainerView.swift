//
//  LoginContainerView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 28.11.2026.
//

import UIKit

protocol LoginContainerDelegate: AnyObject {

    // MARK: - Public methods

    func loginContainerDidTapContinue()
    func loginContinerNicknameDidChange(_ value: String)
}

final class LoginContainerView: UIView {

    // MARK: - View

    private lazy var loginLabel: UILabel = {
        let label = UILabel()
        label.text = "Вход по нику"
        label.font = .headline
        label.textColor = .ink
        return label
    }()

    private lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.text = "Пароль не нужен. Ник попадёт\nв историю действий.\nВаш ник"
        label.font = .caption1Regular
        label.textColor = .muted
        label.numberOfLines = 0
        return label
    }()

    private let textField = BaseTextField(
        icon: .personIcon.withTintColor(.faint),
        size: .normal,
        textContentType: .nickname,
        returnKeyType: .done
    )

    private lazy var continueButton: UIButton = {
        let button = CustomButton(buttonStyle: .primary, buttonSize: .normal)
        button.title = "Продолжить"
        button.image = UIImage(systemName: "arrow.right")?.withTintColor(.white)
        return button
    }()

    // MARK: - Public properties

    weak var delegate: LoginContainerDelegate? {
        didSet {
            textField.onTextChanged = { [weak self] text in
                self?.delegate?.loginContinerNicknameDidChange(text)
            }
        }
    }

    // MARK: - Init

    init() {
        super.init(frame: .zero)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Public methods

    func showError(_ title: String?) {
        textField.setMessage(title, style: .error)
    }

    // MARK: - Private methods

    private func setupUI() {
        backgroundColor = .white
        layer.borderWidth = 1
        layer.borderColor = UIColor.line.cgColor
        layer.cornerRadius = 16

        addSubview(loginLabel)
        addSubview(descriptionLabel)
        addSubview(textField)
        addSubview(continueButton)

        continueButton.addTarget(
            self,
            action: #selector(didTappedContinue),
            for: .touchUpInside
        )

        translatesAutoresizingMaskIntoConstraints = false
        loginLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        textField.translatesAutoresizingMaskIntoConstraints = false
        continueButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            loginLabel.topAnchor.constraint(equalTo: topAnchor, constant: 17),
            loginLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            loginLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),

            descriptionLabel.topAnchor.constraint(equalTo: loginLabel.bottomAnchor, constant: 9),
            descriptionLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),

            textField.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 10),
            textField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            textField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),

            continueButton.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 19),
            continueButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            continueButton.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -36),
            continueButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
        ])
    }

    @objc private func didTappedContinue() {
        delegate?.loginContainerDidTapContinue()
    }
}
