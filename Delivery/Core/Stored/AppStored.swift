//
//  AppStored.swift
//  Delivery
//
//  Created by Tigran Garibyan on 04.12.2026.
//

import Foundation

final class AppStored: IAppStored {

    static let shared = AppStored(userDefaults: .standard)

    private enum Keys {
        static let hasLaunchedBefore = "app.hasLaunchedBefore"
        static let legacyFirstLaunch = "firstLaunch"
    }

    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults) {
        self.userDefaults = userDefaults
    }

    func hasLaunchedBefore() -> Bool {
        if userDefaults.bool(forKey: Keys.hasLaunchedBefore) {
            return true
        }

        // Сохраняем поведение для установок, где использовался старый ключ.
        if userDefaults.bool(forKey: Keys.legacyFirstLaunch) {
            userDefaults.set(true, forKey: Keys.hasLaunchedBefore)
            userDefaults.removeObject(forKey: Keys.legacyFirstLaunch)
            return true
        }

        return false
    }

    func setHasLaunchedBefore() {
        userDefaults.set(true, forKey: Keys.hasLaunchedBefore)
    }
}
