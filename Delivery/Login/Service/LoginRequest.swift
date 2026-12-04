//
//  LoginRequest.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import Foundation

struct LoginRequest: APIRequest {

    // MARK: - Public properties

    let path = "/api/v1/authors/resolve"
    let method: HTTPMethod = .POST
    let body: Data?

    // MARK: - Init

    init(nickname: String) {
        let payload: [String: String] = ["nickname": nickname]
        body = try? JSONEncoder().encode(payload)
    }
}
