import Foundation

// MARK: - Protocols
protocol SignupServiceProtocol {
    func signup(name: String, email: String, password: String) async throws -> SignupResponse
}

// MARK: - Implementation
final class SignupService: SignupServiceProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }
    
    func signup(name: String, email: String, password: String) async throws -> SignupResponse {
        let request = SignupRequest(email: email, password: password, name: name)
        
        do {
            let builder = try URLRequestBuilder.post(AuthEndpoints.register, requiresAuth: false)
                .withBody(request)
                .withHeaders(["Content-Type": "application/json"])
            
            let response: SignupResponse = try await networkService.request(builder)
            return response
        } catch {
            return SignupResponse(
                success: false,
                message: "Invalid input data. Please check your information and try again.",
                user: nil
            )
        }
    }
}
