//
//  MainInfoView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 08.12.2026.
//

import UIKit

final class MainInfoView: UIView {

    // MARK: - Nested types

    private final class StatView: UIView {

        // MARK: - View

        private let valueLabel: UILabel = {
            let label = UILabel()
            label.font = .font(22, weight: .demibold)
            label.textColor = .white
            return label
        }()

        private let captionLabel: UILabel = {
            let label = UILabel()
            label.font = .font(14, weight: .regular)
            label.textColor = .primaryMuted
            label.numberOfLines = 0
            return label
        }()

        private lazy var contentStackView: UIStackView = {
            let stackView = UIStackView(arrangedSubviews: [valueLabel, captionLabel])
            stackView.axis = .vertical
            stackView.alignment = .leading
            stackView.spacing = 4
            return stackView
        }()

        // MARK: - Init

        init() {
            super.init(frame: .zero)
            addSubview(contentStackView)
            contentStackView.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([
                contentStackView.topAnchor.constraint(equalTo: topAnchor),
                contentStackView.leadingAnchor.constraint(equalTo: leadingAnchor),
                contentStackView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor),
                contentStackView.bottomAnchor.constraint(equalTo: bottomAnchor)
            ])
        }

        required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }

        // MARK: - Public methods

        func configure(value: String, caption: String) {
            valueLabel.text = value
            captionLabel.text = caption
        }
    }

    // MARK: - View

    private lazy var todayLabel: UILabel = {
        let label = UILabel()
        label.attributedText = NSAttributedString(
            string: "СЕГОДНЯ",
            attributes: [
                .font: UIFont.font(12, weight: .demibold),
                .foregroundColor: UIColor.primaryLight,
                .kern: 1
            ]
        )
        return label
    }()

    private lazy var ordersLabel: UILabel = {
        let label = UILabel()
        label.font = .font(14, weight: .medium)
        label.textColor = .white
        label.textAlignment = .right
        return label
    }()

    private lazy var amountLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.numberOfLines = 1
        label.font = .font(36, weight: .demibold)
        return label
    }()

    private lazy var subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Сумма активных заказов за день"
        label.font = .font(14, weight: .regular)
        label.textColor = .primaryLight
        label.numberOfLines = 0
        return label
    }()

    private let clientsStatView = StatView()
    private let canceledStatView = StatView()
    private let averageStatView = StatView()

    private lazy var topRowStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [todayLabel, ordersLabel])
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.distribution = .equalSpacing
        return stackView
    }()

    private lazy var statsStackView: UIStackView = {
        let stackView = UIStackView(
            arrangedSubviews: [clientsStatView, canceledStatView, averageStatView]
        )
        stackView.axis = .horizontal
        stackView.alignment = .top
        stackView.distribution = .fill
        stackView.spacing = 0
        return stackView
    }()

    private lazy var contentStackView: UIStackView = {
        let stackView = UIStackView(
            arrangedSubviews: [
                topRowStackView,
                amountLabel,
                subtitleLabel,
                statsStackView
            ]
        )
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.spacing = 0
        stackView.setCustomSpacing(14, after: topRowStackView)
        stackView.setCustomSpacing(8, after: amountLabel)
        stackView.setCustomSpacing(16, after: subtitleLabel)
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

    init() {
        super.init(frame: .zero)
        setupUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Public methods

    func configure(
        ordersCount: Int,
        totalAmount: Int,
        clientsCount: Int,
        canceledCount: Int,
        averageCheck: Int
    ) {
        let ordersWord = Pluralizer.pluralized(
            ordersCount,
            one: "заказ",
            few: "заказа",
            many: "заказов"
        )
        ordersLabel.text = "\(ordersCount) \(ordersWord)"

        amountLabel.text = formatAmount(totalAmount)

        let clientsWord = Pluralizer.pluralized(
            clientsCount,
            one: "клиент",
            few: "клиента",
            many: "клиентов"
        )
        clientsStatView.configure(
            value: "\(clientsCount)",
            caption: clientsWord
        )
        canceledStatView.configure(
            value: "\(canceledCount)",
            caption: "отменён"
        )
        averageStatView.configure(
            value: formatAmount(averageCheck),
            caption: "средний чек"
        )
    }

    // MARK: - Private methods

    private func setupUI() {
        backgroundColor = .primary
        layer.cornerRadius = 26
        layer.cornerCurve = .continuous
        clipsToBounds = true
        setContentHuggingPriority(.required, for: .vertical)

        addSubview(contentStackView)
        contentStackView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            contentStackView.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            contentStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 18),
            contentStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -18),
            contentStackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -32),

            clientsStatView.widthAnchor.constraint(
                equalTo: statsStackView.widthAnchor,
                multiplier: 0.29
            ),
            canceledStatView.widthAnchor.constraint(
                equalTo: statsStackView.widthAnchor,
                multiplier: 0.25
            )
        ])

        amountLabel.text = formatAmount(0)
        clientsStatView.configure(value: "0", caption: "клиентов")
        canceledStatView.configure(value: "0", caption: "отменён")
        averageStatView.configure(value: formatAmount(0), caption: "средний чек")
    }

    private func formatAmount(_ amount: Int) -> String {
        let string = Self.amountFormatter.string(from: NSNumber(value: amount))
            ?? String(amount)
        return "\(string) ₽"
    }
}
