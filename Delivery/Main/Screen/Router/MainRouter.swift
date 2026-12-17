//
//  MainRouter.swift
//  Delivery
//
//  Created by Tigran Garibyan on 08.12.2026.
//

import UIKit

final class MainRouter: IMainRouter {

    // MARK: - Public properties

    weak var navigationController: UINavigationController?

    // MARK: - Public methods

    func showNewOrder() {
        navigationController?.pushViewController(ViewController(), animated: true)
    }

    func showRegularClients() {}

    func showAllOrders() {}

    func showOrderDetails(_ order: MainOrder) {}
}
