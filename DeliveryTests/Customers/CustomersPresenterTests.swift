import XCTest
@testable import Delivery

final class CustomersPresenterTests: XCTestCase {

    func testLoadDataShowsLoadingAndUpdatesTableWithDefaultSort() {
        let sut = makeSUT()

        sut.presenter.loadData()

        XCTAssertEqual(sut.view.showLoadingCount, 1)
        XCTAssertEqual(sut.view.hideLoadingCount, 0)
        XCTAssertEqual(sut.service.receivedQueries.count, 1)
        XCTAssertNil(sut.service.receivedQueries[0])

        sut.service.complete(with: .success(makeResponse()))

        XCTAssertEqual(sut.view.hideLoadingCount, 1)
        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [1, 3, 2])
        XCTAssertEqual(
            sut.view.headerUpdates.last,
            CustomersViewSpy.HeaderUpdate(
                totalCount: 24,
                addressesCount: 2,
                shownCount: 3
            )
        )
        XCTAssertEqual(sut.view.sortTypeUpdates.last, .totalAmount)
        XCTAssertEqual(sut.view.filterUpdates.last, .all)
        XCTAssertTrue(sut.view.errors.isEmpty)
    }

    func testLoadDataFailureShowsError() {
        let sut = makeSUT()

        sut.presenter.loadData()
        sut.service.complete(with: .failure(.timeout))

        XCTAssertEqual(sut.view.hideLoadingCount, 1)
        guard let error = sut.view.errors.first as? APIError else {
            XCTFail("Expected API error")
            return
        }
        if case .timeout = error {
        } else {
            XCTFail("Expected timeout, got \(error)")
        }
        XCTAssertTrue(sut.view.tableUpdates.isEmpty)
    }

    func testSortByOrdersCount() {
        let sut = makeLoadedSUT()

        sut.presenter.updateSortType(.ordersCount)

        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [2, 3, 1])
        XCTAssertEqual(sut.view.sortTypeUpdates.last, .ordersCount)
    }

    func testSortByCreatedAt() {
        let sut = makeLoadedSUT()

        sut.presenter.updateSortType(.createdAt)

        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [3, 2, 1])
        XCTAssertEqual(sut.view.sortTypeUpdates.last, .createdAt)
    }

    func testSortByLastOrderAt() {
        let sut = makeLoadedSUT()

        sut.presenter.updateSortType(.lastOrderAt)

        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [2, 1, 3])
        XCTAssertEqual(sut.view.sortTypeUpdates.last, .lastOrderAt)
    }

    func testFilterRegularNoAddressAndAll() {
        let sut = makeLoadedSUT()

        sut.presenter.updateFilter(.regular)
        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [1, 3])
        XCTAssertEqual(sut.view.headerUpdates.last?.shownCount, 2)
        XCTAssertEqual(sut.view.filterUpdates.last, .regular)

        sut.presenter.updateFilter(.noAddress)
        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [3])
        XCTAssertEqual(sut.view.headerUpdates.last?.shownCount, 1)
        XCTAssertEqual(sut.view.filterUpdates.last, .noAddress)

        sut.presenter.updateFilter(.all)
        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [1, 3, 2])
        XCTAssertEqual(sut.view.headerUpdates.last?.shownCount, 3)
        XCTAssertEqual(sut.view.filterUpdates.last, .all)
    }

    func testSearchByNamePhoneAndAddress() {
        let sut = makeLoadedSUT()

        sut.presenter.updateSearchQuery("мария")
        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [1])
        XCTAssertEqual(sut.view.headerUpdates.last?.shownCount, 1)

        sut.presenter.updateSearchQuery("927 330")
        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [3])

        sut.presenter.updateSearchQuery("904771")
        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [2])

        sut.presenter.updateSearchQuery("ленина")
        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [2])

        sut.presenter.updateSearchQuery("   ")
        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [1, 3, 2])

        sut.presenter.updateSearchQuery("нет такого")
        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [])
        XCTAssertEqual(sut.view.headerUpdates.last?.shownCount, 0)
    }

    func testSearchCombinesWithFilter() {
        let sut = makeLoadedSUT()

        sut.presenter.updateFilter(.regular)
        sut.presenter.updateSearchQuery("ольга")

        XCTAssertEqual(sut.view.tableUpdates.last?.map(\.id), [3])
        XCTAssertEqual(sut.view.headerUpdates.last?.shownCount, 1)
        XCTAssertEqual(sut.view.headerUpdates.last?.totalCount, 24)
    }

    func testDidSelectCustomerRoutesToRouter() {
        let sut = makeSUT()
        let customer = CustomerItem.make(
            from: Fixtures.customerDTO(id: 7)
        )

        sut.presenter.didSelectCustomer(customer)

        XCTAssertEqual(sut.router.selectedCustomers.map(\.id), [7])
    }

    func testLoadDataCancelsPreviousRequest() {
        let sut = makeSUT()

        sut.presenter.loadData()
        let firstRequest = sut.service.cancellables[0]
        sut.presenter.loadData()
        let secondRequest = sut.service.cancellables[1]

        XCTAssertTrue(firstRequest.isCancelled)
        XCTAssertFalse(secondRequest.isCancelled)
        XCTAssertEqual(sut.service.receivedQueries.count, 2)
    }

    func testDeinitCancelsActiveRequest() {
        let service = CustomersServiceSpy()
        let view = CustomersViewSpy()
        let router = CustomersRouterSpy()

        var presenter: CustomersPresenter? = CustomersPresenter(
            service: service,
            router: router
        )
        presenter?.view = view
        presenter?.loadData()

        let cancellable = service.cancellables[0]
        XCTAssertFalse(cancellable.isCancelled)

        presenter = nil

        XCTAssertTrue(cancellable.isCancelled)
    }

    // MARK: - Helpers

    private func makeSUT() -> (
        presenter: CustomersPresenter,
        service: CustomersServiceSpy,
        view: CustomersViewSpy,
        router: CustomersRouterSpy
    ) {
        let service = CustomersServiceSpy()
        let view = CustomersViewSpy()
        let router = CustomersRouterSpy()
        let presenter = CustomersPresenter(
            service: service,
            router: router
        )
        presenter.view = view
        return (presenter, service, view, router)
    }

    private func makeLoadedSUT() -> (
        presenter: CustomersPresenter,
        service: CustomersServiceSpy,
        view: CustomersViewSpy,
        router: CustomersRouterSpy
    ) {
        let sut = makeSUT()
        sut.presenter.loadData()
        sut.service.complete(with: .success(makeResponse()))
        return sut
    }

    private func makeResponse() -> CustomersResponseDTO {
        Fixtures.customersResponse(
            items: [
                Fixtures.customerDTO(
                    id: 1,
                    pseudonym: "Мария",
                    phoneRaw: "+7 902 118-45-67",
                    addresses: [
                        Fixtures.addressDTO(
                            customerID: 1,
                            text: "ул. Мира, 12"
                        )
                    ],
                    ordersCountActive: 6,
                    ordersCountTotal: 6,
                    totalPriceRubActive: 15_400,
                    lastOrderAtActive: "2026-12-20T18:00:00",
                    isRepeat: true,
                    createdAt: "2026-10-01T09:00:00"
                ),
                Fixtures.customerDTO(
                    id: 2,
                    pseudonym: "Алексей П.",
                    phoneRaw: "+7 904 771-02-19",
                    addresses: [
                        Fixtures.addressDTO(
                            customerID: 2,
                            text: "пр-т Ленина, 4"
                        )
                    ],
                    ordersCountActive: 12,
                    ordersCountTotal: 12,
                    totalPriceRubActive: 7_800,
                    lastOrderAtActive: "2026-12-21T12:00:00",
                    isRepeat: false,
                    createdAt: "2026-11-15T09:00:00"
                ),
                Fixtures.customerDTO(
                    id: 3,
                    pseudonym: "Ольга С.",
                    phoneRaw: "+7 927 330-88-14",
                    addresses: [],
                    ordersCountActive: 9,
                    ordersCountTotal: 9,
                    totalPriceRubActive: 9_100,
                    lastOrderAtActive: "2026-12-19T10:00:00",
                    isRepeat: true,
                    createdAt: "2026-12-01T09:00:00"
                )
            ],
            total: 24
        )
    }
}
