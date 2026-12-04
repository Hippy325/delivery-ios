//
//  AuthorKeychain.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import Foundation
import Security

final class AuthorKeychain: IAuthorKeychain {

    // MARK: - Public properties

    static let shared = AuthorKeychain()

    // MARK: - Private properties

    private let service: String
    private let account = "author_id"

    private var baseQuery: [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecAttrSynchronizable as String: false
        ]
    }

    // MARK: - Init

    init(service: String = Bundle.main.bundleIdentifier ?? "Delivery") {
        self.service = service
    }

    // MARK: - Public methods

    func save(_ authorID: Int) throws {
        let data = Data(String(authorID).utf8)

        let updateStatus = SecItemUpdate(
            baseQuery as CFDictionary,
            [kSecValueData as String: data] as CFDictionary
        )

        switch updateStatus {
        case errSecSuccess:
            return

        case errSecItemNotFound:
            var query = baseQuery
            query[kSecValueData as String] = data
            query[kSecAttrAccessible as String] =
                kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly

            let addStatus = SecItemAdd(query as CFDictionary, nil)
            guard addStatus == errSecSuccess else {
                throw KeychainError.status(addStatus)
            }

        default:
            throw KeychainError.status(updateStatus)
        }
    }

    func read() throws -> Int? {
        var query = baseQuery
        query[kSecReturnData as String] = true
        query[kSecMatchLimit as String] = kSecMatchLimitOne

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        switch status {
        case errSecSuccess:
            guard
                let data = result as? Data,
                let string = String(data: data, encoding: .utf8),
                let authorID = Int(string)
            else {
                throw KeychainError.invalidData
            }

            return authorID

        case errSecItemNotFound:
            return nil

        default:
            throw KeychainError.status(status)
        }
    }

    func delete() throws {
        let status = SecItemDelete(baseQuery as CFDictionary)

        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw KeychainError.status(status)
        }
    }
}
