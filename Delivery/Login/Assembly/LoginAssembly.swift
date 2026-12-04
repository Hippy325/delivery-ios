//
//  LoginAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import UIKit

final class LoginAssembly: ILoginAssembly {

    private let loginService: ILoginService
    private let authorKeychain: IAuthorKeychain
    private let mainAssembly: IMainAssembly

    init(
        loginService: ILoginService,
        authorKeychain: IAuthorKeychain,
        mainAssembly: IMainAssembly
    ) {
        self.loginService = loginService
        self.authorKeychain = authorKeychain
        self.mainAssembly = mainAssembly
    }

    func assembly(
        navigationController: UINavigationController?
    ) -> UIViewController {
        let router = LoginRouter(mainAssembly: mainAssembly)
        let presenter = LoginPresenter(
            loginService: loginService,
            authorKeychain: authorKeychain,
            router: router
        )
        let viewController = LoginViewController(presenter: presenter)
        presenter.view = viewController
        router.navigationController = navigationController
        return viewController
    }
}
