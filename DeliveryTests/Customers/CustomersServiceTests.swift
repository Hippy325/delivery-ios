import XCTest
@testable import Delivery

final class CustomersServiceTests: XCTestCase {

    func testServicePerformsCustomersRequestAndForwardsSuccess() {
        let apiClient = APIClientSpy()
        apiClient.responseData = Data(
            """
            {
              "items": [],
              "total": 0,
              "limit": 30,
              "offset": 0
            }
            """.utf8
        )
        let service = CustomersService(apiClient: apiClient)

        var receivedResult: Result<CustomersResponseDTO, APIError>?
        let cancellable = service.getCustomers(query: "Мария") { result in
            receivedResult = result
        }

        XCTAssertEqual(apiClient.performCallCount, 1)
        XCTAssertTrue(apiClient.lastRequest is CustomersRequest)
        XCTAssertEqual(apiClient.lastRequest?.path, "/api/v1/customers")
        XCTAssertEqual(apiClient.lastRequest?.query["q"], "Мария")
        XCTAssertEqual(apiClient.lastRequest?.query["limit"], "30")
        XCTAssertEqual(apiClient.lastRequest?.query["offset"], "0")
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
        let service = CustomersService(apiClient: apiClient)

        var receivedResult: Result<CustomersResponseDTO, APIError>?
        _ = service.getCustomers(query: nil) { result in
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
