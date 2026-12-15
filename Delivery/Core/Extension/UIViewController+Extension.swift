//
//  UIViewController+Extension.swift
//  Delivery
//
//  Created by Tigran Garibyan on 28.11.2026.
//

import UIKit

// MARK: - Extension UIViewController

extension UIViewController {

    // MARK: - Public methods

    func hideKeyboardWhenTappedAround() {
        let tap = UITapGestureRecognizer(
            target: self,
            action: #selector(UIViewController.dismissKeyboard)
        )
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    func showApiError(error: APIError) {
        let title: String

        switch error {
        case .cancelled:
            return

        case .timeout,
                .noInternetConnection,
                .connectionLost,
                .cannotConnect,
                .secureConnection,
                .transport:
            title = "Проблема с подключением"

        case .invalidApiKey, .missingAuthor:
            title = "Ошибка доступа"

        case .httpStatus(let code, _):
            switch code {
            case 401, 403:
                title = "Нет доступа"
            case 404:
                title = "Не найдено"
            case 409:
                title = "Конфликт данных"
            case 422:
                title = "Проверьте данные"
            case 500...599:
                title = "Ошибка сервера"
            default:
                title = "Ошибка запроса"
            }

        case .invalidURL,
                .invalidResponse,
                .noData,
                .decoding,
                .request:
            title = "Ошибка"
        }

        presentErrorAlert(
            title: title,
            message: error.localizedDescription
        )
    }

    func showError(error: Error) {
        if let apiError = error as? APIError {
            showApiError(error: apiError)
            return
        }

        let message = (error as? LocalizedError)?.errorDescription
            ?? error.localizedDescription

        presentErrorAlert(
            title: "Ошибка",
            message: message
        )
    }

    func showLoadingIndicator() {
        let overlay = loadingOverlayView ?? makeLoadingOverlayView()
        overlay.startAnimating()
    }

    func hideLoadingIndicator() {
        loadingOverlayView?.stopAnimating()
    }

    // MARK: - Private properties

    private var loadingOverlayView: LoadingOverlayView? {
        view.subviews.compactMap { $0 as? LoadingOverlayView }.first
    }

    private var topViewController: UIViewController {
        if let presented = presentedViewController {
            return presented.topViewController
        }

        if let navigation = self as? UINavigationController,
           let visible = navigation.visibleViewController {
            return visible.topViewController
        }

        if let tab = self as? UITabBarController,
           let selected = tab.selectedViewController {
            return selected.topViewController
        }

        return self
    }

    // MARK: - Private methods

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    private func makeLoadingOverlayView() -> LoadingOverlayView {
        let overlay = LoadingOverlayView()
        overlay.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(overlay)

        NSLayoutConstraint.activate([
            overlay.topAnchor.constraint(equalTo: view.topAnchor),
            overlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlay.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        return overlay
    }

    private func presentErrorAlert(title: String, message: String?) {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Понятно", style: .default))

        topViewController.present(alert, animated: true)
    }
}
