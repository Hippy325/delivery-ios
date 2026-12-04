//
//  ILoginAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 03.12.2026.
//

import UIKit

protocol ILoginAssembly {

    // MARK: - Public methods

    func assembly(
        navigationController: UINavigationController?
    ) -> UIViewController
}
