//
//  CustomersScreenModel.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import Foundation

struct CustomersScreenModel {

    // MARK: - Public properties

    let totalCount: Int
    let addressesCount: Int
    let customers: [CustomerItem]

    // MARK: - Public methods

    static func make(from dto: CustomersResponseDTO) -> CustomersScreenModel {
        let customers = dto.items.map { CustomerItem.make(from: $0) }

        return CustomersScreenModel(
            totalCount: dto.total,
            addressesCount: customers.filter(\.hasAddress).count,
            customers: customers
        )
    }
}
