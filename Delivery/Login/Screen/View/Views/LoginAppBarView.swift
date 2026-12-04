//
//  LoginAppBarView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 28.11.2026.
//

import UIKit

final class LoginAppBarView: UIView {

    // MARK: - View

    private lazy var iconView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = .bagIcon.withTintColor(.white)
        return imageView
    }()

    private lazy var iconContainerView: UIView = {
        let view = UIView()
        view.backgroundColor = .primary
        view.layer.cornerRadius = 10
        return view
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Доставка"
        label.font = .title3
        label.textColor = .ink
        return label
    }()

    // MARK: - Init

    init() {
        super.init(frame: .zero)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Private methods

    private func setupUI() {
        addSubview(iconContainerView)
        addSubview(titleLabel)
        iconContainerView.addSubview(iconView)

        translatesAutoresizingMaskIntoConstraints = false
        iconContainerView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        iconView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            iconContainerView.heightAnchor.constraint(equalToConstant: 42),
            iconContainerView.widthAnchor.constraint(equalToConstant: 42),
            iconContainerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            iconContainerView.topAnchor.constraint(equalTo: topAnchor),
            iconContainerView.bottomAnchor.constraint(equalTo: bottomAnchor),

            iconView.centerXAnchor.constraint(equalTo: iconContainerView.centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: iconContainerView.centerYAnchor),

            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            titleLabel.leadingAnchor.constraint(
                equalTo: iconContainerView.trailingAnchor,
                constant: 10
            )
        ])
    }
}
