//
//  AppSecrets.swift
//  Delivery
//
//  Created by Tigran Garibyan on 29.11.2026.
//

import Foundation

enum AppSecrets {

    // MARK: - Public properties

    static var apiKey: String? {
        guard
            let value = values["API_KEY"] as? String,
            !value.isEmpty,
            value != "YOUR_API_KEY_HERE"
        else {
            return nil
        }

        return value
    }

    // MARK: - Private properties

    private static let values: [String: Any] = {
        guard
            let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist"),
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
