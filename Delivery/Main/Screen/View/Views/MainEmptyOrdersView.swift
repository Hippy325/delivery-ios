//
//  MainEmptyOrdersView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 16.12.2026.
//

import UIKit

final class MainEmptyOrdersView: UIView {

    // MARK: - View

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Сегодня заказов не было"
        label.font = .font(15, weight: .medium)
        label.textColor = .muted
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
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
        backgroundColor = .surface
        layer.cornerRadius = 20
        layer.cornerCurve = .continuous
        layer.borderWidth = 1
        layer.borderColor = UIColor.line.cgColor
        heightAnchor.constraint(equalToConstant: 98).isActive = true

        addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
        ])
    }
}
