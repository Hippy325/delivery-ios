//
//  APIRequest.swift
//  Delivery
//
//  Created by Tigran Garibyan on 29.11.2026.
//

import Foundation

enum HTTPMethod: String {
    case GET
    case POST
    case PUT
    case PATCH
    case DELETE
}

protocol APIRequest {

    // MARK: - Public properties

    var path: String { get }
    var query: [String: String] { get }
    var method: HTTPMethod { get }
    var headers: [String: String] { get }
    var body: Data? { get }
    var requiresAuthor: Bool { get }
}

// MARK: - Extension APIRequest

extension APIRequest {

    // MARK: - Public properties

    var body: Data? {
        nil
    }

    var headers: [String: String] {
        [:]
    }

    var method: HTTPMethod {
        .GET
    }

    var query: [String: String] {
        [:]
    }

    var requiresAuthor: Bool {
        false
    }
}

struct EmptyResponse: Decodable {}
