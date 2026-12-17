//
//  IScreenAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 18.12.2026.
//

import UIKit

protocol IScreenAssembly {

    // MARK: - Public methods

    func assembly(
        navigationController: UINavigationController?
    ) -> UIViewController
}
