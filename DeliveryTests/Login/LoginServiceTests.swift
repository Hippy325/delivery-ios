import XCTest
@testable import Delivery

final class LoginServiceTests: XCTestCase {

    func testLoginRequestUsesExpectedPathMethodAndBody() throws {
        let request = LoginRequest(nickname: "tigran")

        XCTAssertEqual(request.path, "/api/v1/authors/resolve")
        XCTAssertEqual(request.method, .POST)

        let body = try XCTUnwrap(request.body)
        let payload = try JSONSerialization.jsonObject(with: body) as? [String: String]
        XCTAssertEqual(payload, ["nickname": "tigran"])
    }

    func testServiceCallsAPIClientAndForwardsSuccess() {
        let apiClient = APIClientSpy()
        apiClient.responseData = Data(
            """
            {
              "id": 42,
              "nickname": "tigran",
              "created_at": "2026-12-01T10:00:00",
              "last_seen_at": "2026-12-01T10:00:00"
            }
            """.utf8
        )
        let service = LoginService(apiClient: apiClient)

        var receivedResult: Result<AuthorsResolveDTO, APIError>?
        let cancellable = service.login(nickname: "tigran") { result in
            receivedResult = result
        }

        XCTAssertEqual(apiClient.performCallCount, 1)
        XCTAssertEqual(apiClient.lastRequest?.path, "/api/v1/authors/resolve")
        XCTAssertTrue((cancellable as? TestCancellable) === apiClient.cancellable)

        guard case .success(let dto) = receivedResult else {
            XCTFail("Expected success")
            return
        }
        XCTAssertEqual(dto.id, 42)
        XCTAssertEqual(dto.nickname, "tigran")
    }

    func testServiceForwardsFailure() {
        let apiClient = APIClientSpy()
        apiClient.error = .timeout
        let service = LoginService(apiClient: apiClient)

        var receivedResult: Result<AuthorsResolveDTO, APIError>?
        _ = service.login(nickname: "tigran") { result in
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
