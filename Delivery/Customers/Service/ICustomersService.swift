//
//  ICustomersService.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import Foundation

protocol ICustomersService {

    // MARK: - Public methods

    func getCustomers(
        query: String?,
        completion: @escaping (Result<CustomersResponseDTO, APIError>) -> Void
    ) -> Cancellable
}
