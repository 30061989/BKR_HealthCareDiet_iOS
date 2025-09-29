//
//  URLRequestBuilder.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation

struct URLRequestBuilder {
    var baseURL: String = APIConfig.fullBaseURL
    var path: String
    var method: String = "GET"
    var headers: [String: String] = ["Content-Type": "application/json"]
    var body: Data?
    var queryParams: [String: String]?
    var requiresAuth: Bool = true
    
    func build() throws -> URLRequest {
        guard var urlComponents = URLComponents(string: baseURL + path) else {
            throw APIError.invalidURL
        }
        
        if let queryParams = queryParams {
            urlComponents.queryItems = queryParams.map { URLQueryItem(name: $0.key, value: $0.value) }
        }
        
        guard let url = urlComponents.url else {
            throw APIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method
        
        // Merge headers with auth header if needed
        // var finalHeaders = headers
        // if requiresAuth {
        //    if let authHeader = TokenManager.shared.getAuthHeader() {
        //        finalHeaders.merge(authHeader) { _, new in new }
        //    }
        // }
        // }
        
        request.allHTTPHeaderFields = headers
        request.httpBody = body
        return request
    }
}

// MARK: - Convenience Methods
extension URLRequestBuilder {
    static func get(_ path: String, baseURL: String = APIConfig.fullBaseURL, requiresAuth: Bool = true) -> URLRequestBuilder {
        URLRequestBuilder(baseURL: baseURL, path: path, method: "GET", requiresAuth: requiresAuth)
    }
    
    static func post(_ path: String,
                     body: Data? = nil,
                     baseURL: String = APIConfig.fullBaseURL,
                     requiresAuth: Bool = true) -> URLRequestBuilder {
        URLRequestBuilder(baseURL: baseURL, path: path, method: "POST", body: body, requiresAuth: requiresAuth)
    }
    
    static func put(_ path: String, body: Data?,
                    baseURL: String = APIConfig.fullBaseURL,
                    requiresAuth: Bool = true) -> URLRequestBuilder {
        URLRequestBuilder(baseURL: baseURL, path: path, method: "PUT", body: body, requiresAuth: requiresAuth)
    }
    
    static func delete(_ path: String,
                       baseURL: String = APIConfig.fullBaseURL,
                       requiresAuth: Bool = true) -> URLRequestBuilder {
        URLRequestBuilder(baseURL: baseURL, path: path, method: "DELETE", requiresAuth: requiresAuth)
    }
    
    func withHeaders(_ headers: [String: String]) -> URLRequestBuilder {
        var builder = self
        builder.headers = headers
        return builder
    }
    
    func withQueryParams(_ params: [String: String]) -> URLRequestBuilder {
        var builder = self
        builder.queryParams = params
        return builder
    }
    
    func withBody<T: Encodable>(_ body: T) throws -> URLRequestBuilder {
        var builder = self
        builder.body = try JSONEncoder().encode(body)
        return builder
    }
    
    func withoutAuth() -> URLRequestBuilder {
        var builder = self
        builder.requiresAuth = false
        return builder
    }
}
