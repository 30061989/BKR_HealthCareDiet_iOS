//
//  WebMessageResponse.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 11/9/25.
//
import Foundation

enum WebMessageStatus {
    case success
    case badRequest
    case serverError
    case notAuthenticated
    
    var value: Int {
        switch self {
        case .success:
            return 200
        case .badRequest:
            return 400
        case .notAuthenticated:
            return 401
        case .serverError:
            return 500
        }
    }
    
    var message: String {
        switch self {
        case .success:
           return Localizable.success
        case .badRequest:
            return "Bad request"
        case .serverError:
          return Localizable.internalServerError
        case .notAuthenticated:
            return "Not authenticated"
        }
    }
}

struct EmptyData: Codable {}

struct WebMessageData<T: Codable>: Codable {
    let data: [T]
    let message: String
    let status: Int
}

extension WebMessageData {
    static func success(data: [T]) -> WebMessageData {
        let status = WebMessageStatus.success
        return WebMessageData(data: data, message: status.message, status: status.value)
    }
    
    static func successNoData() -> WebMessageData<EmptyData> {
        let status = WebMessageStatus.success
        return WebMessageData<EmptyData>(data: [], message: status.message, status: status.value)
    }
    
    static func badRequest() -> WebMessageData<EmptyData> {
        let status = WebMessageStatus.badRequest
        return WebMessageData<EmptyData>(data: [], message: status.message, status: status.value)
    }
    
    static func notAuthenticated() -> WebMessageData<EmptyData> {
        let status = WebMessageStatus.notAuthenticated
        return WebMessageData<EmptyData>(data: [], message: status.message, status: status.value)
    }
    
    static func serverError() -> WebMessageData<EmptyData> {
        let status = WebMessageStatus.serverError
        return WebMessageData<EmptyData>(data: [], message: status.message, status: status.value)
    }
}
