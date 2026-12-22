import XCTest
@testable import Delivery

final class LoginPresenterTests: XCTestCase {

    // MARK: - Validation

    func testEmptyNicknameShowsErrorAndDoesNotCallService() {
        let sut = makeSUT()

        sut.presenter.updateNickname("   ")
        sut.presenter.login()

        XCTAssertEqual(sut.view.textFieldErrors.last ?? nil, "Введите ник")
        XCTAssertTrue(sut.service.receivedNicknames.isEmpty)
        XCTAssertEqual(sut.view.showLoadingCount, 0)
        XCTAssertEqual(sut.router.moveToMainCount, 0)
    }

    func testNicknameWithInvalidCharactersShowsError() {
        let sut = makeSUT()

        sut.presenter.updateNickname("bad_nick")
        sut.presenter.login()

        XCTAssertEqual(
            sut.view.textFieldErrors.last ?? nil,
            "Ник может содержать только буквы и цифры"
        )
        XCTAssertTrue(sut.service.receivedNicknames.isEmpty)
    }

    func testNicknameWithFewerThanFourLettersShowsError() {
        let sut = makeSUT()

        sut.presenter.updateNickname("tig2")
        sut.presenter.login()

        XCTAssertEqual(
            sut.view.textFieldErrors.last ?? nil,
            "Ник должен содержать минимум 4 буквы"
        )
        XCTAssertTrue(sut.service.receivedNicknames.isEmpty)
    }

    func testTooLongNicknameShowsError() {
        let sut = makeSUT()

        sut.presenter.updateNickname(String(repeating: "a", count: 31))
        sut.presenter.login()

        XCTAssertEqual(
            sut.view.textFieldErrors.last ?? nil,
            "Ник должен быть не длиннее 30 символов"
        )
        XCTAssertTrue(sut.service.receivedNicknames.isEmpty)
    }

    func testValidNicknameIsTrimmedAndCallsService() {
        let sut = makeSUT()

        sut.presenter.updateNickname("  tigran  ")
        sut.presenter.login()

        XCTAssertEqual(sut.service.receivedNicknames, ["tigran"])
        XCTAssertEqual(sut.view.textFieldErrors.count, 1)
        XCTAssertNil(sut.view.textFieldErrors[0])
        XCTAssertEqual(sut.view.showLoadingCount, 1)
        XCTAssertEqual(sut.view.hideLoadingCount, 0)
        XCTAssertEqual(sut.router.moveToMainCount, 0)
    }

    // MARK: - Success and errors

    func testLoginSuccessSavesDataAndRoutesToMain() {
        let sut = makeSUT()
        sut.presenter.updateNickname("tigran")
        sut.presenter.login()

        let dto = AuthorsResolveDTO(
            id: 42,
            nickname: "tigran",
            createdAt: "2026-12-01T10:00:00",
            lastSeenAt: "2026-12-01T10:00:00"
        )
        sut.service.complete(with: .success(dto))

        XCTAssertEqual(sut.view.hideLoadingCount, 1)
        XCTAssertEqual(sut.keychain.savedIDs, [42])
        XCTAssertEqual(sut.appStored.savedNicknames, ["tigran"])
        XCTAssertEqual(sut.router.moveToMainCount, 1)
        XCTAssertTrue(sut.view.apiErrors.isEmpty)
        XCTAssertTrue(sut.view.errors.isEmpty)
    }

    func testLoginFailureShowsApiErrorAndDoesNotNavigate() {
        let sut = makeSUT()
        sut.presenter.updateNickname("tigran")
        sut.presenter.login()

        sut.service.complete(with: .failure(.timeout))

        XCTAssertEqual(sut.view.hideLoadingCount, 1)
        guard let error = sut.view.apiErrors.first else {
            XCTFail("Expected API error")
            return
        }
        if case .timeout = error {
        } else {
            XCTFail("Expected timeout, got \(error)")
        }
        XCTAssertTrue(sut.keychain.savedIDs.isEmpty)
        XCTAssertTrue(sut.appStored.savedNicknames.isEmpty)
        XCTAssertEqual(sut.router.moveToMainCount, 0)
    }

    func testKeychainSaveFailureShowsErrorAndDoesNotNavigate() {
        let sut = makeSUT()
        sut.keychain.saveError = TestError.sample
        sut.presenter.updateNickname("tigran")
        sut.presenter.login()

        let dto = AuthorsResolveDTO(
            id: 42,
            nickname: "tigran",
            createdAt: "2026-12-01T10:00:00",
            lastSeenAt: "2026-12-01T10:00:00"
        )
        sut.service.complete(with: .success(dto))

        XCTAssertEqual(sut.view.hideLoadingCount, 1)
        XCTAssertEqual(sut.view.errors.first as? TestError, .sample)
        XCTAssertTrue(sut.appStored.savedNicknames.isEmpty)
        XCTAssertEqual(sut.router.moveToMainCount, 0)
    }

    // MARK: - Loading and cancellation

    func testSecondLoginIgnoredWhileFirstRequestIsLoading() {
        let sut = makeSUT()
        sut.presenter.updateNickname("tigran")

        sut.presenter.login()
        sut.presenter.login()

        XCTAssertEqual(sut.service.receivedNicknames.count, 1)
        XCTAssertEqual(sut.view.showLoadingCount, 1)
    }

    func testDeinitCancelsActiveLoginRequest() {
        let service = LoginServiceSpy()
        let view = LoginViewSpy()
        let router = LoginRouterSpy()
        let keychain = AuthorKeychainSpy()
        let appStored = AppStoredSpy()

        var presenter: LoginPresenter? = LoginPresenter(
            loginService: service,
            authorKeychain: keychain,
            router: router,
            appStored: appStored
        )
        presenter?.view = view
        presenter?.updateNickname("tigran")
        presenter?.login()

        let cancellable = service.cancellables[0]
        XCTAssertFalse(cancellable.isCancelled)

        presenter = nil

        XCTAssertTrue(cancellable.isCancelled)
    }

    // MARK: - Helpers

    private func makeSUT() -> (
        presenter: LoginPresenter,
        service: LoginServiceSpy,
        view: LoginViewSpy,
        router: LoginRouterSpy,
        keychain: AuthorKeychainSpy,
        appStored: AppStoredSpy
    ) {
        let service = LoginServiceSpy()
        let view = LoginViewSpy()
        let router = LoginRouterSpy()
        let keychain = AuthorKeychainSpy()
        let appStored = AppStoredSpy()
        let presenter = LoginPresenter(
            loginService: service,
            authorKeychain: keychain,
            router: router,
            appStored: appStored
        )
        presenter.view = view
        return (presenter, service, view, router, keychain, appStored)
    }
}
