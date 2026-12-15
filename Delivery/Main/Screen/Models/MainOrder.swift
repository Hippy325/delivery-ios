//
//  MainOrder.swift
//  Delivery
//
//  Created by Tigran Garibyan on 16.12.2026.
//

import Foundation

struct MainOrder {

    // MARK: - Nested types

    enum Status {
        case active
        case canceled
    }

    // MARK: - Public properties

    let id: Int
    let customerID: Int
    let number: Int
    let status: Status
    let createdAt: Date
    let time: String
    let clientName: String
    let amount: String
    let priceRub: Int
    let address: String

    var isCanceled: Bool {
        status == .canceled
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

    private static let timeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateFormat = "HH:mm"
        return formatter
    }()

    private static let amountFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        formatter.maximumFractionDigits = 0
        return formatter
    }()

    // MARK: - Public methods

    static func make(from dto: MainOrderDTO) -> MainOrder? {
        guard
            let createdAtString = dto.createdAt,
            let createdAt = parseDate(createdAtString)
        else {
            return nil
        }

        let number = dto.customerOrderNumber > 0 ? dto.customerOrderNumber : dto.id
        let clientName = dto.recipientName.flatMap { $0.isEmpty ? nil : $0 } ?? "Клиент"
        let address = dto.addressText.flatMap { $0.isEmpty ? nil : $0 } ?? "Адрес не указан"

        return MainOrder(
            id: dto.id,
            customerID: dto.customerID,
            number: number,
            status: dto.isCancelled ? .canceled : .active,
            createdAt: createdAt,
            time: timeFormatter.string(from: createdAt),
            clientName: clientName,
            amount: formatAmount(dto.priceRub),
            priceRub: dto.priceRub,
            address: address
        )
    }

    // MARK: - Private methods

    private static func parseDate(_ value: String) -> Date? {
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

    private static func formatAmount(_ amount: Int) -> String {
        let string = amountFormatter.string(from: NSNumber(value: amount))
            ?? String(amount)
        return "\(string) ₽"
    }
}
