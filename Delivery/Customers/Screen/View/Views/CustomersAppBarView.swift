//
//  CustomersAppBarView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import UIKit

final class CustomersAppBarView: UIView {

    // MARK: - View

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.attributedText = NSAttributedString(
            string: "Клиенты",
            attributes: [
                .font: UIFont.font(28, weight: .demibold),
                .foregroundColor: UIColor.ink,
                .kern: -0.7
            ]
        )
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.font = .font(12, weight: .regular)
        label.textColor = .muted
        label.numberOfLines = 1
        return label
    }()

    // MARK: - Public properties

    let sortButton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .surface
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.line.cgColor
        button.layer.cornerRadius = 20
        button.tintColor = .ink
        button.setImage(
            .filterIcon.withRenderingMode(.alwaysTemplate),
            for: .normal
        )
        button.accessibilityLabel = "Сортировка"
        return button
    }()

    // MARK: - Init

    init() {
        super.init(frame: .zero)
        setupUI()
        configure(totalCount: 0, addressesCount: 0)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Public methods

    func configure(totalCount: Int, addressesCount: Int) {
        let customersWord = Pluralizer.pluralized(
            totalCount,
            one: "клиент",
            few: "клиента",
            many: "клиентов"
        )
        let addressesWord = Pluralizer.pluralized(
            addressesCount,
            one: "с адресом",
            few: "с адресами",
            many: "с адресами"
        )
        subtitleLabel.text = "\(totalCount) \(customersWord) · \(addressesCount) \(addressesWord)"
    }

    // MARK: - Private methods

    private func setupUI() {
        addSubview(titleLabel)
        addSubview(subtitleLabel)
        addSubview(sortButton)

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        sortButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.trailingAnchor.constraint(
                lessThanOrEqualTo: sortButton.leadingAnchor,
                constant: -12
            ),

            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            subtitleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            subtitleLabel.trailingAnchor.constraint(
                lessThanOrEqualTo: sortButton.leadingAnchor,
                constant: -12
            ),
            subtitleLabel.bottomAnchor.constraint(equalTo: bottomAnchor),

            sortButton.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor),
            sortButton.trailingAnchor.constraint(equalTo: trailingAnchor),
            sortButton.widthAnchor.constraint(equalToConstant: 40),
            sortButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
}
