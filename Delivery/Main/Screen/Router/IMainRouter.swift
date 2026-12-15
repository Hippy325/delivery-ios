//
//  IMainRouter.swift
//  Delivery
//
//  Created by Tigran Garibyan on 08.12.2026.
//

protocol IMainRouter {

    // MARK: - Public methods

    func showNewOrder()
    func showRegularClients()
    func showAllOrders()
    func showOrderDetails(_ order: MainOrder)
}
