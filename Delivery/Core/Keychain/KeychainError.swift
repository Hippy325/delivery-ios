//
//  KeychainError.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import Foundation
import Security

enum KeychainError: Error {
    case status(OSStatus)
    case invalidData
}

// MARK: - Extension LocalizedError

extension KeychainError: LocalizedError {

    // MARK: - Public properties

    var errorDescription: String? {
        switch self {
        case .status(let status):
            let message = SecCopyErrorMessageString(status, nil) as String?
            return "Ошибка Keychain: \(message ?? "OSStatus \(status)")"
        case .invalidData:
            return "Keychain вернул данные в неизвестном формате."
        }
    }
}
