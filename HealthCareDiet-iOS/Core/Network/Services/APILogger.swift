//
//  APILogger.swift
//  HealthCareDiet
//
//  Created by brycen on 5/8/25.
//
import Foundation

class APILogger {
    private let dateFormatter: DateFormatter
    
    init() {
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss.SSS"
    }
    
    private func log(_ message: String,
                     level: LogLevel, request: URLRequest? = nil,
                     response: HTTPURLResponse? = nil, data: Data? = nil,
                     error: Error? = nil) {
        let timestamp = dateFormatter.string(from: Date())
        var logMessage = "[\(timestamp)] [\(level.rawValue)] \(message)"
        
        if let request = request {
            logMessage += "\nRequest: \(request.httpMethod ?? "N/A") \(request.url?.absoluteString ?? "N/A")"
            if let headers = request.allHTTPHeaderFields {
                logMessage += "\nHeaders: \(headers)"
            }
            if let body = request.httpBody, let bodyString = String(data: body, encoding: .utf8) {
                logMessage += "\nBody: \(bodyString)"
            }
        }
        
        if let response = response {
            logMessage += "\nResponse Status: \(response.statusCode)"
        }
        
        if let data = data, let dataString = String(data: data, encoding: .utf8) {
            logMessage += "\nResponse Data: \(dataString)"
        } else if let data = data {
            logMessage += "\nResponse Data: [Binary data, size: \(data.count) bytes]"
        }
        
        if let error = error {
            logMessage += "\nError: \(error.localizedDescription)"
        }
        
        #if DEBUG
        print(logMessage + "\n")
        #endif
    }
    
    func debug(_ message: String, request: URLRequest? = nil, response: HTTPURLResponse? = nil, data: Data? = nil) {
        log(message, level: .debug, request: request, response: response, data: data)
    }
    
    func info(_ message: String, request: URLRequest? = nil, response: HTTPURLResponse? = nil, data: Data? = nil) {
        log(message, level: .info, request: request, response: response, data: data)
    }
    
    func warning(_ message: String, request: URLRequest? = nil, response: HTTPURLResponse? = nil, data: Data? = nil) {
        log(message, level: .warning, request: request, response: response, data: data)
    }
    
    func error(_ message: String, request: URLRequest? = nil, response: HTTPURLResponse? = nil, data: Data? = nil, error: Error? = nil) {
        log(message, level: .error, request: request, response: response, data: data, error: error)
    }
}
