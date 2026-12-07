//
//  APIClient.swift
//  Delivery
//
//  Created by Tigran Garibyan on 29.11.2026.
//

import Foundation

final class APIClient: IAPIClient {

    // MARK: - Private properties

    private let apiKey = AppSecrets.apiKey
    private let session: URLSession
    private let decoder: JSONDecoder
    private let keychain: IAuthorKeychain

    // MARK: - Init

    init(
        session: URLSession,
        decoder: JSONDecoder,
        keychain: IAuthorKeychain
    ) {
        self.session = session
        self.decoder = decoder
        self.keychain = keychain
    }

    // MARK: - Public methods

    func perform<T: Decodable>(
        _ request: APIRequest,
        type: T.Type,
        completion: @escaping (Result<T, APIError>) -> Void
    ) -> Cancellable {
        let urlRequest: URLRequest

        do {
            urlRequest = try makeRequest(request)
        } catch let error as APIError {
            finish(.failure(error), completion: completion)
            return EmptyCancellable()
        } catch {
            finish(.failure(.request(error)), completion: completion)
            return EmptyCancellable()
        }

        let task = session.dataTask(with: urlRequest) { [weak self] data, response, error in
            guard let self else { return }

            APILogger.log(request: urlRequest, response: response, data: data)

            let result: Result<T, APIError> = self.handle(
                data: data,
                response: response,
                error: error
            )

            self.finish(result, completion: completion)
        }
        task.resume()
        return task
    }

    // MARK: - Private methods

    private func handle<T: Decodable>(
        data: Data?,
        response: URLResponse?,
        error: Error?
    ) -> Result<T, APIError> {
        if let error {
            return .failure(mapNetworkError(error))
        }

        guard let response = response as? HTTPURLResponse else {
            return .failure(.invalidResponse)
        }

        guard (200..<300).contains(response.statusCode) else {
            return .failure(.httpStatus(response.statusCode, data))
        }

        if data?.isEmpty != false, let empty = EmptyResponse() as? T {
            return .success(empty)
        }

        guard let data, !data.isEmpty else {
            return .failure(.noData)
        }

        do {
            return .success(try decoder.decode(T.self, from: data))
        } catch {
            return .failure(.decoding(error))
        }
    }

    private func mapNetworkError(_ error: Error) -> APIError {
        if let apiError = error as? APIError {
            return apiError
        }

        guard let urlError = error as? URLError else {
            return .transport(error)
        }

        switch urlError.code {
        case .timedOut:
            return .timeout
        case .notConnectedToInternet:
            return .noInternetConnection
        case .networkConnectionLost:
            return .connectionLost
        case .cannotFindHost, .cannotConnectToHost, .dnsLookupFailed:
            return .cannotConnect
        case .cancelled:
            return .cancelled
        case .secureConnectionFailed,
             .serverCertificateUntrusted,
             .serverCertificateHasBadDate,
             .serverCertificateNotYetValid,
             .clientCertificateRejected,
             .clientCertificateRequired,
             .appTransportSecurityRequiresSecureConnection:
            return .secureConnection
        default:
            return .transport(urlError)
        }
    }

    private func makeRequest(_ request: APIRequest) throws -> URLRequest {
        guard
            let baseURL = AppConfig.apiBaseURL,
            var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: false)
        else {
            throw APIError.invalidURL
        }

        components.path = request.path
        components.queryItems = request.query.map {
            URLQueryItem(name: $0.key, value: $0.value)
        }

        guard let url = components.url else {
            throw APIError.invalidURL
        }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method.rawValue
        urlRequest.timeoutInterval = 15
        urlRequest.allHTTPHeaderFields = try defaultHeaders()
        request.headers.forEach {
            urlRequest.setValue($1, forHTTPHeaderField: $0)
        }
        if request.requiresAuthor {
            guard let id = try keychain.read() else { throw APIError.missingAuthor }
            urlRequest.setValue(String(id), forHTTPHeaderField: "X-Author-Id")
        }
        urlRequest.httpBody = request.body

        return urlRequest
    }

    private func defaultHeaders() throws -> [String: String] {
        guard let apiKey = apiKey else {
            throw APIError.invalidApiKey
        }

        return [
            "X-API-Key": apiKey,
            "Content-Type": "application/json",
            "Accept": "application/json"
        ]
    }

    private func finish<T>(
        _ result: Result<T, APIError>,
        completion: @escaping (Result<T, APIError>) -> Void
    ) {
        DispatchQueue.main.async {
            completion(result)
        }
    }
}
