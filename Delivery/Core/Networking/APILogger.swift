//
//  APILogger.swift
//  Delivery
//
//  Created by Tigran Garibyan on 01.12.2026.
//

import Foundation

enum APILogger {

    // MARK: - Public methods

    static func log(
        request: URLRequest,
        response: URLResponse?,
        data: Data?,
    ) {
        #if DEBUG
        let status = (response as? HTTPURLResponse)?.statusCode ?? -1
        let requestBody = request.httpBody.flatMap { String(data: $0, encoding: .utf8) } ?? "—"
        let responseBody = data.flatMap { String(data: $0, encoding: .utf8) } ?? "—"

        print("""
        ─── Network ───────────────────────────────
        → \(request.httpMethod ?? "?") \(request.url?.absoluteString ?? "?")
        Status Code: \(status)
        Headers: \(request.allHTTPHeaderFields ?? [:])
        Body: \(requestBody)
        \(responseBody)
        ───────────────────────────────────────────
        """)
        #endif
    }
}
