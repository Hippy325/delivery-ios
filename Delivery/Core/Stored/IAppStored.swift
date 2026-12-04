//
//  IAppStored.swift
//  Delivery
//
//  Created by Tigran Garibyan on 04.12.2026.
//

import Foundation

protocol IAppStored {

    // MARK: - Public methods

    func hasLaunchedBefore() -> Bool
    func setHasLaunchedBefore()
}
