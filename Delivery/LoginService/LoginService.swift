//
//  LoginService.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

final class LoginService: ILoginService {
    
    private let apiClient: IAPIClient
    
    init(apiClient: IAPIClient) {
        self.apiClient = apiClient
    }
    
    func login(
        nickname: String,
        completion: @escaping (Result<AuthorsResolveDTO, APIError>) -> Void
    ) {
        apiClient.perform(
            LoginRequest(nickname: nickname),
            type: AuthorsResolveDTO.self
        ) { result in
            completion(result)
        }
    }
}
