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
    var path: String { get }
    var query: [String: String] { get }
    var method: HTTPMethod { get }
    var headers: [String: String] { get }
    var body: Data? { get }
    var requiresAuthor: Bool { get }
}

extension APIRequest {
    var requiresAuthor: Bool {
        false
    }
}

/// Маркер для эндпоинтов, которые возвращают `204 No Content` или пустое тело.
struct EmptyResponse: Decodable {}
