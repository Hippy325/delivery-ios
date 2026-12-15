//
//  MainOrdersHeaderView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 14.12.2026.
//

import UIKit

final class MainOrdersHeaderView: UIView {

    // MARK: - View

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Последние заказы"
        label.font = .font(17, weight: .demibold)
        label.textColor = .ink
        label.numberOfLines = 1
        return label
    }()

    // MARK: - Public properties

    let allButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Все", for: .normal)
        button.setTitleColor(.primary, for: .normal)
        button.titleLabel?.font = .font(13, weight: .medium)
        return button
    }()

    // MARK: - Init

    init() {
        super.init(frame: .zero)
        setupUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Private methods

    private func setupUI() {
        addSubview(titleLabel)
        addSubview(allButton)

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        allButton.translatesAutoresizingMaskIntoConstraints = false

        allButton.setContentHuggingPriority(.required, for: .horizontal)
        allButton.setContentCompressionResistancePriority(.required, for: .horizontal)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor),

            allButton.leadingAnchor.constraint(
                greaterThanOrEqualTo: titleLabel.trailingAnchor,
                constant: 8
            ),
            allButton.trailingAnchor.constraint(equalTo: trailingAnchor),
            allButton.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor)
        ])
    }
}
