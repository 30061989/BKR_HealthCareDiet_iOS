import Foundation

protocol NetworkServiceProtocol {
    func request<T: Decodable>(_ builder: URLRequestBuilder) async throws -> T
    func requestVoid(_ builder: URLRequestBuilder) async throws
}

class NetworkService: NetworkServiceProtocol {
    
    private let urlSession: URLSession
    private let jsonDecoder: JSONDecoder
    private let logger: APILogger

    init(session: URLSession = .shared, jsonDecoder: JSONDecoder = JSONDecoder()) {
        self.urlSession = session
        self.jsonDecoder = jsonDecoder
        self.logger = APILogger()
    }

    // MARK: - Request with Decodable Response
    func request<T: Decodable>(_ builder: URLRequestBuilder) async throws -> T {
        let request = try builder.build()
        logger.info("Starting API request", request: request)
        
        do {
            let (data, response) = try await urlSession.data(for: request)
            try processResponse(response, data: data, request: request)
            
            return try jsonDecoder.decode(T.self, from: data)
        } catch {
            let classifiedError = classifyError(error)
            logger.error("API error occurred", request: request, error: classifiedError)
            throw classifiedError
        }
    }

    // MARK: - Request with Void Response
    func requestVoid(_ builder: URLRequestBuilder) async throws {
        let request = try builder.build()
        logger.info("Starting void API request", request: request)
        
        do {
            let (data, response) = try await urlSession.data(for: request)
            try processResponse(response, data: data, request: request)
        } catch {
            let classifiedError = classifyError(error)
            logger.error("API error occurred", request: request, error: classifiedError)
            throw classifiedError
        }
    }
    
    // MARK: - Private Helper Methods
    
    private func processResponse(_ response: URLResponse, data: Data, request: URLRequest) throws {
        guard let httpResponse = response as? HTTPURLResponse else {
            logger.error("Invalid response received", request: request, data: data)
            throw APIError.unknown(NSError(domain: "Invalid response", code: -1))
        }

        logger.debug("Received response", request: request, response: httpResponse, data: data)
        
        try handleAuthError(httpResponse.statusCode)

        guard (200...299).contains(httpResponse.statusCode) else {
            if let serverError = try? jsonDecoder.decode(ServerErrorResponse.self, from: data) {
                throw APIError.serverError(serverError)
            } else {
                let genericError = ServerErrorResponse(
                    timestamp: "", status: httpResponse.statusCode,
                    error: HTTPURLResponse.localizedString(forStatusCode: httpResponse.statusCode),
                    path: request.url?.path() ?? ""
                )
                throw APIError.serverError(genericError)
            }
        }
    }
    
    private func handleAuthError(_ statusCode: Int) throws {
        switch statusCode {
        case 401:
            // AuthErrorHandler.shared.handleUnauthorized()
            throw APIError.unauthorized
        case 403:
            // AuthErrorHandler.shared.handleForbidden()
            throw APIError.forbidden
        default:
            break
        }
    }
    
    private func classifyError(_ error: Error) -> APIError {
        if let apiError = error as? APIError {
            return apiError
        }
        
        switch (error as NSError).code {
        case NSURLErrorNotConnectedToInternet:
            return .noInternet
        case NSURLErrorTimedOut:
            return .timeout
        default:
            return .unknown(error)
        }
    }
}
