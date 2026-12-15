//
//  MainViewControllerAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 03.12.2026.
//

import UIKit

final class MainAssembly: IMainAssembly {

    // MARK: - Private properties

    private let mainService: IMainService
    private let appStored: IAppStored

    // MARK: - Init

    init(
        mainService: IMainService,
        appStored: IAppStored = AppStored.shared
    ) {
        self.mainService = mainService
        self.appStored = appStored
    }

    // MARK: - Public methods

    func assembly(
        navigationController: UINavigationController?
    ) -> UIViewController {
        let router = MainRouter()
        let presenter = MainPresenter(
            service: mainService,
            router: router,
            appStored: appStored
        )
        let viewController = MainViewController(presenter: presenter)
        presenter.view = viewController
        router.navigationController = navigationController
        return viewController
    }
}
