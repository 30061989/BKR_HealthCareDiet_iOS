//
//  AuthErrorHandler.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation
import Resolver

protocol AuthErrorHandlerProtocol {
    func handleAuthError(_ error: APIError)
    func handleTokenExpired()
    func handleUnauthorized()
    func handleForbidden()
}

class AuthErrorHandler: AuthErrorHandlerProtocol {
    @Injected var tokenManager: TokenManagerProtocol
    
    static let shared = AuthErrorHandler()
    
    private init() {}
    
    func handleAuthError(_ error: APIError) {
        switch error {
        case .unauthorized:
            handleUnauthorized()
        case .forbidden:
            handleForbidden()
        case .serverError(let response):
            if response.status == 401 {
                handleUnauthorized()
            } else if response.status == 403 {
                handleForbidden()
            }
        default:
            break
        }
    }
    
    func handleTokenExpired() {
        print("🔄 Token expired, logging out...")
        performLogout()
    }
    
    func handleUnauthorized() {
        print("🚫 Unauthorized access, logging out...")
        performLogout()
    }
    
    func handleForbidden() {
        print("🚫 Access forbidden, logging out...")
        performLogout()
    }
    
    private func performLogout() {
        // Clear token
        tokenManager.clearToken()
        
        // Navigate to login
        AppRouter.shared.setRoot(.login)
        
        // Show toast message (optional)
        DispatchQueue.main.async {
            // You can show a toast here if needed
            print("👋 Logged out due to authentication error")
        }
    }
}
