//
//  IMainPresenter.swift
//  Delivery
//
//  Created by Tigran Garibyan on 08.12.2026.
//

protocol IMainPresenter {

    // MARK: - Public methods

    func loadData()
    func didTapNewOrder()
    func didTapRegularClients()
    func didTapAllOrders()
    func didSelectOrder(_ order: MainOrder)
}
