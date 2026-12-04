//
//  SceneDelegate.swift
//  Delivery
//
//  Created by Tigran Garibyan on 14.11.2026.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    // MARK: - Public properties

    var window: UIWindow?

    // MARK: - Private properties

    private let appAssembly = AppAssembly()

    // MARK: - Lifecycle

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let scene = (scene as? UIWindowScene) else { return }

        appAssembly.clearKeychain()

        window = UIWindow(windowScene: scene)
        window?.rootViewController = appAssembly.startNavigationController()
        window?.makeKeyAndVisible()
    }
}
