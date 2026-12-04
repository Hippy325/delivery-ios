//
//  AppConfig.swift
//  Delivery
//
//  Created by Tigran Garibyan on 01.12.2026.
//

import Foundation

enum AppConfig {

    // MARK: - Public properties

    static var apiBaseURL: URL? {
        guard
            let value = values["API_BASE_URL"] as? String,
            !value.isEmpty
        else {
            return nil
        }

        return URL(string: value)
    }

    // MARK: - Private properties

    private static let values: [String: Any] = {
        guard
            let url = Bundle.main.url(forResource: "AppConfig", withExtension: "plist"),
            let data = try? Data(contentsOf: url),
            let plist = try? PropertyListSerialization.propertyList(
                from: data,
                options: [],
                format: nil
            ) as? [String: Any]
        else {
            return [:]
        }

        return plist
    }()
}
