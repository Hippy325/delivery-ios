//
//  MainOrderCell.swift
//  Delivery
//
//  Created by Tigran Garibyan on 14.12.2026.
//

import UIKit

final class MainOrderCell: UITableViewCell {

    // MARK: - Nested types

    private final class BadgeLabel: UILabel {

        var insets = UIEdgeInsets(top: 0, left: 6, bottom: 0, right: 6)

        override init(frame: CGRect) {
            super.init(frame: frame)
            textAlignment = .center
            numberOfLines = 1
        }

        @available(*, unavailable)
        required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }

        override var intrinsicContentSize: CGSize {
            let size = super.intrinsicContentSize
            return CGSize(
                width: size.width + insets.left + insets.right,
                height: size.height + insets.top + insets.bottom
            )
        }

        override func drawText(in rect: CGRect) {
            super.drawText(in: rect.inset(by: insets))
        }
    }

    // MARK: - View

    private let cardView: UIView = {
        let view = UIView()
        view.backgroundColor = .surface
        view.layer.cornerRadius = 20
        view.layer.cornerCurve = .continuous
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.line.cgColor
        return view
    }()

    private let orderNumberLabel = BadgeLabel(frame: .zero)
    private let statusLabel = BadgeLabel(frame: .zero)

    private let timeLabel: UILabel = {
        let label = UILabel()
        label.font = .font(11, weight: .regular)
        label.textColor = .faint
        label.textAlignment = .right
        return label
    }()

    private let clientLabel: UILabel = {
        let label = UILabel()
        label.font = .font(15, weight: .demibold)
        label.textColor = .ink
        label.numberOfLines = 1
        return label
    }()

    private let amountLabel: UILabel = {
        let label = UILabel()
        label.font = .font(17, weight: .demibold)
        label.textColor = .ink
        label.textAlignment = .right
        label.numberOfLines = 1
        return label
    }()

    private let locationImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = .locationIcon.withRenderingMode(.alwaysTemplate)
        imageView.tintColor = .faint
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private let addressLabel: UILabel = {
        let label = UILabel()
        label.font = .font(12, weight: .regular)
        label.textColor = .muted
        label.numberOfLines = 1
        return label
    }()

    private lazy var badgesStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [orderNumberLabel, statusLabel])
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = 8
        return stackView
    }()

    private lazy var addressStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [locationImageView, addressLabel])
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = 4
        return stackView
    }()

    // MARK: - Init

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Public methods

    func configure(_ order: MainOrder) {
        let statusTitle: String
        let statusBackgroundColor: UIColor
        let statusTextColor: UIColor
        let amountTextColor: UIColor

        switch order.status {
        case .active:
            statusTitle = "Активен"
            statusBackgroundColor = .successSoft
            statusTextColor = .success
            amountTextColor = .ink

        case .canceled:
            statusTitle = "Отменён"
            statusBackgroundColor = .dangerSoft
            statusTextColor = .danger
            amountTextColor = .faint
        }

        orderNumberLabel.text = "№ \(order.number)"
        statusLabel.text = statusTitle
        statusLabel.backgroundColor = statusBackgroundColor
        statusLabel.textColor = statusTextColor
        timeLabel.text = order.time
        clientLabel.text = order.clientName
        amountLabel.text = order.amount
        amountLabel.textColor = amountTextColor
        addressLabel.text = order.address
    }

    // MARK: - Private methods

    private func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear

        orderNumberLabel.font = .font(11, weight: .demibold)
        orderNumberLabel.textColor = .primaryDark
        orderNumberLabel.backgroundColor = .primarySoft
        orderNumberLabel.layer.cornerRadius = 8
        orderNumberLabel.layer.masksToBounds = true

        statusLabel.font = .font(11, weight: .medium)
        statusLabel.layer.cornerRadius = 9.5
        statusLabel.layer.masksToBounds = true

        amountLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        timeLabel.setContentCompressionResistancePriority(.required, for: .horizontal)

        contentView.addSubview(cardView)
        cardView.addSubview(badgesStackView)
        cardView.addSubview(timeLabel)
        cardView.addSubview(clientLabel)
        cardView.addSubview(amountLabel)
        cardView.addSubview(addressStackView)

        cardView.translatesAutoresizingMaskIntoConstraints = false
        badgesStackView.translatesAutoresizingMaskIntoConstraints = false
        timeLabel.translatesAutoresizingMaskIntoConstraints = false
        clientLabel.translatesAutoresizingMaskIntoConstraints = false
        amountLabel.translatesAutoresizingMaskIntoConstraints = false
        addressStackView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),

            orderNumberLabel.heightAnchor.constraint(equalToConstant: 19),
            statusLabel.heightAnchor.constraint(equalToConstant: 19),

            badgesStackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 14),
            badgesStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 14),
            badgesStackView.trailingAnchor.constraint(
                lessThanOrEqualTo: timeLabel.leadingAnchor,
                constant: -8
            ),

            timeLabel.centerYAnchor.constraint(equalTo: badgesStackView.centerYAnchor),
            timeLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -14),

            clientLabel.topAnchor.constraint(equalTo: badgesStackView.bottomAnchor, constant: 8),
            clientLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 14),
            clientLabel.trailingAnchor.constraint(
                lessThanOrEqualTo: amountLabel.leadingAnchor,
                constant: -8
            ),

            amountLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -14),
            amountLabel.firstBaselineAnchor.constraint(equalTo: clientLabel.firstBaselineAnchor),

            addressStackView.topAnchor.constraint(equalTo: clientLabel.bottomAnchor, constant: 6),
            addressStackView.topAnchor.constraint(
                greaterThanOrEqualTo: amountLabel.bottomAnchor,
                constant: 4
            ),
            addressStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 14),
            addressStackView.trailingAnchor.constraint(
                lessThanOrEqualTo: cardView.trailingAnchor,
                constant: -14
            ),
            addressStackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -17),

            locationImageView.widthAnchor.constraint(equalToConstant: 14),
            locationImageView.heightAnchor.constraint(equalToConstant: 14)
        ])
    }
}
