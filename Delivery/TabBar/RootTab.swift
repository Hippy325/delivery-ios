//
//  RootTab.swift
//  Delivery
//
//  Created by Tigran Garibyan on 18.12.2026.
//

import UIKit

enum RootTab: CaseIterable {
    case home
    case customers
    case orders
    case statistics

    // MARK: - Public properties

    var title: String {
        switch self {
        case .home:       return "Главная"
        case .customers:  return "Клиенты"
        case .orders:     return "Заказы"
        case .statistics: return "Статистика"
        }
    }

    var image: UIImage? {
        icon.withTintColor(.faint, renderingMode: .alwaysOriginal)
    }

    var selectedImage: UIImage? {
        icon.withRenderingMode(.alwaysTemplate)
    }

    // MARK: - Private properties

    private var icon: UIImage {
        switch self {
        case .home:       return .homeIcon
        case .customers:  return .usersIcon
        case .orders:     return .bagIcon
        case .statistics: return .chartIcon
        }
    }
}
