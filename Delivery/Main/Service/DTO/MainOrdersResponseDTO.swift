//
//  MainOrdersResponseDTO.swift
//  Delivery
//
//  Created by Tigran Garibyan on 15.12.2026.
//

struct MainOrdersResponseDTO: Codable {
    let items: [MainOrderDTO]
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
