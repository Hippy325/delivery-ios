//
//  IAPIClient.swift
//  Delivery
//
//  Created by Tigran Garibyan on 01.12.2026.
//

import Foundation

protocol IAPIClient: AnyObject {

    // MARK: - Public methods

    func perform<T: Decodable>(
        _ request: APIRequest,
        type: T.Type,
        completion: @escaping (Result<T, APIError>) -> Void
    ) -> Cancellable
}
