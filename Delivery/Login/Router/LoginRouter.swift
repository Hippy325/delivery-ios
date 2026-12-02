//
//  LoginRouter.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import UIKit

final class LoginRouter: ILoginRouter {
    
    weak var viewController: UIViewController?
    
    func moveToMain() {
        viewController?.navigationController?.pushViewController(
            ViewController(nibName: nil, bundle: nil),
            animated: true
        )
    }
}
