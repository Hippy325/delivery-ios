//
//  CustomersAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import UIKit

final class CustomersAssembly: ICustomersAssembly {

    // MARK: - Private properties

    private let customersService: ICustomersService

    // MARK: - Init

    init(customersService: ICustomersService) {
        self.customersService = customersService
    }

    // MARK: - Public methods

    func assembly(
        navigationController: UINavigationController?
    ) -> UIViewController {
        let router = CustomersRouter()
        let presenter = CustomersPresenter(
            service: customersService,
            router: router
        )
        let viewController = CustomersViewController(presenter: presenter)
        presenter.view = viewController
        router.navigationController = navigationController
        return viewController
    }
}
