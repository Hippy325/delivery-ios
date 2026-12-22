import XCTest
@testable import Delivery

final class MainModelsTests: XCTestCase {

    func testMainOrderMakeMapsDTOFields() throws {
        let dto = Fixtures.mainOrderDTO(
            id: 10,
            customerID: 7,
            number: 14,
            price: 1_250,
            isCancelled: false,
            createdAt: "2026-12-16T14:20:00",
            recipientName: "Мария",
            addressText: "ул. Мира, 12"
        )

        let order = try XCTUnwrap(MainOrder.make(from: dto))

        XCTAssertEqual(order.id, 10)
        XCTAssertEqual(order.customerID, 7)
        XCTAssertEqual(order.number, 14)
        XCTAssertEqual(order.priceRub, 1_250)
        XCTAssertEqual(order.amount, "1 250 ₽")
        XCTAssertEqual(order.time, "14:20")
        XCTAssertEqual(order.clientName, "Мария")
        XCTAssertEqual(order.address, "ул. Мира, 12")
        XCTAssertFalse(order.isCanceled)
        if case .active = order.status {
        } else {
            XCTFail("Expected active status")
        }
    }

    func testMainOrderMakeUsesFallbacksForMissingFields() throws {
        let dto = Fixtures.mainOrderDTO(
            id: 11,
            number: 0,
            isCancelled: true,
            recipientName: nil,
            addressText: nil
        )

        let order = try XCTUnwrap(MainOrder.make(from: dto))

        XCTAssertEqual(order.number, 11)
        XCTAssertEqual(order.clientName, "Клиент")
        XCTAssertEqual(order.address, "Адрес не указан")
        XCTAssertTrue(order.isCanceled)
        if case .canceled = order.status {
        } else {
            XCTFail("Expected canceled status")
        }
    }

    func testMainOrderMakeReturnsNilWithoutValidCreatedAt() {
        XCTAssertNil(
            MainOrder.make(
                from: Fixtures.mainOrderDTO(createdAt: nil)
            )
        )
        XCTAssertNil(
            MainOrder.make(
                from: Fixtures.mainOrderDTO(createdAt: "not a date")
            )
        )
    }

    func testMainScreenModelFiltersCurrentDaySortsOrdersAndBuildsSummary() {
        let now = Fixtures.date("2026-12-16 12:00:00")
        let response = Fixtures.mainOrdersResponse(
            items: [
                Fixtures.mainOrderDTO(
                    id: 1,
                    customerID: 1,
                    price: 1_000,
                    createdAt: "2026-12-16T10:20:00"
                ),
                Fixtures.mainOrderDTO(
                    id: 2,
                    customerID: 1,
                    price: 2_000,
                    isCancelled: true,
                    createdAt: "2026-12-16T13:05:00"
                ),
                Fixtures.mainOrderDTO(
                    id: 3,
                    customerID: 2,
                    price: 500,
                    createdAt: "2026-12-15T13:05:00"
                ),
                Fixtures.mainOrderDTO(
                    id: 4,
                    customerID: 2,
                    price: 500,
                    createdAt: "2026-12-16T09:00:00"
                ),
                Fixtures.mainOrderDTO(
                    id: 5,
                    customerID: 3,
                    price: 700,
                    createdAt: nil
                )
            ]
        )

        let model = MainScreenModel.make(
            from: response,
            now: now
        )

        XCTAssertEqual(model.orders.map(\.id), [2, 1, 4])
        XCTAssertEqual(model.summary.ordersCount, 3)
        XCTAssertEqual(model.summary.totalAmount, 3_500)
        XCTAssertEqual(model.summary.clientsCount, 2)
        XCTAssertEqual(model.summary.canceledCount, 1)
        XCTAssertEqual(model.summary.averageCheck, 1_166)
        XCTAssertEqual(model.regularClientsCount, 0)
    }

    func testMainSummaryForEmptyOrdersIsZero() {
        let summary = MainSummary.make(from: [])

        XCTAssertEqual(summary.ordersCount, 0)
        XCTAssertEqual(summary.totalAmount, 0)
        XCTAssertEqual(summary.clientsCount, 0)
        XCTAssertEqual(summary.canceledCount, 0)
        XCTAssertEqual(summary.averageCheck, 0)
    }

    func testMainOrdersRequestUsesTodayDateRange() {
        let request = MainOrdersRequest()
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        let today = formatter.string(from: .now)

        XCTAssertEqual(request.path, "/api/v1/orders")
        XCTAssertEqual(request.method, .GET)
        XCTAssertEqual(request.query["date_from"], today)
        XCTAssertEqual(request.query["date_to"], today)
    }

    func testMainOrderDTOsDecodeFromAPIJSONWithNullableFields() throws {
        let json = """
        {
          "items": [
            {
              "id": 1,
              "customer_id": 2,
              "customer_order_number": 3,
              "price_rub": 1000,
              "is_cancelled": false,
              "created_by_author_id": 1,
              "updated_by_author_id": 1,
              "created_at": null
            }
          ],
          "total": 1,
          "limit": 1,
          "offset": 0
        }
        """

        let response = try JSONDecoder().decode(
            MainOrdersResponseDTO.self,
            from: Data(json.utf8)
        )

        XCTAssertEqual(response.items.count, 1)
        XCTAssertEqual(response.items[0].id, 1)
        XCTAssertNil(response.items[0].createdAt)
        XCTAssertNil(response.items[0].addressText)
    }
}
