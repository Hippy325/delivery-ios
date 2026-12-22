//
//  CustomerStatsDTO.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import Foundation

struct CustomerStatsDTO: Codable {
    let ordersCountActive: Int
    let ordersCountCancelled: Int
    let ordersCountTotal: Int
    let totalPriceRubActive: Int
    let averagePriceRubActive: Double
    let lastOrderAtActive: String?
    let lastCancelledAt: String?
    let isRepeat: Bool

    enum CodingKeys: String, CodingKey {
        case ordersCountActive = "orders_count_active"
        case ordersCountCancelled = "orders_count_cancelled"
        case ordersCountTotal = "orders_count_total"
        case totalPriceRubActive = "total_price_rub_active"
        case averagePriceRubActive = "average_price_rub_active"
        case lastOrderAtActive = "last_order_at_active"
        case lastCancelledAt = "last_cancelled_at"
        case isRepeat = "is_repeat"
    }
}
