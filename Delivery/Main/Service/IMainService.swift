//
//  IMainService.swift
//  Delivery
//
//  Created by Tigran Garibyan on 15.12.2026.
//

import Foundation

protocol IMainService {
    
    // MARK: - Public methods

    func getTodayOrders(
        completion: @escaping (Result<MainOrdersResponseDTO, APIError>) -> Void
    ) -> Cancellable
}
