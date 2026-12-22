import XCTest
@testable import Delivery

final class MainServiceTests: XCTestCase {

    func testServicePerformsOrdersRequestAndForwardsSuccess() {
        let apiClient = APIClientSpy()
        apiClient.responseData = Data(
            """
            {
              "items": [],
              "total": 0,
              "limit": 0,
              "offset": 0
            }
            """.utf8
        )
        let service = MainService(apiClient: apiClient)

        var receivedResult: Result<MainOrdersResponseDTO, APIError>?
        let cancellable = service.getTodayOrders { result in
            receivedResult = result
        }

        XCTAssertEqual(apiClient.performCallCount, 1)
        XCTAssertTrue(apiClient.lastRequest is MainOrdersRequest)
        XCTAssertEqual(apiClient.lastRequest?.path, "/api/v1/orders")
        XCTAssertTrue((cancellable as? TestCancellable) === apiClient.cancellable)

        guard case .success(let response) = receivedResult else {
            XCTFail("Expected success")
            return
        }
        XCTAssertTrue(response.items.isEmpty)
        XCTAssertEqual(response.total, 0)
    }

    func testServiceForwardsFailure() {
        let apiClient = APIClientSpy()
        apiClient.error = .timeout
        let service = MainService(apiClient: apiClient)

        var receivedResult: Result<MainOrdersResponseDTO, APIError>?
        _ = service.getTodayOrders { result in
            receivedResult = result
        }

        guard case .failure(let error) = receivedResult else {
            XCTFail("Expected failure")
            return
        }
        if case .timeout = error {
        } else {
            XCTFail("Expected timeout, got \(error)")
        }
    }
}
