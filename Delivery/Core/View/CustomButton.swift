//
//  CustomButton.swift
//  Delivery
//
//  Created by Tigran Garibyan on 17.11.2026.
//

import UIKit

final class CustomButton: UIButton {

    // MARK: - Nested types

    enum ButtonStyle {
        case primary
        case secondary
        case danger
        case soft

        var backgroundColor: UIColor {
            switch self {
            case .primary:   return .primary
            case .secondary: return .surface
            case .danger:    return .danger
            case .soft:      return .dangerSoft
            }
        }

        var titleColor: UIColor {
            switch self {
            case .primary:   return .white
            case .secondary: return .ink
            case .danger:    return .white
            case .soft:      return .danger
            }
        }

        var borderColor: UIColor? {
            switch self {
            case .secondary: return .line
            default:         return nil
            }
        }

        var disabledBackgroundColor: UIColor {
            UIColor(white: 0.9, alpha: 1)
        }

        var disabledTitleColor: UIColor {
            .black
        }

        var titleFont: UIFont {
            .bodyMedium
        }
    }

    enum ButtonSize: CGFloat {
        case normal = 52
        case small = 48
    }

    // MARK: - Public properties

    var title: String? {
        didSet {
            configuration?.title = title
            setNeedsUpdateConfiguration()
        }
    }

    var image: UIImage? {
        didSet {
            configuration?.imagePadding = image == nil ? 0 : 8
            setNeedsUpdateConfiguration()
        }
    }

    // MARK: - Private properties

    private let buttonStyle: ButtonStyle
    private let buttonSize: ButtonSize

    // MARK: - Init

    init(
        buttonStyle: ButtonStyle = .primary,
        buttonSize: ButtonSize = .normal
    ) {
        self.buttonStyle = buttonStyle
        self.buttonSize = buttonSize
        super.init(frame: .zero)

        translatesAutoresizingMaskIntoConstraints = false
        setupConfiguration()
        setupSize()

        configurationUpdateHandler = { [weak self] button in
            self?.updateAppearance(for: button)
        }
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Private methods

    private func setupConfiguration() {
        var configuration = UIButton.Configuration.plain()
        configuration.background.backgroundColor = buttonStyle.backgroundColor
        configuration.background.cornerRadius = 16
        configuration.background.strokeColor = buttonStyle.borderColor
        configuration.background.strokeWidth = buttonStyle.borderColor == nil ? 0 : 1

        configuration.baseForegroundColor = buttonStyle.titleColor
        configuration.contentInsets = NSDirectionalEdgeInsets(
            top: 10,
            leading: 24,
            bottom: 10,
            trailing: 24
        )

        configuration.imagePlacement = .leading
        configuration.imagePadding = 0
        configuration.titleAlignment = .center

        configuration.titleTextAttributesTransformer =
            makeTitleTransformer(color: buttonStyle.titleColor)

        self.configuration = configuration
    }

    private func makeTitleTransformer(
        color: UIColor
    ) -> UIConfigurationTextAttributesTransformer {
        let titleFont = buttonStyle.titleFont

        return UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = titleFont
            outgoing.foregroundColor = color
            return outgoing
        }
    }

    private func setupSize() {
        heightAnchor.constraint(equalToConstant: buttonSize.rawValue).isActive = true
    }

    private func updateAppearance(for button: UIButton) {
        var configuration = button.configuration ?? .plain()
        let foregroundColor = button.isEnabled
            ? buttonStyle.titleColor
            : buttonStyle.disabledTitleColor

        if button.isEnabled {
            configuration.background.backgroundColor = buttonStyle.backgroundColor
            configuration.background.strokeColor = buttonStyle.borderColor
            configuration.background.strokeWidth = buttonStyle.borderColor == nil ? 0 : 1

            button.alpha = button.isHighlighted ? 0.8 : 1.0
        } else {
            configuration.background.backgroundColor = buttonStyle.disabledBackgroundColor
            configuration.background.strokeColor = nil
            configuration.background.strokeWidth = 0

            button.alpha = 1.0
        }

        configuration.baseForegroundColor = foregroundColor
        configuration.titleTextAttributesTransformer =
            makeTitleTransformer(color: foregroundColor)
        configuration.image = image?.withTintColor(
            foregroundColor,
            renderingMode: .alwaysOriginal
        )

        button.configuration = configuration
    }
}
