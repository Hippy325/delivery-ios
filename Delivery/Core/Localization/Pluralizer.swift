//
//  Pluralizer.swift
//  Delivery
//
//  Created by Tigran Garibyan on 08.12.2026.
//

import Foundation

final class Pluralizer {

    // MARK: - Init

    private init() {}

    // MARK: - Public methods

    static func pluralized(
        _ count: Int,
        one: String,
        few: String,
        many: String
    ) -> String {
        let remainder100 = abs(count) % 100
        let remainder10 = abs(count) % 10

        if (11...14).contains(remainder100) {
            return many
        }

        switch remainder10 {
        case 1:
            return one
        case 2...4:
            return few
        default:
            return many
        }
    }
}
