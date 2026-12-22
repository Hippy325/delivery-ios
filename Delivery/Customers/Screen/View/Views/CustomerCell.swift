//
//  CustomerCell.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import UIKit

final class CustomerCell: UITableViewCell {

    // MARK: - Nested types

    private enum AvatarStyle: Int, CaseIterable {
        case orange
        case blue
        case green
        case purple

        var backgroundColor: UIColor {
            switch self {
            case .orange: return .primarySoft
            case .blue:   return UIColor(hex: "#E8F1FF")
            case .green:  return .successSoft
            case .purple: return UIColor(hex: "#F3E8FF")
            }
        }

        var textColor: UIColor {
            switch self {
            case .orange: return .primaryDark
            case .blue:   return UIColor(hex: "#2D6CDF")
            case .green:  return .success
            case .purple: return UIColor(hex: "#7C3AED")
            }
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

    private let avatarView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 23
        return view
    }()

    private let avatarLabel: UILabel = {
        let label = UILabel()
        label.font = .font(17, weight: .demibold)
        label.textAlignment = .center
        return label
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .font(15, weight: .demibold)
        label.textColor = .ink
        label.numberOfLines = 1
        return label
    }()

    private let phoneLabel: UILabel = {
        let label = UILabel()
        label.font = .font(12, weight: .regular)
        label.textColor = .muted
        label.numberOfLines = 1
        return label
    }()

    private let addressLabel: UILabel = {
        let label = UILabel()
        label.font = .font(11, weight: .regular)
        label.textColor = .faint
        label.numberOfLines = 1
        return label
    }()

    private let amountLabel: UILabel = {
        let label = UILabel()
        label.font = .font(14, weight: .demibold)
        label.textColor = .ink
        label.textAlignment = .right
        label.numberOfLines = 1
        return label
    }()

    private let ordersLabel: UILabel = {
        let label = UILabel()
        label.font = .font(11, weight: .regular)
        label.textColor = .muted
        label.textAlignment = .right
        label.numberOfLines = 1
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

    private lazy var rightStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [amountLabel, ordersLabel])
        stackView.axis = .vertical
        stackView.alignment = .trailing
        stackView.spacing = 4
        return stackView
    }()

    // MARK: - Private properties

    private static let amountFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        formatter.maximumFractionDigits = 0
        return formatter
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

    func configure(_ customer: CustomerItem) {
        let style = AvatarStyle.allCases[
            max(customer.id - 1, 0) % AvatarStyle.allCases.count
        ]

        let initial = customer.name
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .first
            .map { String($0).uppercased() } ?? "?"

        avatarLabel.text = initial
        avatarView.backgroundColor = style.backgroundColor
        avatarLabel.textColor = style.textColor

        nameLabel.text = customer.name
        phoneLabel.text = customer.phone
        addressLabel.text = customer.address ?? "Адрес не сохранён"
        amountLabel.text = formatAmount(customer.totalAmount)

        let ordersWord = Pluralizer.pluralized(
            customer.ordersCount,
            one: "заказ",
            few: "заказа",
            many: "заказов"
        )
        ordersLabel.text = "\(customer.ordersCount) \(ordersWord)"
    }

    // MARK: - Private methods

    private func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear

        contentView.addSubview(cardView)
        cardView.addSubview(avatarView)
        avatarView.addSubview(avatarLabel)
        cardView.addSubview(nameLabel)
        cardView.addSubview(phoneLabel)
        cardView.addSubview(addressLabel)
        cardView.addSubview(rightStackView)
        cardView.addSubview(chevronImageView)

        cardView.translatesAutoresizingMaskIntoConstraints = false
        avatarView.translatesAutoresizingMaskIntoConstraints = false
        avatarLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        phoneLabel.translatesAutoresizingMaskIntoConstraints = false
        addressLabel.translatesAutoresizingMaskIntoConstraints = false
        rightStackView.translatesAutoresizingMaskIntoConstraints = false
        chevronImageView.translatesAutoresizingMaskIntoConstraints = false

        amountLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        ordersLabel.setContentCompressionResistancePriority(.required, for: .horizontal)

        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            cardView.heightAnchor.constraint(equalToConstant: 78),

            avatarView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 14),
            avatarView.centerYAnchor.constraint(equalTo: cardView.centerYAnchor),
            avatarView.widthAnchor.constraint(equalToConstant: 46),
            avatarView.heightAnchor.constraint(equalToConstant: 46),

            avatarLabel.centerXAnchor.constraint(equalTo: avatarView.centerXAnchor),
            avatarLabel.centerYAnchor.constraint(equalTo: avatarView.centerYAnchor),

            nameLabel.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 12),
            nameLabel.leadingAnchor.constraint(equalTo: avatarView.trailingAnchor, constant: 8),
            nameLabel.trailingAnchor.constraint(
                lessThanOrEqualTo: rightStackView.leadingAnchor,
                constant: -8
            ),

            phoneLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 2),
            phoneLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            phoneLabel.trailingAnchor.constraint(
                lessThanOrEqualTo: rightStackView.leadingAnchor,
                constant: -8
            ),

            addressLabel.topAnchor.constraint(equalTo: phoneLabel.bottomAnchor, constant: 3),
            addressLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            addressLabel.trailingAnchor.constraint(
                lessThanOrEqualTo: rightStackView.leadingAnchor,
                constant: -8
            ),
            addressLabel.bottomAnchor.constraint(
                lessThanOrEqualTo: cardView.bottomAnchor,
                constant: -12
            ),

            rightStackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 12),
            rightStackView.trailingAnchor.constraint(
                equalTo: chevronImageView.leadingAnchor,
                constant: -12
            ),

            chevronImageView.trailingAnchor.constraint(
                equalTo: cardView.trailingAnchor,
                constant: -9
            ),
            chevronImageView.centerYAnchor.constraint(equalTo: cardView.centerYAnchor),
            chevronImageView.widthAnchor.constraint(equalToConstant: 16),
            chevronImageView.heightAnchor.constraint(equalToConstant: 16)
        ])
    }

    private func formatAmount(_ amount: Int) -> String {
        let string = Self.amountFormatter.string(from: NSNumber(value: amount))
            ?? String(amount)
        return "\(string) ₽"
    }
}
