//
//  IAPIClient.swift
//  Delivery
//
//  Created by Tigran Garibyan on 01.12.2026.
//

import Foundation

protocol IAPIClient: AnyObject {
    func perform<T: Decodable>(
        _ request: APIRequest,
        completion: @escaping (Result<T, APIError>) -> Void
    )
}
