//
//  MainRegularClientsView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 14.12.2026.
//

import UIKit

final class MainRegularClientsView: UIView {

    // MARK: - View

    private let iconContainerView: UIView = {
        let view = UIView()
        view.backgroundColor = .surface
        view.layer.cornerRadius = 12
        view.layer.cornerCurve = .continuous
        return view
    }()

    private let iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = .usersIcon.withRenderingMode(.alwaysTemplate)
        imageView.tintColor = .primary
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .font(14, weight: .demibold)
        label.textColor = .ink
        label.numberOfLines = 1
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Заказывали больше одного раза"
        label.font = .font(11, weight: .regular)
        label.textColor = .muted
        label.numberOfLines = 0
        return label
    }()

    private let chevronImageView: UIImageView = {
        let imageView = UIImageView()
        let configuration = UIImage.SymbolConfiguration(pointSize: 13, weight: .medium)
        imageView.image = UIImage(
            systemName: "chevron.right",
            withConfiguration: configuration
        )
        imageView.tintColor = .faint
        imageView.contentMode = .center
        return imageView
    }()

    private lazy var textStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        stackView.axis = .vertical
        stackView.alignment = .leading
        stackView.spacing = 3
        return stackView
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

    // MARK: - Public methods

    func configure(clientsCount: Int) {
        let clientsWord = Pluralizer.pluralized(
            clientsCount,
            one: "постоянный клиент",
            few: "постоянных клиента",
            many: "постоянных клиентов"
        )
        titleLabel.text = "\(clientsCount) \(clientsWord)"
    }

    // MARK: - Private methods

    private func setupUI() {
        backgroundColor = .primaryPale
        layer.cornerRadius = 18
        layer.cornerCurve = .continuous
        layer.borderWidth = 1
        layer.borderColor = UIColor.primaryBorder.cgColor
        heightAnchor.constraint(equalToConstant: 66).isActive = true

        addSubview(iconContainerView)
        iconContainerView.addSubview(iconImageView)
        addSubview(textStackView)
        addSubview(chevronImageView)

        iconContainerView.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        textStackView.translatesAutoresizingMaskIntoConstraints = false
        chevronImageView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            iconContainerView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 14),
            iconContainerView.centerYAnchor.constraint(equalTo: centerYAnchor),
            iconContainerView.widthAnchor.constraint(equalToConstant: 38),
            iconContainerView.heightAnchor.constraint(equalToConstant: 38),

            iconImageView.centerXAnchor.constraint(equalTo: iconContainerView.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: iconContainerView.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 20),
            iconImageView.heightAnchor.constraint(equalToConstant: 20),

            textStackView.leadingAnchor.constraint(
                equalTo: iconContainerView.trailingAnchor,
                constant: 14
            ),
            textStackView.centerYAnchor.constraint(equalTo: centerYAnchor),
            textStackView.trailingAnchor.constraint(
                lessThanOrEqualTo: chevronImageView.leadingAnchor,
                constant: -8
            ),

            chevronImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
            chevronImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            chevronImageView.widthAnchor.constraint(equalToConstant: 16),
            chevronImageView.heightAnchor.constraint(equalToConstant: 16)
        ])

        configure(clientsCount: 0)
    }
}
