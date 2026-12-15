//
//  MainScreenModel.swift
//  Delivery
//
//  Created by Tigran Garibyan on 16.12.2026.
//

import Foundation

struct MainScreenModel {

    // MARK: - Public properties

    let summary: MainSummary
    let regularClientsCount: Int
    let orders: [MainOrder]

    // MARK: - Public methods

    static func make(
        from dto: MainOrdersResponseDTO,
        now: Date = .now,
        calendar: Calendar = .current
    ) -> MainScreenModel {
        let orders = dto.items
            .compactMap { MainOrder.make(from: $0) }
            .filter { calendar.isDate($0.createdAt, inSameDayAs: now) }
            .sorted { lhs, rhs in
                if lhs.createdAt == rhs.createdAt {
                    return lhs.id > rhs.id
                }
                return lhs.createdAt > rhs.createdAt
            }

        return MainScreenModel(
            summary: MainSummary.make(from: orders),
            regularClientsCount: 0,
            orders: orders
        )
    }
}
