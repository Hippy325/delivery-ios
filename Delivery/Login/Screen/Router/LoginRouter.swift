//
//  LoginRouter.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import UIKit

final class LoginRouter: ILoginRouter {

    // MARK: - Public properties

    weak var navigationController: UINavigationController?

    // MARK: - Private properties

    private let mainAssembly: IMainAssembly

    // MARK: - Init

    init(mainAssembly: IMainAssembly) {
        self.mainAssembly = mainAssembly
    }

    // MARK: - Public methods

    func moveToMain() {
        navigationController?.setViewControllers(
            [mainAssembly.assembly(navigationController: navigationController)],
            animated: true
        )
    }
}
