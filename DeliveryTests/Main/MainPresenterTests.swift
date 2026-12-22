import XCTest
@testable import Delivery

final class MainPresenterTests: XCTestCase {

    func testLoadDataSuccessUpdatesView() {
        let sut = makeSUT()
        sut.appStored.nickname = "Tigran"

        sut.presenter.loadData()

        XCTAssertEqual(sut.view.showLoadingCount, 1)
        XCTAssertEqual(sut.service.callCount, 1)
        XCTAssertEqual(sut.view.hideLoadingCount, 0)

        let response = Fixtures.mainOrdersResponse(
            items: [
                Fixtures.mainOrderDTO(
                    id: 1,
                    customerID: 1,
                    price: 1_000,
                    createdAt: Fixtures.localTimestamp()
                )
            ]
        )
        sut.service.complete(with: .success(response))

        XCTAssertEqual(sut.view.hideLoadingCount, 1)
        XCTAssertEqual(sut.view.greetings.last, "Tigran")
        XCTAssertEqual(sut.view.summaries.last?.ordersCount, 1)
        XCTAssertEqual(sut.view.summaries.last?.totalAmount, 1_000)
        XCTAssertEqual(sut.view.summaries.last?.clientsCount, 1)
        XCTAssertEqual(sut.view.summaries.last?.canceledCount, 0)
        XCTAssertEqual(sut.view.summaries.last?.averageCheck, 1_000)
        XCTAssertEqual(sut.view.regularClientsCounts.last, 0)
        XCTAssertEqual(sut.view.orderUpdates.last?.map(\.id), [1])
        XCTAssertTrue(sut.view.errors.isEmpty)
    }

    func testLoadDataWithoutStoredNicknameUsesEmptyGreeting() {
        let sut = makeSUT()
        sut.appStored.nickname = nil

        sut.presenter.loadData()
        sut.service.complete(
            with: .success(Fixtures.mainOrdersResponse(items: []))
        )

        XCTAssertEqual(sut.view.greetings.last, "")
        XCTAssertEqual(sut.view.summaries.last?.ordersCount, 0)
        XCTAssertEqual(sut.view.orderUpdates.last?.count, 0)
    }

    func testLoadDataFailureShowsError() {
        let sut = makeSUT()

        sut.presenter.loadData()
        sut.service.complete(with: .failure(.noInternetConnection))

        XCTAssertEqual(sut.view.hideLoadingCount, 1)
        guard let error = sut.view.errors.first as? APIError else {
            XCTFail("Expected API error")
            return
        }
        if case .noInternetConnection = error {
        } else {
            XCTFail("Expected noInternetConnection, got \(error)")
        }
        XCTAssertTrue(sut.view.summaries.isEmpty)
        XCTAssertTrue(sut.view.orderUpdates.isEmpty)
    }

    func testLoadDataCancelsPreviousRequest() {
        let sut = makeSUT()

        sut.presenter.loadData()
        let firstRequest = sut.service.cancellables[0]
        sut.presenter.loadData()
        let secondRequest = sut.service.cancellables[1]

        XCTAssertTrue(firstRequest.isCancelled)
        XCTAssertFalse(secondRequest.isCancelled)
        XCTAssertEqual(sut.service.callCount, 2)
    }

    func testDeinitCancelsActiveRequest() {
        let service = MainServiceSpy()
        let view = MainViewSpy()
        let router = MainRouterSpy()
        let appStored = AppStoredSpy()

        var presenter: MainPresenter? = MainPresenter(
            service: service,
            router: router,
            appStored: appStored
        )
        presenter?.view = view
        presenter?.loadData()

        let cancellable = service.cancellables[0]
        XCTAssertFalse(cancellable.isCancelled)

        presenter = nil

        XCTAssertTrue(cancellable.isCancelled)
    }

    func testActionsRouteToRouter() throws {
        let sut = makeSUT()
        let order = try XCTUnwrap(
            MainOrder.make(
                from: Fixtures.mainOrderDTO(id: 42)
            )
        )

        sut.presenter.didTapNewOrder()
        sut.presenter.didTapRegularClients()
        sut.presenter.didTapAllOrders()
        sut.presenter.didSelectOrder(order)

        XCTAssertEqual(sut.router.showNewOrderCount, 1)
        XCTAssertEqual(sut.router.showRegularClientsCount, 1)
        XCTAssertEqual(sut.router.showAllOrdersCount, 1)
        XCTAssertEqual(sut.router.selectedOrders.map(\.id), [42])
    }

    // MARK: - Helpers

    private func makeSUT() -> (
        presenter: MainPresenter,
        service: MainServiceSpy,
        view: MainViewSpy,
        router: MainRouterSpy,
        appStored: AppStoredSpy
    ) {
        let service = MainServiceSpy()
        let view = MainViewSpy()
        let router = MainRouterSpy()
        let appStored = AppStoredSpy()
        let presenter = MainPresenter(
            service: service,
            router: router,
            appStored: appStored
        )
        presenter.view = view
        return (presenter, service, view, router, appStored)
    }
}
