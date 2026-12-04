//
//  APIError.swift
//  Delivery
//
//  Created by Tigran Garibyan on 29.11.2026.
//

import Foundation

enum APIError: Error {
    case invalidURL
    case invalidApiKey
    case invalidResponse
    case noData

    case timeout
    case noInternetConnection
    case connectionLost
    case cannotConnect
    case secureConnection
    case cancelled
    case transport(Error)

    case httpStatus(Int, Data?)
    case decoding(Error)
    case request(Error)

    case missingAuthor
}

// MARK: - Extension LocalizedError

extension APIError: LocalizedError {

    // MARK: - Public properties

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Некорректный адрес сервера."
        case .invalidApiKey:
            return "Не задан API-ключ."
        case .invalidResponse:
            return "Сервер вернул некорректный ответ."
        case .noData:
            return "Сервер вернул пустой ответ."
        case .timeout:
            return "Сервер не ответил вовремя. Проверьте подключение и повторите попытку."
        case .noInternetConnection:
            return "Нет подключения к интернету или VPN."
        case .connectionLost:
            return "Соединение прервалось. Попробуйте ещё раз."
        case .cannotConnect:
            return "Не удалось подключиться к серверу. Проверьте адрес и VPN."
        case .secureConnection:
            return "Не удалось установить защищённое соединение с сервером."
        case .cancelled:
            return "Запрос был отменён."
        case .transport(let error):
            return "Ошибка сети: \(error.localizedDescription)"
        case .httpStatus(let code, let data):
            return serverMessage(from: data) ?? "Ошибка сервера (код \(code))."
        case .decoding:
            return "Не удалось обработать ответ сервера."
        case .request:
            return "Не удалось подготовить запрос."
        case .missingAuthor:
            return "Проблемы с определением автора"
        }
    }

    // MARK: - Private methods

    private func serverMessage(from data: Data?) -> String? {
        guard
            let data,
            let object = try? JSONSerialization.jsonObject(with: data),
            let dictionary = object as? [String: Any]
        else {
            return nil
        }

        if let detail = dictionary["detail"] as? String {
            return detail
        }

        if
            let details = dictionary["detail"] as? [[String: Any]],
            let first = details.first,
            let message = first["msg"] as? String
        {
            return message
        }

        return nil
    }
}
