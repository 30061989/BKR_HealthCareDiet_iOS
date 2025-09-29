//
//  TokenHelper.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 14/8/25.
//

import Foundation
import UIKit

// MARK: - Base64 Helper Functions
extension String {
    // Base64 encoding (equivalent to btoa)
    func btoa() throws -> String {
        guard let data = self.data(using: .utf8) else {
            throw TokenError.encodingFailed
        }
        return data.base64EncodedString()
    }
    
    // Base64 decoding (equivalent to atob)
    func atob() throws -> String {
        guard let data = Data(base64Encoded: self) else {
            throw TokenError.decodingFailed
        }
        guard let decodedString = String(data: data, encoding: .utf8) else {
            throw TokenError.invalidUTF8
        }
        return decodedString
    }
}

// MARK: - Token Error Types
enum TokenError: Error {
    case encodingFailed
    case decodingFailed
    case invalidUTF8
    case jsonSerializationFailed
    case jsonDeserializationFailed
    
    var localizedDescription: String {
        switch self {
        case .encodingFailed:
            return "Failed to encode string to UTF8"
        case .decodingFailed:
            return "Failed to decode base64 string"
        case .invalidUTF8:
            return "Invalid UTF8 characters"
        case .jsonSerializationFailed:
            return "Failed to serialize JSON"
        case .jsonDeserializationFailed:
            return "Failed to deserialize JSON"
        }
    }
}

// MARK: - Token Payload Structure
struct TokenPayload: Codable {
    let os: String
    let createdAt: String
    let expiresAt: String
}

// MARK: - Token Helper Class
class TokenHelper {
    
    static func getOSInfo() -> String {
        let systemVersion = UIDevice.current.systemVersion
        return "iOS \(systemVersion)"
    }
    
    // Create token (equivalent to createToken)
    static func createToken() throws -> String {
        let os = getOSInfo()
        let createdAt = Date()
        let expiresAt = Date(timeInterval: 7 * 24 * 60 * 60, since: createdAt) // 7 days
        
        let payload = TokenPayload(
            os: os,
            createdAt: ISO8601DateFormatter().string(from: createdAt),
            expiresAt: ISO8601DateFormatter().string(from: expiresAt)
        )
        
        let encoder = JSONEncoder()
        guard let jsonData = try? encoder.encode(payload) else {
            throw TokenError.jsonSerializationFailed
        }
        
        guard let jsonString = String(data: jsonData, encoding: .utf8) else {
            throw TokenError.encodingFailed
        }
        
        return try jsonString.btoa()
    }
    
    // Decode token (equivalent to decodeToken)
    static func decodeToken(_ token: String) throws -> TokenPayload {
        let jsonString = try token.atob()
        
        guard let jsonData = jsonString.data(using: .utf8) else {
            throw TokenError.encodingFailed
        }
        
        let decoder = JSONDecoder()
        guard let payload = try? decoder.decode(TokenPayload.self, from: jsonData) else {
            throw TokenError.jsonDeserializationFailed
        }
        
        return payload
    }
}
