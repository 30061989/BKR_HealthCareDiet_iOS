//
//  APIError.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation

struct ServerErrorResponse: Codable, Error {
    let timestamp: String
    let status: Int
    let error: String
    let path: String
}

enum APIError: Error, LocalizedError {
    case invalidURL
    case decodingError
    case encodingError
    case serverError(ServerErrorResponse)
    case noInternet
    case timeout
    case unauthorized
    case forbidden
    case notFound
    case unknown(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL."
        case .decodingError:
            return "Failed to decode response."
        case .encodingError:
            return "Failed to encode request."
        case .serverError(let response):
            return "\(Localizable.serverError): \(response.error))"
        case .noInternet:
            return "No internet connection."
        case .timeout:
            return "Request timeout."
        case .unauthorized:
            return "Unauthorized access."
        case .forbidden:
            return "Access forbidden."
        case .notFound:
            return "Resource not found."
        case .unknown(let error):
            return error.localizedDescription
        }
    }
    
    var isRetryable: Bool {
        switch self {
        case .noInternet, .timeout, .serverError:
            return true
        case .unauthorized, .forbidden, .notFound, .invalidURL, .decodingError, .encodingError:
            return false
        case .unknown:
            return false
        }
    }
}
