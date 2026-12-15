//
//  LoginPresenter.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

import Foundation

final class LoginPresenter: ILoginPresenter {

    // MARK: - Public properties

    weak var view: ILoginView?

    // MARK: - Private properties

    private let loginService: ILoginService
    private let authorKeychain: IAuthorKeychain
    private let appStored: IAppStored
    private let router: ILoginRouter
    private var nickname: String = ""
    private var isLoading = false
    private var cancelable: (any Cancellable)?

    // MARK: - Init

    init(
        loginService: ILoginService,
        authorKeychain: IAuthorKeychain,
        router: ILoginRouter,
        appStored: IAppStored
    ) {
        self.loginService = loginService
        self.authorKeychain = authorKeychain
        self.router = router
        self.appStored = appStored
    }
    
    deinit {
        cancelable?.cancel()
    }

    // MARK: - Public methods

    func login() {
        guard !isLoading else { return }

        if let validate = validate() {
            view?.textFieldError(validate)
            return
        } else {
            view?.textFieldError(nil)
        }

        isLoading = true
        view?.showLoading()

        cancelable = loginService.login(
            nickname: nickname
        ) { [weak self] result in
            guard let self else { return }
            cancelable = nil
            isLoading = false
            view?.hideLoading()
            switch result {
            case .failure(let error):
                view?.showApiError(error: error)
            case .success(let dto):
                do {
                    try authorKeychain.save(dto.id)
                    appStored.saveNickName(dto.nickname)
                    router.moveToMain()
                } catch (let error) {
                    view?.showError(error: error)
                }
            }
        }
    }

    func updateNickname(_ value: String) {
        nickname = value
    }

    // MARK: - Private methods

    private func validate() -> String? {
        let trimmedNickname = nickname.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedNickname.isEmpty else {
            return "Введите ник"
        }

        guard trimmedNickname.count <= 30 else {
            return "Ник должен быть не длиннее 30 символов"
        }

        guard trimmedNickname.allSatisfy({ $0.isLetter || $0.isNumber }) else {
            return "Ник может содержать только буквы и цифры"
        }

        let lettersCount = trimmedNickname.filter { $0.isLetter }.count

        guard lettersCount >= 4 else {
            return "Ник должен содержать минимум 4 буквы"
        }

        nickname = trimmedNickname
        return nil
    }
}
