//
//  CustomerAddressDTO.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import Foundation

struct CustomerAddressDTO: Codable {
    let id: Int
    let customerID: Int
    let label: String?
    let addressText: String?
    let latitude: Double?
    let longitude: Double?
    let mapURL: String?
    let comment: String?
    let isDefault: Bool
    let createdByAuthorID: Int
    let updatedByAuthorID: Int
    let createdAt: String?
    let updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case customerID = "customer_id"
        case label = "label"
        case addressText = "address_text"
        case latitude = "latitude"
        case longitude = "longitude"
        case mapURL = "map_url"
        case comment = "comment"
        case isDefault = "is_default"
        case createdByAuthorID = "created_by_author_id"
        case updatedByAuthorID = "updated_by_author_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
