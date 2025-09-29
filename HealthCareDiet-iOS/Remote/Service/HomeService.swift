//
//  HomeService.swift
//  HealthCareDiet
//
//  Created by brycen on 5/8/25.
//

// MARK: - Protocols
protocol HomeServiceProtocol {
    func getUser() async throws -> UserModel
}

// MARK: - Implementation
final class HomeServiceImpl: HomeServiceProtocol {
    
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }
    
    func getUser() async throws -> UserModel {
        do {
            let builder = URLRequestBuilder.get(UserEndpoints.getUser, requiresAuth: false)
            let response: UserModel = try await networkService.request(builder)
            return response
        } catch {
            print("API call failed, using mock data: \(error)")
            throw APIError.unknown(error)
        }
    }
}
