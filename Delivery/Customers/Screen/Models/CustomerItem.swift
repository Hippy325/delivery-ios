//
//  CustomerItem.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import Foundation

struct CustomerItem {

    // MARK: - Public properties

    let id: Int
    let name: String
    let phone: String
    let address: String?
    let totalAmount: Int
    let ordersCount: Int
    let isRegular: Bool
    let createdAt: Date?
    let lastOrderAt: Date?

    var hasAddress: Bool {
        address != nil
    }

    // MARK: - Private properties

    private static let isoFormatterWithFractionalSeconds: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return formatter
    }()

    private static let isoFormatter: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime]
        return formatter
    }()

    private static let fallbackDateFormatters: [DateFormatter] = {
        let formats = [
            "yyyy-MM-dd'T'HH:mm:ss.SSSSSS",
            "yyyy-MM-dd'T'HH:mm:ss.SSS",
            "yyyy-MM-dd'T'HH:mm:ss",
            "yyyy-MM-dd HH:mm:ss",
            "yyyy-MM-dd"
        ]

        return formats.map { format in
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.timeZone = .current
            formatter.dateFormat = format
            return formatter
        }
    }()

    // MARK: - Public methods

    static func make(from dto: CustomerDTO) -> CustomerItem {
        CustomerItem(
            id: dto.id,
            name: nonEmpty(dto.pseudonym) ?? "Клиент",
            phone: formatPhone(raw: dto.phoneRaw, e164: dto.phoneE164),
            address: makeAddress(from: dto.addresses),
            totalAmount: dto.stats.totalPriceRubActive,
            ordersCount: dto.stats.ordersCountActive,
            isRegular: dto.stats.isRepeat,
            createdAt: parseDate(dto.createdAt),
            lastOrderAt: parseDate(dto.stats.lastOrderAtActive)
        )
    }

    // MARK: - Private methods

    private static func nonEmpty(_ value: String?) -> String? {
        guard let value else { return nil }
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }

    private static func makeAddress(from addresses: [CustomerAddressDTO]) -> String? {
        let validAddresses = addresses.compactMap { address -> (CustomerAddressDTO, String)? in
            guard let text = nonEmpty(address.addressText) else { return nil }
            return (address, text)
        }

        if let defaultAddress = validAddresses.first(where: { $0.0.isDefault }) {
            return defaultAddress.1
        }

        return validAddresses.first?.1
    }

    private static func formatPhone(raw: String, e164: String) -> String {
        let source = nonEmpty(raw) ?? e164
        let digits = source.filter(\.isNumber)

        let nationalNumber: String
        if digits.count == 11, digits.hasPrefix("7") || digits.hasPrefix("8") {
            nationalNumber = String(digits.dropFirst())
        } else if digits.count == 10 {
            nationalNumber = digits
        } else {
            return source
        }

        let area = nationalNumber.prefix(3)
        let first = nationalNumber.dropFirst(3).prefix(3)
        let second = nationalNumber.dropFirst(6).prefix(2)
        let third = nationalNumber.dropFirst(8).prefix(2)
        return "+7 \(area) \(first)-\(second)-\(third)"
    }

    private static func parseDate(_ value: String?) -> Date? {
        guard let value, !value.isEmpty else { return nil }

        if let date = isoFormatterWithFractionalSeconds.date(from: value) {
            return date
        }

        if let date = isoFormatter.date(from: value) {
            return date
        }

        for formatter in fallbackDateFormatters {
            if let date = formatter.date(from: value) {
                return date
            }
        }

        return nil
    }
}
