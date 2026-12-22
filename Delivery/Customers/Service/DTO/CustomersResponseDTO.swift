//
//  CustomersResponseDTO.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import Foundation

struct CustomersResponseDTO: Codable {
    let items: [CustomerDTO]
    let total: Int
    let limit: Int
    let offset: Int

    enum CodingKeys: String, CodingKey {
        case items = "items"
        case total = "total"
        case limit = "limit"
        case offset = "offset"
    }
}
