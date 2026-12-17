//
//  RootTabBarAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 18.12.2026.
//

import UIKit

final class RootTabBarAssembly: IRootTabBarAssembly {
    
    // MARK: - Private properties
    
    private let mainAssembly: IMainAssembly
    private let clientsAssembly: (any IScreenAssembly)?
    private let ordersAssembly: (any IScreenAssembly)?
    private let statisticsAssembly: (any IScreenAssembly)?
    
    // MARK: - Init
    
    init(
        mainAssembly: IMainAssembly,
        clientsAssembly: (any IScreenAssembly)? = nil,
        ordersAssembly: (any IScreenAssembly)? = nil,
        statisticsAssembly: (any IScreenAssembly)? = nil
    ) {
        self.mainAssembly = mainAssembly
        self.clientsAssembly = clientsAssembly
        self.ordersAssembly = ordersAssembly
        self.statisticsAssembly = statisticsAssembly
    }
    
    // MARK: - Public methods
    
    func assembly() -> UIViewController {
        let controllers: [RootTab: UIViewController] = [
            .home: makeController(
                assembly: mainAssembly
            ),
            .clients: makeController(
                assembly: clientsAssembly
            ),
            .orders: makeController(
                assembly: ordersAssembly
            ),
            .statistics: makeController(
                assembly: statisticsAssembly
            )
        ]
        
        return RootTabBarController(controllers: controllers)
    }
    
    // MARK: - Private methods
    
    private func makeController(
        assembly: (any IScreenAssembly)?
    ) -> UINavigationController {
        let navigationController = UINavigationController()
        navigationController.setNavigationBarHidden(true, animated: false)
        
        guard let assembly else {
            navigationController.setViewControllers(
                [ViewController()],
                animated: false
            )
            return navigationController
        }
        let viewController = assembly.assembly(
            navigationController: navigationController
        )
        navigationController.setViewControllers([viewController], animated: false)
        return navigationController
    }
}
