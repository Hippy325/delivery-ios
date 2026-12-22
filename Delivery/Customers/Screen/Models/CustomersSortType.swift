//
//  CustomersSortType.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

enum CustomersSortType: CaseIterable {
    case ordersCount
    case totalAmount
    case createdAt
    case lastOrderAt

    // MARK: - Public properties

    var title: String {
        switch self {
        case .ordersCount: return "По количеству заказов"
        case .totalAmount: return "По общей сумме"
        case .createdAt:   return "По дате создания"
        case .lastOrderAt: return "По дате последнего заказа"
        }
    }

    var shortTitle: String {
        switch self {
        case .ordersCount: return "по количеству заказов"
        case .totalAmount: return "по сумме"
        case .createdAt:   return "по дате создания"
        case .lastOrderAt: return "по дате последнего заказа"
        }
    }
}
