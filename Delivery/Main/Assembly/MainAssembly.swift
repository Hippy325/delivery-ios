//
//  MainViewControllerAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 03.12.2026.
//

import UIKit

final class MainAssembly: IMainAssembly {

    // MARK: - Public methods

    func assembly() -> UIViewController {
        return ViewController(nibName: nil, bundle: nil)
    }
}
