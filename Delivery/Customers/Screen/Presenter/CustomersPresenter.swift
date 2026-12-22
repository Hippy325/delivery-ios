//
//  CustomersPresenter.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import Foundation

final class CustomersPresenter: ICustomersPresenter {

    // MARK: - Public properties

    weak var view: ICustomersView?

    // MARK: - Private properties

    private let service: ICustomersService
    private let router: ICustomersRouter
    private var cancelable: (any Cancellable)?
    private var model: CustomersScreenModel? {
        didSet {
            updateUI()
        }
    }
    private var searchQuery = ""
    private var sortType: CustomersSortType = .totalAmount
    private var filter: CustomersFilter = .all

    // MARK: - Init

    init(
        service: ICustomersService,
        router: ICustomersRouter
    ) {
        self.service = service
        self.router = router
    }

    deinit {
        cancelable?.cancel()
    }

    // MARK: - Public methods

    func loadData() {
        view?.showLoading()

        cancelable?.cancel()
        cancelable = service.getCustomers(query: nil) { [weak self] result in
            guard let self else { return }

            cancelable = nil
            view?.hideLoading()

            switch result {
            case .success(let dto):
                model = CustomersScreenModel.make(from: dto)

            case .failure(let error):
                view?.showError(error: error)
            }
        }
    }

    func updateSearchQuery(_ query: String) {
        searchQuery = query
        updateUI()
    }

    func updateSortType(_ sortType: CustomersSortType) {
        self.sortType = sortType
        updateUI()
    }

    func updateFilter(_ filter: CustomersFilter) {
        self.filter = filter
        updateUI()
    }

    func didSelectCustomer(_ customer: CustomerItem) {
        router.showCustomerDetails(customer)
    }

    // MARK: - Private methods

    private func updateUI() {
        view?.updateSortType(sortType)
        view?.updateFilter(filter)

        guard let model else { return }

        let customers = preparedCustomers(from: model.customers)

        view?.updateTable(customers)
        view?.updateHeader(
            totalCount: model.totalCount,
            addressesCount: model.addressesCount,
            shownCount: customers.count
        )
    }

    private func preparedCustomers(from customers: [CustomerItem]) -> [CustomerItem] {
        let filtered = filterCustomers(customers)
        let searched = searchCustomers(filtered)
        return sortCustomers(searched)
    }

    private func filterCustomers(_ customers: [CustomerItem]) -> [CustomerItem] {
        switch filter {
        case .all:
            return customers
        case .regular:
            return customers.filter(\.isRegular)
        case .noAddress:
            return customers.filter { !$0.hasAddress }
        }
    }

    private func searchCustomers(_ customers: [CustomerItem]) -> [CustomerItem] {
        let query = searchQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return customers }

        let digits = query.filter(\.isNumber)

        return customers.filter { customer in
            if customer.name.localizedCaseInsensitiveContains(query) {
                return true
            }

            if customer.phone.localizedCaseInsensitiveContains(query) {
                return true
            }

            if let address = customer.address,
               address.localizedCaseInsensitiveContains(query) {
                return true
            }

            if !digits.isEmpty,
               customer.phone.filter(\.isNumber).contains(digits) {
                return true
            }

            return false
        }
    }

    private func sortCustomers(_ customers: [CustomerItem]) -> [CustomerItem] {
        customers.sorted { lhs, rhs in
            switch sortType {
            case .ordersCount:
                if lhs.ordersCount != rhs.ordersCount {
                    return lhs.ordersCount > rhs.ordersCount
                }

            case .totalAmount:
                if lhs.totalAmount != rhs.totalAmount {
                    return lhs.totalAmount > rhs.totalAmount
                }

            case .createdAt:
                let lhsDate = lhs.createdAt ?? .distantPast
                let rhsDate = rhs.createdAt ?? .distantPast
                if lhsDate != rhsDate {
                    return lhsDate > rhsDate
                }

            case .lastOrderAt:
                let lhsDate = lhs.lastOrderAt ?? .distantPast
                let rhsDate = rhs.lastOrderAt ?? .distantPast
                if lhsDate != rhsDate {
                    return lhsDate > rhsDate
                }
            }

            return lhs.name.localizedCaseInsensitiveCompare(rhs.name) == .orderedAscending
        }
    }
}
