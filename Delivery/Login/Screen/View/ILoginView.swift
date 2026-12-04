//
//  ILoginView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 02.12.2026.
//

protocol ILoginView: AnyObject {

    // MARK: - Public methods

    func showApiError(error: APIError)
    func showError(error: Error)
    func textFieldError(_ error: String?)
    func showLoading()
    func hideLoading()
}
