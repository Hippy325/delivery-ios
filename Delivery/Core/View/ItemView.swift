//
//  ItemView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 23.11.2026.
//

import UIKit

final class ItemView: UIControl {

    // MARK: - View

    private lazy var label: UILabel = {
        let label = UILabel()
        label.font = .footnoteRegular
        label.isUserInteractionEnabled = false
        return label
    }()

    // MARK: - Public properties

    override var isSelected: Bool {
        didSet {
            updateState()
        }
    }

    override var isHighlighted: Bool {
        didSet {
            updateAlpha()
        }
    }

    override var isEnabled: Bool {
        didSet {
            updateAlpha()
        }
    }

    // MARK: - Init

    init(title: String) {
        super.init(frame: .zero)

        setupUI()
        label.text = title

        isAccessibilityElement = true
        accessibilityLabel = title
        accessibilityTraits = .button
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Public methods

    override func accessibilityActivate() -> Bool {
        sendActions(for: .touchUpInside)
        return true
    }

    // MARK: - Private methods

    private func setupUI() {
        layer.cornerRadius = 16
        layer.borderColor = UIColor.line.cgColor

        addSubview(label)

        label.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            label.centerYAnchor.constraint(equalTo: centerYAnchor),
            label.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 14),
            label.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -14),
            heightAnchor.constraint(equalToConstant: 32)
        ])

        updateState()
    }

    private func updateState() {
        if isSelected {
            layer.borderWidth = 0
            backgroundColor = .primary
            label.textColor = .white
        } else {
            layer.borderWidth = 1
            backgroundColor = .surface
            label.textColor = .muted
        }

        accessibilityTraits = isSelected ? [.button, .selected] : .button
    }

    private func updateAlpha() {
        if !isEnabled {
            alpha = 0.4
        } else {
            alpha = isHighlighted ? 0.7 : 1.0
        }
    }
}
