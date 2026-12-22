//
//  ICustomersPresenter.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

protocol ICustomersPresenter {

    // MARK: - Public methods

    func loadData()
    func updateSearchQuery(_ query: String)
    func updateSortType(_ sortType: CustomersSortType)
    func updateFilter(_ filter: CustomersFilter)
    func didSelectCustomer(_ customer: CustomerItem)
}
