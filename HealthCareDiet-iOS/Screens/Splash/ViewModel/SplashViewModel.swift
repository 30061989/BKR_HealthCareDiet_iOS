//
//  SplashViewModel.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 20/8/25.
//

import SwiftUI
import Resolver

public final class SplashViewModel: BaseViewModel {
    
    @Injected var loginService: LoginServiceProtocol
    @Injected var tokenManager: TokenManagerProtocol
    
    func checkLogin() -> Bool {
        let accessToken = tokenManager.getAccessToken()
        let refreshToken = tokenManager.getRefeshToken()
        guard let accessToken = accessToken, let refreshToken = refreshToken else {
            return false
        }
        return !accessToken.isEmpty && !refreshToken.isEmpty
    }
    
    func doRefreshToken(completion: @escaping (Bool) -> Void) {
        Task {
            do {
                let accessToken = tokenManager.getAccessToken()
                let refreshToken = tokenManager.getRefeshToken()
                
                guard let accessToken = accessToken, let refreshToken = refreshToken else {
                    completion(false)
                    return
                }
                
                let result = try await loginService.refreshTokenCheck(refreshToken: refreshToken, accessToken: accessToken)
                
                completion(result.data?.isRefreshToken ?? false)
            } catch {
                completion(false)
            }
        }
    }
}
