//
//  UIColor.swift
//  Delivery
//
//  Created by Tigran Garibyan on 17.11.2026.
//

import UIKit

// MARK: - Extension UIColor

extension UIColor {

    // MARK: - Init

    convenience init(hex: String, alpha: CGFloat = 1.0) {
        let cleaned = hex
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "#", with: "")

        guard cleaned.count == 6, let value = UInt32(cleaned, radix: 16) else {
            assertionFailure("Некорректный HEX: \(hex)")
            self.init(red: 0, green: 0, blue: 0, alpha: alpha)
            return
        }

        self.init(
            red:   CGFloat((value >> 16) & 0xFF) / 255.0,
            green: CGFloat((value >> 8)  & 0xFF) / 255.0,
            blue:  CGFloat(value         & 0xFF) / 255.0,
            alpha: alpha
        )
    }

    // MARK: - Public properties

    static let primary       = UIColor(hex: "#FF6A1A")
    static let primaryDark   = UIColor(hex: "#E4550A")
    static let primarySoft   = UIColor(hex: "#FFE9DC")
    static let primaryPale   = UIColor(hex: "#FFF1E8")
    static let primaryBorder = UIColor(hex: "#FFD9C2")
    static let primaryLight  = UIColor(hex: "#FFE3D4")
    static let primaryMuted  = UIColor(hex: "#FFD9C5")

    static let surface    = UIColor(hex: "#FFFFFF")
    static let ink        = UIColor(hex: "#1E1B18")
    static let background = UIColor(hex: "#FFF7F1")
    static let muted      = UIColor(hex: "#7A726B")
    static let line       = UIColor(hex: "#F1E5DA")
    static let faint      = UIColor(hex: "#A79E96")

    static let success     = UIColor(hex: "#12996B")
    static let successSoft = UIColor(hex: "#E2F6EE")
    static let danger      = UIColor(hex: "#E03E3E")
    static let dangerSoft  = UIColor(hex: "#FDE8E8")
    static let darkSurface = UIColor(hex: "#241F1B")
}
