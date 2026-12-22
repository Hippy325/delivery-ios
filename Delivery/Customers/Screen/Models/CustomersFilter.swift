//
//  CustomersFilter.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

enum CustomersFilter: CaseIterable {
    case all
    case regular
    case noAddress

    // MARK: - Public properties

    var title: String {
        switch self {
        case .all:       return "Все"
        case .regular:   return "Постоянные"
        case .noAddress: return "Без адреса"
        }
    }
}
