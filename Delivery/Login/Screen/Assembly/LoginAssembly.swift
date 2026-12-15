//
//  LoginAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import UIKit

final class LoginAssembly: ILoginAssembly {

    // MARK: - Private properties

    private let loginService: ILoginService
    private let authorKeychain: IAuthorKeychain
    private let appStored: IAppStored
    private let mainAssembly: IMainAssembly

    // MARK: - Init

    init(
        loginService: ILoginService,
        authorKeychain: IAuthorKeychain,
        mainAssembly: IMainAssembly,
        appStored: IAppStored
    ) {
        self.loginService = loginService
        self.authorKeychain = authorKeychain
        self.mainAssembly = mainAssembly
        self.appStored = appStored
    }

    // MARK: - Public methods

    func assembly(
        navigationController: UINavigationController?
    ) -> UIViewController {
        let router = LoginRouter(mainAssembly: mainAssembly)
        let presenter = LoginPresenter(
            loginService: loginService,
            authorKeychain: authorKeychain,
            router: router,
            appStored: appStored
        )
        let viewController = LoginViewController(presenter: presenter)
        presenter.view = viewController
        router.navigationController = navigationController
        return viewController
    }
}
