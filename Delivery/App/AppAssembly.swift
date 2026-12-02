//
//  AppAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import UIKit

final class AppAssembly {

    private let apiClient: IAPIClient
    private let loginService: ILoginService
    private let authorKeychain: IAuthorKeychain
    private let loginAssembly: LoginAssembly

    init() {
        let session = URLSession.shared
        let decoder = JSONDecoder()
        let apiClient = APIClient(session: session, decoder: decoder)
        let loginService = LoginService(apiClient: apiClient)
        let authorKeychain = AuthorKeychain()

        self.apiClient = apiClient
        self.loginService = loginService
        self.authorKeychain = authorKeychain
        self.loginAssembly = LoginAssembly(
            loginService: loginService,
            authorKeychain: authorKeychain
        )
    }

    func makeRootViewController() -> UIViewController {
        if isAuthorRegistered() {
            return makeNavigationController(
                root: makeMainViewController()
            )
        }

        return makeNavigationController(
            root: loginAssembly.assembly()
        )
    }

    private func isAuthorRegistered() -> Bool {
        do {
            return try authorKeychain.read() != nil
        } catch {
            return false
        }
    }

    private func makeMainViewController() -> UIViewController {
        ViewController()
    }

    private func makeNavigationController(
        root: UIViewController
    ) -> UINavigationController {
        let navigationController = UINavigationController(
            rootViewController: root
        )
        navigationController.setNavigationBarHidden(true, animated: false)
        return navigationController
    }
}
