import Foundation
import UIKit

// MARK: - Extension UIFont

extension UIFont {

    // MARK: - Nested types

    enum HovesWeight: String {
        case regular = "TTHoves-Regular"
        case medium = "TTHoves-Medium"
        case demibold = "TTHoves-DemiBold"

        var systemWeight: UIFont.Weight {
            switch self {
            case .regular:  return .regular
            case .medium:   return .medium
            case .demibold: return .semibold
            }
        }
    }

    // MARK: - Public properties

    static let largeTitleDemibold = font(36, weight: .demibold)
    static let largeTitle = font(34, weight: .regular)
    static let title1 = font(28, weight: .medium)
    static let title2 = font(22, weight: .medium)
    static let title3 = font(20, weight: .medium)
    static let headline = font(17, weight: .demibold)
    static let bodyRegular = font(17, weight: .regular)
    static let bodyMedium = font(17, weight: .medium)
    static let calloutRegular = font(16, weight: .regular)
    static let calloutMedium = font(16, weight: .medium)
    static let subheadRegular = font(15, weight: .regular)
    static let subheadMedium = font(15, weight: .medium)
    static let footnoteRegular = font(13, weight: .regular)
    static let footnoteMedium = font(13, weight: .medium)
    static let caption1Regular = font(12, weight: .regular)
    static let caption1Medium = font(12, weight: .medium)
    static let caption2Regular = font(11, weight: .regular)
    static let caption2Medium = font(11, weight: .medium)

    // MARK: - Public methods

    static func font(
        _ size: CGFloat,
        weight: HovesWeight
    ) -> UIFont {
        UIFont(
            name: weight.rawValue,
            size: size
        ) ?? .systemFont(ofSize: size, weight: weight.systemWeight)
    }
}
