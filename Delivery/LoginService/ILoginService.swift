//
//  ILoginService.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

protocol ILoginService {
    func login(
        nickname: String,
        completion: @escaping (Result<AuthorsResolveDTO, APIError>) -> Void
    )
}
