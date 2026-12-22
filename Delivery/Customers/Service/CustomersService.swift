//
//  CustomersService.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import Foundation

final class CustomersService: ICustomersService {

    // MARK: - Private properties

    private let apiClient: IAPIClient

    // MARK: - Init

    init(apiClient: IAPIClient) {
        self.apiClient = apiClient
    }

    // MARK: - Public methods

    func getCustomers(
        query: String?,
        completion: @escaping (Result<CustomersResponseDTO, APIError>) -> Void
    ) -> Cancellable {
        apiClient.perform(
            CustomersRequest(query: query),
            type: CustomersResponseDTO.self
        ) { completion($0) }
    }
}
