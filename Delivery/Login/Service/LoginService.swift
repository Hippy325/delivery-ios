//
//  LoginService.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

final class LoginService: ILoginService {

    // MARK: - Private properties

    private let apiClient: IAPIClient

    // MARK: - Init

    init(apiClient: IAPIClient) {
        self.apiClient = apiClient
    }

    // MARK: - Public methods

    func login(
        nickname: String,
        completion: @escaping (Result<AuthorsResolveDTO, APIError>) -> Void
    ) -> Cancellable {
        apiClient.perform(
            LoginRequest(nickname: nickname),
            type: AuthorsResolveDTO.self
        ) { result in
            completion(result)
        }
    }
}
