//
//  MainOrderDTO.swift
//  Delivery
//
//  Created by Tigran Garibyan on 15.12.2026.
//

struct MainOrderDTO: Codable {
    let id: Int
    let customerID: Int
    let customerOrderNumber: Int
    let priceRub: Int
    let comment: String?
    let clientRequestID: String?
    let addressID: Int?
    let addressText: String?
    let latitude: Double?
    let longitude: Double?
    let mapURL: String?
    let addressComment: String?
    let recipientName: String?
    let recipientPhoneRaw: String?
    let recipientPhoneE164: String?
    let isCancelled: Bool
    let cancelComment: String?
    let cancelledAt: String?
    let cancelledByAuthorID: Int?
    let createdByAuthorID: Int
    let updatedByAuthorID: Int
    let createdAt: String?
    let updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case customerID = "customer_id"
        case customerOrderNumber = "customer_order_number"
        case priceRub = "price_rub"
        case comment = "comment"
        case clientRequestID = "client_request_id"
        case addressID = "address_id"
        case addressText = "address_text"
        case latitude = "latitude"
        case longitude = "longitude"
        case mapURL = "map_url"
        case addressComment = "address_comment"
        case recipientName = "recipient_name"
        case recipientPhoneRaw = "recipient_phone_raw"
        case recipientPhoneE164 = "recipient_phone_e164"
        case isCancelled = "is_cancelled"
        case cancelComment = "cancel_comment"
        case cancelledAt = "cancelled_at"
        case cancelledByAuthorID = "cancelled_by_author_id"
        case createdByAuthorID = "created_by_author_id"
        case updatedByAuthorID = "updated_by_author_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
