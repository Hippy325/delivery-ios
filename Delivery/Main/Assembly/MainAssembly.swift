//
//  MainViewControllerAssembly.swift
//  Delivery
//
//  Created by Tigran Garibyan on 03.12.2026.
//

import UIKit

final class MainAssembly: IMainAssembly {
    
    func assembly() -> UIViewController {
        return ViewController(nibName: nil, bundle: nil)
    }
}
