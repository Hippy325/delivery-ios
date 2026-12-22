import Foundation
@testable import Delivery

final class TestCancellable: Cancellable {
    private(set) var isCancelled = false

    func cancel() {
        isCancelled = true
    }
}

enum TestError: Error, Equatable {
    case sample
}

final class APIClientSpy: IAPIClient {
    var performCallCount = 0
    var lastRequest: APIRequest?
    var responseData: Data?
    var error: APIError?
    let cancellable = TestCancellable()

    func perform<T: Decodable>(
        _ request: APIRequest,
        type: T.Type,
        completion: @escaping (Result<T, APIError>) -> Void
    ) -> Cancellable {
        performCallCount += 1
        lastRequest = request

        if let error {
            completion(.failure(error))
        } else if let responseData {
            do {
                let value = try JSONDecoder().decode(T.self, from: responseData)
                completion(.success(value))
            } catch {
                completion(.failure(.decoding(error)))
            }
        }

        return cancellable
    }
}

// MARK: - Login

final class LoginServiceSpy: ILoginService {
    var receivedNicknames: [String] = []
    var cancellables: [TestCancellable] = []
    private var completion: ((Result<AuthorsResolveDTO, APIError>) -> Void)?

    func login(
        nickname: String,
        completion: @escaping (Result<AuthorsResolveDTO, APIError>) -> Void
    ) -> Cancellable {
        receivedNicknames.append(nickname)
        self.completion = completion
        let cancellable = TestCancellable()
        cancellables.append(cancellable)
        return cancellable
    }

    func complete(with result: Result<AuthorsResolveDTO, APIError>) {
        completion?(result)
    }
}

final class LoginViewSpy: ILoginView {
    var textFieldErrors: [String?] = []
    var showLoadingCount = 0
    var hideLoadingCount = 0
    var apiErrors: [APIError] = []
    var errors: [Error] = []

    func showApiError(error: APIError) {
        apiErrors.append(error)
    }

    func showError(error: Error) {
        errors.append(error)
    }

    func textFieldError(_ error: String?) {
        textFieldErrors.append(error)
    }

    func showLoading() {
        showLoadingCount += 1
    }

    func hideLoading() {
        hideLoadingCount += 1
    }
}

final class LoginRouterSpy: ILoginRouter {
    var moveToMainCount = 0

    func moveToMain() {
        moveToMainCount += 1
    }
}

final class AuthorKeychainSpy: IAuthorKeychain {
    var savedIDs: [Int] = []
    var saveError: Error?
    var readValue: Int?
    var deleteCallCount = 0

    func save(_ authorID: Int) throws {
        if let saveError {
            throw saveError
        }
        savedIDs.append(authorID)
        readValue = authorID
    }

    func read() throws -> Int? {
        readValue
    }

    func delete() throws {
        deleteCallCount += 1
        readValue = nil
    }
}

final class AppStoredSpy: IAppStored {
    var nickname: String?
    var savedNicknames: [String] = []
    var hasLaunched = false

    func hasLaunchedBefore() -> Bool {
        hasLaunched
    }

    func setHasLaunchedBefore() {
        hasLaunched = true
    }

    func getNickname() -> String? {
        nickname
    }

    func saveNickName(_ nickname: String) {
        self.nickname = nickname
        savedNicknames.append(nickname)
    }
}

// MARK: - Main

final class MainServiceSpy: IMainService {
    var callCount = 0
    var cancellables: [TestCancellable] = []
    private var completion: ((Result<MainOrdersResponseDTO, APIError>) -> Void)?

    func getTodayOrders(
        completion: @escaping (Result<MainOrdersResponseDTO, APIError>) -> Void
    ) -> Cancellable {
        callCount += 1
        self.completion = completion
        let cancellable = TestCancellable()
        cancellables.append(cancellable)
        return cancellable
    }

    func complete(with result: Result<MainOrdersResponseDTO, APIError>) {
        completion?(result)
    }
}

final class MainViewSpy: IMainView {
    var greetings: [String] = []
    var summaries: [MainSummary] = []
    var regularClientsCounts: [Int] = []
    var orderUpdates: [[MainOrder]] = []
    var showLoadingCount = 0
    var hideLoadingCount = 0
    var errors: [Error] = []

    func showGreeting(_ name: String) {
        greetings.append(name)
    }

    func showSummary(_ summary: MainSummary) {
        summaries.append(summary)
    }

    func showRegularClients(count: Int) {
        regularClientsCounts.append(count)
    }

    func showOrders(_ orders: [MainOrder]) {
        orderUpdates.append(orders)
    }

    func showLoading() {
        showLoadingCount += 1
    }

    func hideLoading() {
        hideLoadingCount += 1
    }

    func showError(error: Error) {
        errors.append(error)
    }
}

final class MainRouterSpy: IMainRouter {
    var showNewOrderCount = 0
    var showRegularClientsCount = 0
    var showAllOrdersCount = 0
    var selectedOrders: [MainOrder] = []

    func showNewOrder() {
        showNewOrderCount += 1
    }

    func showRegularClients() {
        showRegularClientsCount += 1
    }

    func showAllOrders() {
        showAllOrdersCount += 1
    }

    func showOrderDetails(_ order: MainOrder) {
        selectedOrders.append(order)
    }
}

// MARK: - Customers

final class CustomersServiceSpy: ICustomersService {
    var receivedQueries: [String?] = []
    var cancellables: [TestCancellable] = []
    private var completion: ((Result<CustomersResponseDTO, APIError>) -> Void)?

    func getCustomers(
        query: String?,
        completion: @escaping (Result<CustomersResponseDTO, APIError>) -> Void
    ) -> Cancellable {
        receivedQueries.append(query)
        self.completion = completion
        let cancellable = TestCancellable()
        cancellables.append(cancellable)
        return cancellable
    }

    func complete(with result: Result<CustomersResponseDTO, APIError>) {
        completion?(result)
    }
}

final class CustomersViewSpy: ICustomersView {
    struct HeaderUpdate: Equatable {
        let totalCount: Int
        let addressesCount: Int
        let shownCount: Int
    }

    var tableUpdates: [[CustomerItem]] = []
    var headerUpdates: [HeaderUpdate] = []
    var sortTypeUpdates: [CustomersSortType] = []
    var filterUpdates: [CustomersFilter] = []
    var showLoadingCount = 0
    var hideLoadingCount = 0
    var errors: [Error] = []

    func updateTable(_ customers: [CustomerItem]) {
        tableUpdates.append(customers)
    }

    func updateHeader(
        totalCount: Int,
        addressesCount: Int,
        shownCount: Int
    ) {
        headerUpdates.append(
            HeaderUpdate(
                totalCount: totalCount,
                addressesCount: addressesCount,
                shownCount: shownCount
            )
        )
    }

    func updateSortType(_ sortType: CustomersSortType) {
        sortTypeUpdates.append(sortType)
    }

    func updateFilter(_ filter: CustomersFilter) {
        filterUpdates.append(filter)
    }

    func showLoading() {
        showLoadingCount += 1
    }

    func hideLoading() {
        hideLoadingCount += 1
    }

    func showError(error: Error) {
        errors.append(error)
    }
}

final class CustomersRouterSpy: ICustomersRouter {
    var selectedCustomers: [CustomerItem] = []

    func showCustomerDetails(_ customer: CustomerItem) {
        selectedCustomers.append(customer)
    }
}
