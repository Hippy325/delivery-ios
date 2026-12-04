//
//  AuthorsResolveDTO.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import Foundation

struct AuthorsResolveDTO: Decodable {

    // MARK: - Public properties

    let id: Int
    let nickname: String
    let createdAt: String
    let lastSeenAt: String

    // MARK: - Nested types

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case nickname = "nickname"
        case createdAt = "created_at"
        case lastSeenAt = "last_seen_at"
    }
}
