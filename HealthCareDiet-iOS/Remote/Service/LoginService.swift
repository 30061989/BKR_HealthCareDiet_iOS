import Foundation
import Resolver

// MARK: - Protocols
protocol LoginServiceProtocol {
    func login(userName: String, password: String) async throws -> LoginResponse
    func refreshTokenCheck(refreshToken: String, accessToken: String?) async throws -> RefreshTokenCheckResponse
}

// MARK: - Implementation
final class LoginServiceImpl: LoginServiceProtocol {
    
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol = Resolver.resolve()) {
        self.networkService = networkService
    }
    
    func login(userName: String, password: String) async throws -> LoginResponse {
        let request = LoginRequest(username: userName, password: password)
        let builder = try URLRequestBuilder.post(AuthEndpoints.login, requiresAuth: false)
            .withBody(request)
        
        return try await networkService.request(builder)
    }
    
    func refreshTokenCheck(refreshToken: String, accessToken: String?) async throws -> RefreshTokenCheckResponse {
        let request = RefreshTokenCheckRequest(accessToken, refreshToken)
        let builder = try URLRequestBuilder.post(AuthEndpoints.refreshTokenCheck, requiresAuth: false)
            .withBody(request)
        
        return try await networkService.request(builder)
    }
}
