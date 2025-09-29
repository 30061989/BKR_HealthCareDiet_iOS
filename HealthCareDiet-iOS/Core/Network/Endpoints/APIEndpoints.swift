//
//  APIEndpoints.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation

// MARK: - Base Configuration
struct APIConfig {
    // MARK: - Environment Variables
    static var baseURL: String {
        return Bundle.main.object(forInfoDictionaryKey: "BASE_URL") as? String ?? ""
    }
    
    static var apiVersion: String {
        return Bundle.main.object(forInfoDictionaryKey: "API_VERSION") as? String ?? "v1"
    }
    
    static var port: String {
        return Bundle.main.object(forInfoDictionaryKey: "PORT") as? String ?? "0"
    }
    
    static var environment: String {
        return Bundle.main.object(forInfoDictionaryKey: "ENVIROMENT") as? String ?? "Dev"
    }
    
    // MARK: - Environment Check
    static var isDebug: Bool {
        return environment == "Dev"
    }
    
    static var isRelease: Bool {
        return environment == "Product"
    }
    
    static var fullBaseURL: String {
        return "\(baseURL)"
    }
}

// MARK: - Auth Endpoints
enum AuthEndpoints {
    static let login = ":\(APIConfig.port)/user/auth/login"
    static let refreshToken = "/auth/refreshtoken"
    static let refreshTokenCheck = ":\(8000)/user-service/user/auth/refreshTokenCheck"
    static let register = "/auth/signup"
}

// MARK: - User Endpoints
enum UserEndpoints {
    static let getUser = "/user"
    static func userProfile(userId: Int) -> String {
        return "/users/\(userId)"
    }
    
    static func updateUserProfile(userId: Int) -> String {
        return "/users/\(userId)"
    }
}
