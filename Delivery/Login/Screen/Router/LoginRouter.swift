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

    private let rootTabBarAssembly: IRootTabBarAssembly

    // MARK: - Init

    init(rootTabBarAssembly: IRootTabBarAssembly) {
        self.rootTabBarAssembly = rootTabBarAssembly
    }

    // MARK: - Public methods

    func moveToMain() {
        navigationController?.setViewControllers(
            [rootTabBarAssembly.assembly()],
            animated: true
        )
    }
}
