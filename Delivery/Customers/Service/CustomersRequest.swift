//
//  CustomersRequest.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import Foundation

struct CustomersRequest: APIRequest {

    // MARK: - Public properties

    let path = "/api/v1/customers"
    let method: HTTPMethod = .GET
    let query: [String: String]

    // MARK: - Init

    init(
        query: String? = nil,
        limit: Int = 30,
        offset: Int = 0
    ) {
        var parameters: [String: String] = [
            "limit": String(limit),
            "offset": String(offset)
        ]

        let trimmedQuery = query?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        if !trimmedQuery.isEmpty {
            parameters["q"] = trimmedQuery
        }

        self.query = parameters
    }
}
