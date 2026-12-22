import Foundation
@testable import Delivery

enum Fixtures {

    // MARK: - Main

    static func mainOrderDTO(
        id: Int = 1,
        customerID: Int = 1,
        number: Int = 14,
        price: Int = 1_000,
        isCancelled: Bool = false,
        createdAt: String? = "2026-12-16T10:20:00",
        recipientName: String? = "Мария",
        addressText: String? = "ул. Мира, 12"
    ) -> MainOrderDTO {
        MainOrderDTO(
            id: id,
            customerID: customerID,
            customerOrderNumber: number,
            priceRub: price,
            comment: nil,
            clientRequestID: nil,
            addressID: nil,
            addressText: addressText,
            latitude: nil,
            longitude: nil,
            mapURL: nil,
            addressComment: nil,
            recipientName: recipientName,
            recipientPhoneRaw: nil,
            recipientPhoneE164: nil,
            isCancelled: isCancelled,
            cancelComment: nil,
            cancelledAt: nil,
            cancelledByAuthorID: nil,
            createdByAuthorID: 1,
            updatedByAuthorID: 1,
            createdAt: createdAt,
            updatedAt: nil
        )
    }

    static func mainOrdersResponse(
        items: [MainOrderDTO],
        total: Int? = nil,
        limit: Int = 100,
        offset: Int = 0
    ) -> MainOrdersResponseDTO {
        MainOrdersResponseDTO(
            items: items,
            total: total ?? items.count,
            limit: limit,
            offset: offset
        )
    }

    // MARK: - Customers

    static func addressDTO(
        id: Int = 1,
        customerID: Int = 1,
        text: String? = "ул. Мира, 12",
        isDefault: Bool = true
    ) -> CustomerAddressDTO {
        CustomerAddressDTO(
            id: id,
            customerID: customerID,
            label: nil,
            addressText: text,
            latitude: nil,
            longitude: nil,
            mapURL: nil,
            comment: nil,
            isDefault: isDefault,
            createdByAuthorID: 1,
            updatedByAuthorID: 1,
            createdAt: nil,
            updatedAt: nil
        )
    }

    static func customerDTO(
        id: Int = 1,
        pseudonym: String? = "Мария",
        phoneRaw: String = "+7 902 118-45-67",
        phoneE164: String = "+79021184567",
        addresses: [CustomerAddressDTO] = [],
        ordersCountActive: Int = 12,
        ordersCountCancelled: Int = 0,
        ordersCountTotal: Int = 12,
        totalPriceRubActive: Int = 15_400,
        averagePriceRubActive: Double = 1_283.33,
        lastOrderAtActive: String? = "2026-12-20T18:00:00",
        isRepeat: Bool = true,
        createdAt: String? = "2026-10-01T09:00:00"
    ) -> CustomerDTO {
        CustomerDTO(
            id: id,
            pseudonym: pseudonym,
            phoneRaw: phoneRaw,
            phoneE164: phoneE164,
            notes: nil,
            addresses: addresses,
            stats: CustomerStatsDTO(
                ordersCountActive: ordersCountActive,
                ordersCountCancelled: ordersCountCancelled,
                ordersCountTotal: ordersCountTotal,
                totalPriceRubActive: totalPriceRubActive,
                averagePriceRubActive: averagePriceRubActive,
                lastOrderAtActive: lastOrderAtActive,
                lastCancelledAt: nil,
                isRepeat: isRepeat
            ),
            createdByAuthorID: 1,
            updatedByAuthorID: 1,
            createdAt: createdAt,
            updatedAt: nil
        )
    }

    static func customersResponse(
        items: [CustomerDTO],
        total: Int? = nil,
        limit: Int = 30,
        offset: Int = 0
    ) -> CustomersResponseDTO {
        CustomersResponseDTO(
            items: items,
            total: total ?? items.count,
            limit: limit,
            offset: offset
        )
    }

    // MARK: - Dates

    static func date(_ value: String) -> Date {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = .current
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return formatter.date(from: value)!
    }

    static func localTimestamp(_ date: Date = .now) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = .current
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        return formatter.string(from: date)
    }
}
