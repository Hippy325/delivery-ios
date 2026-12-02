//
//  LoginAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import UIKit

final class LoginAssembly {
    
    private let loginService: ILoginService
    private let authorKeychain: IAuthorKeychain
    
    init(
        loginService: ILoginService,
        authorKeychain: IAuthorKeychain
    ) {
        self.loginService = loginService
        self.authorKeychain = authorKeychain
    }
    
    func assembly() -> UIViewController {
        let router = LoginRouter()
        let presenter = LoginPresenter(
            loginService: loginService,
            authorKeychain: authorKeychain,
            router: router
        )
        let viewController = LoginViewController(presenter: presenter)
        presenter.view = viewController
        router.viewController = viewController
        return viewController
    }
    
}
