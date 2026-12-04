//
//  ViewController.swift
//  Delivery
//
//  Created by Tigran Garibyan on 14.11.2026.
//

import UIKit

final class ViewController: UIViewController {

    // MARK: - View

    private lazy var primaryButton = makeButton(
        style: .primary,
        size: .normal,
        title: "Новый заказ",
        icon: "plus"
    )

    private lazy var secondaryButton = makeButton(
        style: .secondary,
        size: .normal,
        title: "Клиент",
        icon: "person"
    )

    private lazy var dangerButton = makeButton(
        style: .danger,
        size: .small,
        title: "Отменить",
        icon: "xmark"
    )

    private lazy var softButton = makeButton(
        style: .soft,
        size: .small,
        title: "Удалить",
        icon: "trash"
    )

    private lazy var allItem = ItemView(title: "Все")
    private lazy var constantsItem = ItemView(title: "Постоянные")
    private lazy var nonAddressItem = ItemView(title: "Без адреса")

    private lazy var itemsStackView: UIStackView = {
        let view = UIStackView(arrangedSubviews: [
            allItem,
            constantsItem,
            nonAddressItem,
            UIView()
        ])
        view.axis = .horizontal
        view.spacing = 8
        view.alignment = .fill
        view.distribution = .fill
        return view
    }()

    private lazy var iconsTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Иконки"
        label.font = .headline
        label.textColor = .ink
        return label
    }()

    private lazy var iconsSubtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "24 px · stroke 1.8"
        label.font = .footnoteRegular
        label.textColor = .faint
        return label
    }()

    private lazy var iconsHeaderStackView: UIStackView = {
        let spacer = UIView()
        let stack = UIStackView(arrangedSubviews: [
            iconsTitleLabel,
            spacer,
            iconsSubtitleLabel
        ])
        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = 8
        return stack
    }()

    private lazy var iconsStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            iconsHeaderStackView,
            makeIconsRow(icons: iconRows[0]),
            makeIconsRow(icons: iconRows[1])
        ])
        stack.axis = .vertical
        stack.spacing = 8
        stack.alignment = .fill
        stack.distribution = .fill
        return stack
    }()

    private lazy var scrollView: UIScrollView = {
        let view = UIScrollView()
        view.showsVerticalScrollIndicator = false
        view.alwaysBounceVertical = true
        return view
    }()

    private lazy var stackView: UIStackView = {
        let view = UIStackView(arrangedSubviews: [
            primaryButton,
            secondaryButton,
            dangerButton,
            softButton
        ])
        view.axis = .vertical
        view.spacing = 12
        view.alignment = .fill
        view.distribution = .fill
        return view
    }()

    // MARK: - Private properties

    private let iconConfiguration = UIImage.SymbolConfiguration(
        pointSize: 18,
        weight: .medium
    )

    private lazy var filterItems: [ItemView] = [
        allItem,
        constantsItem,
        nonAddressItem
    ]

    private let allIcons: [UIImage] = [
        .homeIcon,
        .usersIcon,
        .bagIcon,
        .chartIcon,
        .searchIcon,
        .plusIcon,
        .locationIcon,
        .phoneIcon,
        .calendarIcon,
        .editIcon,
        .trashIcon,
        .filterIcon,
        .clockIcon,
        .personIcon,
        .shieldIcon,
        .mapIcon
    ]

    private lazy var iconRows: [[UIImage]] = [
        Array(allIcons.prefix(8)),
        Array(allIcons.dropFirst(8).prefix(8))
    ]

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .background
        view.addSubview(scrollView)
        scrollView.addSubview(stackView)

        let disabledButton = makeButton(
            style: .primary,
            size: .normal,
            title: "Недоступно",
            icon: "lock"
        )

        disabledButton.isEnabled = false
        stackView.addArrangedSubview(disabledButton)
        setupFilters()
        stackView.addArrangedSubview(itemsStackView)
        stackView.setCustomSpacing(24, after: itemsStackView)
        stackView.addArrangedSubview(iconsStackView)

        setupUI()
    }

    // MARK: - Private methods

    private func setupFilters() {
        filterItems.forEach {
            $0.addTarget(
                self,
                action: #selector(filterTapped(_:)),
                for: .touchUpInside
            )
        }

        allItem.isSelected = true
    }

    @objc private func filterTapped(_ sender: UIControl) {
        filterItems.forEach {
            $0.isSelected = ($0 === sender)
        }
    }

    private func setupUI() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false

        let contentGuide = scrollView.contentLayoutGuide
        let frameGuide = scrollView.frameLayoutGuide

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),

            stackView.topAnchor.constraint(equalTo: contentGuide.topAnchor, constant: 16),
            stackView.leadingAnchor.constraint(equalTo: contentGuide.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: contentGuide.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: contentGuide.bottomAnchor, constant: -16),

            stackView.widthAnchor.constraint(equalTo: frameGuide.widthAnchor, constant: -32)
        ])
    }

    private func makeButton(
        style: CustomButton.ButtonStyle,
        size: CustomButton.ButtonSize,
        title: String,
        icon: String
    ) -> CustomButton {
        let button = CustomButton(buttonStyle: style, buttonSize: size)
        button.title = title
        button.image = UIImage(
            systemName: icon,
            withConfiguration: iconConfiguration
        )
        return button
    }

    private func makeIconsRow(icons: [UIImage]) -> UIStackView {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 8
        stack.distribution = .fillEqually
        stack.alignment = .center

        icons.forEach {
            stack.addArrangedSubview(makeIconCell($0))
        }

        return stack
    }

    private func makeIconCell(_ image: UIImage) -> UIView {
        let container = UIView()

        let imageView = UIImageView(
            image: image.withRenderingMode(.alwaysTemplate)
        )
        imageView.tintColor = .ink
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(imageView)

        NSLayoutConstraint.activate([
            imageView.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            imageView.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 24),
            imageView.heightAnchor.constraint(equalToConstant: 24),
            container.heightAnchor.constraint(equalToConstant: 48)
        ])

        return container
    }
}
