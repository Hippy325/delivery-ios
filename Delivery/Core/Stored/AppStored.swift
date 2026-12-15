//
//  AppStored.swift
//  Delivery
//
//  Created by Tigran Garibyan on 04.12.2026.
//

import Foundation

final class AppStored: IAppStored {

    // MARK: - Nested types

    private enum Keys {
        static let hasLaunchedBefore = "app.hasLaunchedBefore"
        static let legacyFirstLaunch = "firstLaunch"
    }

    // MARK: - Public properties

    static let shared = AppStored(userDefaults: .standard)

    // MARK: - Private properties

    private let userDefaults: UserDefaults

    // MARK: - Init

    init(userDefaults: UserDefaults) {
        self.userDefaults = userDefaults
    }

    // MARK: - Public methods

    func hasLaunchedBefore() -> Bool {
        if userDefaults.bool(forKey: Keys.hasLaunchedBefore) {
            return true
        }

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
    
    func getNickname() -> String? {
        userDefaults.string(forKey: "UserNickname")
    }
    
    func saveNickName(_ nickname: String) {
        userDefaults.set(nickname, forKey: "UserNickname")
    }
}
