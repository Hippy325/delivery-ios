//
//  MainService.swift
//  Delivery
//
//  Created by Tigran Garibyan on 15.12.2026.
//

import Foundation

final class MainService: IMainService {
    
    // MARK: - Private properties
    
    private let apiClient: IAPIClient
    
    // MARK: - Init
    
    init(apiClient: IAPIClient) {
        self.apiClient = apiClient
    }
    
    // MARK: - Public methods
    
    func getTodayOrders(
        completion: @escaping (Result<MainOrdersResponseDTO, APIError>) -> Void
    ) -> Cancellable {
        apiClient.perform(
            MainOrdersRequest(),
            type: MainOrdersResponseDTO.self
        ) { completion($0) }
    }
}
