import XCTest
@testable import Delivery

final class CustomersModelsTests: XCTestCase {

    func testCustomerItemMapsDTOFieldsAndSelectsDefaultAddress() throws {
        let dto = Fixtures.customerDTO(
            id: 3,
            pseudonym: "  Мария  ",
            phoneRaw: "89021234567",
            phoneE164: "+79021234567",
            addresses: [
                Fixtures.addressDTO(
                    id: 2,
                    customerID: 3,
                    text: "пр-т Ленина, 4",
                    isDefault: false
                ),
                Fixtures.addressDTO(
                    id: 1,
                    customerID: 3,
                    text: "ул. Мира, 12",
                    isDefault: true
                )
            ],
            ordersCountActive: 12,
            ordersCountCancelled: 1,
            ordersCountTotal: 13,
            totalPriceRubActive: 15_400,
            lastOrderAtActive: "2026-12-20T18:00:00",
            isRepeat: true,
            createdAt: "2026-10-01T09:00:00"
        )

        let item = CustomerItem.make(from: dto)

        XCTAssertEqual(item.id, 3)
        XCTAssertEqual(item.name, "Мария")
        XCTAssertEqual(item.phone, "+7 902 123-45-67")
        XCTAssertEqual(item.address, "ул. Мира, 12")
        XCTAssertTrue(item.hasAddress)
        XCTAssertEqual(item.totalAmount, 15_400)
        XCTAssertEqual(item.ordersCount, 12)
        XCTAssertTrue(item.isRegular)
        XCTAssertEqual(item.createdAt, Fixtures.date("2026-10-01 09:00:00"))
        XCTAssertEqual(item.lastOrderAt, Fixtures.date("2026-12-20 18:00:00"))
    }

    func testCustomerItemUsesFallbacksForMissingFields() {
        let dto = Fixtures.customerDTO(
            id: 4,
            pseudonym: "   ",
            phoneRaw: "",
            phoneE164: "+79021184567",
            addresses: [],
            ordersCountActive: 0,
            ordersCountCancelled: 0,
            ordersCountTotal: 0,
            totalPriceRubActive: 0,
            lastOrderAtActive: nil,
            isRepeat: false,
            createdAt: nil
        )

        let item = CustomerItem.make(from: dto)

        XCTAssertEqual(item.name, "Клиент")
        XCTAssertEqual(item.phone, "+7 902 118-45-67")
        XCTAssertNil(item.address)
        XCTAssertFalse(item.hasAddress)
        XCTAssertFalse(item.isRegular)
        XCTAssertNil(item.createdAt)
        XCTAssertNil(item.lastOrderAt)
    }

    func testCustomerItemUsesFirstValidNonDefaultAddress() {
        let dto = Fixtures.customerDTO(
            addresses: [
                Fixtures.addressDTO(id: 1, text: nil, isDefault: false),
                Fixtures.addressDTO(id: 2, text: "ул. Кирова, 8", isDefault: false)
            ]
        )

        let item = CustomerItem.make(from: dto)

        XCTAssertEqual(item.address, "ул. Кирова, 8")
        XCTAssertTrue(item.hasAddress)
    }

    func testCustomersScreenModelCountsTotalAndAddresses() {
        let response = Fixtures.customersResponse(
            items: [
                Fixtures.customerDTO(
                    id: 1,
                    addresses: [Fixtures.addressDTO(customerID: 1)]
                ),
                Fixtures.customerDTO(id: 2, addresses: []),
                Fixtures.customerDTO(
                    id: 3,
                    addresses: [Fixtures.addressDTO(customerID: 3)]
                )
            ],
            total: 24
        )

        let model = CustomersScreenModel.make(from: response)

        XCTAssertEqual(model.totalCount, 24)
        XCTAssertEqual(model.addressesCount, 2)
        XCTAssertEqual(model.customers.map(\.id), [1, 2, 3])
    }

    func testCustomersRequestBuildsDefaultAndSearchQueryParameters() {
        let defaultRequest = CustomersRequest()

        XCTAssertEqual(defaultRequest.path, "/api/v1/customers")
        XCTAssertEqual(defaultRequest.method, .GET)
        XCTAssertEqual(
            defaultRequest.query,
            ["limit": "30", "offset": "0"]
        )

        let searchRequest = CustomersRequest(
            query: "  Мария  ",
            limit: 10,
            offset: 5
        )

        XCTAssertEqual(
            searchRequest.query,
            ["limit": "10", "offset": "5", "q": "Мария"]
        )

        let blankRequest = CustomersRequest(query: "   ")
        XCTAssertNil(blankRequest.query["q"])
    }

    func testCustomersDTOsDecodeFromAPIJSON() throws {
        let json = """
        {
          "items": [
            {
              "id": 1,
              "pseudonym": "Мария",
              "phone_raw": "+7 902 118-45-67",
              "phone_e164": "+79021184567",
              "notes": null,
              "addresses": [
                {
                  "id": 11,
                  "customer_id": 1,
                  "label": "Дом",
                  "address_text": "ул. Мира, 12",
                  "latitude": 55.75,
                  "longitude": 37.62,
                  "map_url": null,
                  "comment": null,
                  "is_default": true,
                  "created_by_author_id": 1,
                  "updated_by_author_id": 1,
                  "created_at": "2026-12-01T10:00:00",
                  "updated_at": null
                }
              ],
              "stats": {
                "orders_count_active": 12,
                "orders_count_cancelled": 1,
                "orders_count_total": 13,
                "total_price_rub_active": 15400,
                "average_price_rub_active": 1283.33,
                "last_order_at_active": "2026-12-20T18:00:00",
                "last_cancelled_at": null,
                "is_repeat": true
              },
              "created_by_author_id": 1,
              "updated_by_author_id": 1,
              "created_at": "2026-10-01T09:00:00",
              "updated_at": null
            }
          ],
          "total": 24,
          "limit": 30,
          "offset": 0
        }
        """

        let response = try JSONDecoder().decode(
            CustomersResponseDTO.self,
            from: Data(json.utf8)
        )

        XCTAssertEqual(response.total, 24)
        XCTAssertEqual(response.items.count, 1)
        XCTAssertEqual(response.items[0].pseudonym, "Мария")
        XCTAssertEqual(response.items[0].addresses.first?.addressText, "ул. Мира, 12")
        XCTAssertEqual(response.items[0].stats.totalPriceRubActive, 15_400)
        XCTAssertEqual(response.items[0].stats.isRepeat, true)
    }
}
