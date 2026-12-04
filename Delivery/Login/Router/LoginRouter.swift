//
//  LoginRouter.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import UIKit

final class LoginRouter: ILoginRouter {

    private let mainAssembly: IMainAssembly
    weak var navigationController: UINavigationController?

    init(mainAssembly: IMainAssembly) {
        self.mainAssembly = mainAssembly
    }

    func moveToMain() {
        navigationController?.setViewControllers(
            [mainAssembly.assembly()],
            animated: true
        )
    }
}
