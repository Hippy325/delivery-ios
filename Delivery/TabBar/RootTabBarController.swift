//
//  RootTabBarController.swift
//  Delivery
//
//  Created by Tigran Garibyan on 16.12.2026.
//

import UIKit

final class RootTabBarController: UITabBarController {

    // MARK: - Private properties

    private let controllers: [RootTab: UIViewController]

    // MARK: - Init

    init(controllers: [RootTab: UIViewController]) {
        self.controllers = controllers
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupAppearance()
        setupTabs()
    }

    // MARK: - Private methods

    private func setupTabs() {
        viewControllers = RootTab.allCases.compactMap { tab in
            guard let controller = controllers[tab] else { return nil }

            controller.tabBarItem = UITabBarItem(
                title: tab.title,
                image: tab.image,
                selectedImage: tab.selectedImage
            )
            return controller
        }
    }

    private func setupAppearance() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .surface
        appearance.shadowColor = .line

        let itemAppearance = UITabBarItemAppearance()
        itemAppearance.normal.iconColor = .faint
        itemAppearance.normal.titleTextAttributes = [
            .foregroundColor: UIColor.faint,
            .font: UIFont.font(10, weight: .medium)
        ]
        itemAppearance.selected.iconColor = .primary
        itemAppearance.selected.titleTextAttributes = [
            .foregroundColor: UIColor.primary,
            .font: UIFont.font(10, weight: .demibold)
        ]

        appearance.stackedLayoutAppearance = itemAppearance
        appearance.inlineLayoutAppearance = itemAppearance
        appearance.compactInlineLayoutAppearance = itemAppearance

        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance
        tabBar.tintColor = .primary
        tabBar.unselectedItemTintColor = .faint
    }
}
