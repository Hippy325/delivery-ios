//
//  ICustomersView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

protocol ICustomersView: AnyObject {

    // MARK: - Public methods

    func updateTable(_ customers: [CustomerItem])
    func updateHeader(
        totalCount: Int,
        addressesCount: Int,
        shownCount: Int
    )
    func updateSortType(_ sortType: CustomersSortType)
    func updateFilter(_ filter: CustomersFilter)
    func showLoading()
    func hideLoading()
    func showError(error: Error)
}
