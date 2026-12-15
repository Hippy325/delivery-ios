//
//  IMainView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 08.12.2026.
//

protocol IMainView: AnyObject {

    // MARK: - Public methods

    func showGreeting(_ name: String)
    func showSummary(_ summary: MainSummary)
    func showRegularClients(count: Int)
    func showOrders(_ orders: [MainOrder])
    func showLoading()
    func hideLoading()
    func showError(error: Error)
}
