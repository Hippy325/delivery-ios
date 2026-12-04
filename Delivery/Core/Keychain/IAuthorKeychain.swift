//
//  IAuthorKeychain.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

protocol IAuthorKeychain {

    // MARK: - Public methods

    func save(_ authorID: Int) throws
    func read() throws -> Int?
    func delete() throws
}
