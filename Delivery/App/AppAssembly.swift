//
//  AppAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import UIKit

final class AppAssembly {

    // MARK: - Private properties

    private let apiClient: IAPIClient
    private let loginService: ILoginService
    private let authorKeychain: IAuthorKeychain
    private let loginAssembly: ILoginAssembly
    private let mainAssembly: IMainAssembly
    private let appStored: IAppStored

    // MARK: - Init

    init() {
        let session = URLSession.shared
        let decoder = JSONDecoder()
        let authorKeychain = AuthorKeychain()
        let apiClient = APIClient(
            session: session,
            decoder: decoder,
            keychain: authorKeychain
        )
        let loginService = LoginService(apiClient: apiClient)
        let mainService = MainService(apiClient: apiClient)

        self.appStored = AppStored.shared
        self.apiClient = apiClient
        self.loginService = loginService
        self.authorKeychain = authorKeychain
        self.mainAssembly = MainAssembly(mainService: mainService)
        self.loginAssembly = LoginAssembly(
            loginService: loginService,
            authorKeychain: authorKeychain,
            mainAssembly: mainAssembly,
            appStored: appStored
        )
        
    }

    // MARK: - Public methods

    func clearKeychain() {
        guard !appStored.hasLaunchedBefore() else { return }

        do {
            try authorKeychain.delete()
            appStored.setHasLaunchedBefore()
        } catch {}
    }

    func startNavigationController() -> UINavigationController {
        let navigationController = UINavigationController(nibName: nil, bundle: nil)
        navigationController.setViewControllers(
            [rootViewController(navigationController)],
            animated: true
        )
        navigationController.setNavigationBarHidden(true, animated: false)
        return navigationController
    }

    // MARK: - Private methods

    private func rootViewController(
        _ navigationController: UINavigationController?
    ) -> UIViewController {
        if isAuthorRegistered() {
            return mainAssembly.assembly(navigationController: navigationController)
        } else {
            return loginAssembly.assembly(
                navigationController: navigationController
            )
        }
    }

    private func isAuthorRegistered() -> Bool {
        do {
            return try authorKeychain.read() != nil
        } catch {
            return false
        }
    }
}
