//
//  Cancellable.swift
//  Delivery
//
//  Created by Tigran Garibyan on 06.12.2026.
//

import Foundation

protocol Cancellable {
    func cancel()
}

class EmptyCancellable: Cancellable {
    func cancel() {}
}

extension URLSessionDataTask: Cancellable {}
