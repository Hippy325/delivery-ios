//
//  MainSummary.swift
//  Delivery
//
//  Created by Tigran Garibyan on 16.12.2026.
//

import Foundation

struct MainSummary {

    // MARK: - Public properties

    let ordersCount: Int
    let totalAmount: Int
    let clientsCount: Int
    let canceledCount: Int
    let averageCheck: Int

    // MARK: - Public methods

    static func make(from orders: [MainOrder]) -> MainSummary {
        let ordersCount = orders.count
        let totalAmount = orders.reduce(0) { $0 + $1.priceRub }
        let clientsCount = Set(orders.map(\.customerID)).count
        let canceledCount = orders.filter(\.isCanceled).count
        let averageCheck = ordersCount > 0 ? totalAmount / ordersCount : 0

        return MainSummary(
            ordersCount: ordersCount,
            totalAmount: totalAmount,
            clientsCount: clientsCount,
            canceledCount: canceledCount,
            averageCheck: averageCheck
        )
    }
}
