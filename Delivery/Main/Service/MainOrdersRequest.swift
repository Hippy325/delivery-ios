//
//  MainOrdersRequest.swift
//  Delivery
//
//  Created by Tigran Garibyan on 15.12.2026.
//

import Foundation

struct MainOrdersRequest: APIRequest {

    // MARK: - Public properties

    let path = "/api/v1/orders"
    let method: HTTPMethod = .GET
    let query: [String: String]

    // MARK: - Init

    init() {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = "yyyy-MM-dd"
        let today = dateFormatter.string(from: .now)

        query = [
            "date_from": today,
            "date_to": today
        ]
    }
}
