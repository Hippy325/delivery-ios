//
//  SceneDelegate.swift
//  Delivery
//
//  Created by Tigran Garibyan on 14.11.2026.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    
    private let appAssembly = AppAssembly()
    
    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let scene = (scene as? UIWindowScene) else { return }
        
        window = UIWindow(windowScene: scene)
        window?.rootViewController = appAssembly.makeRootViewController()
        window?.makeKeyAndVisible()
    }
}

