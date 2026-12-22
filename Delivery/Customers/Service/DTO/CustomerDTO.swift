//
//  CustomerDTO.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import Foundation

struct CustomerDTO: Codable {
    let id: Int
    let pseudonym: String?
    let phoneRaw: String
    let phoneE164: String
    let notes: String?
    let addresses: [CustomerAddressDTO]
    let stats: CustomerStatsDTO
    let createdByAuthorID: Int
    let updatedByAuthorID: Int
    let createdAt: String?
    let updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case pseudonym = "pseudonym"
        case phoneRaw = "phone_raw"
        case phoneE164 = "phone_e164"
        case notes = "notes"
        case addresses = "addresses"
        case stats = "stats"
        case createdByAuthorID = "created_by_author_id"
        case updatedByAuthorID = "updated_by_author_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
