import Foundation
import SwiftUI
import Resolver
import Combine
import Network

class EnvironmentViewModel: ObservableObject {
    @Published var ipAddress: String = ""
    @Published var ipAddressError: String?
    @Published var ipHistory: [String] = []
    @Published var isLoading = false
    
    private let userDefaults = UserDefaults.standard
    private let ipHistoryKey = "IPAddressHistory"
    private let maxHistoryCount = 10
    private let maxIPLength = 50
    
    private var cancellables = Set<AnyCancellable>()
    
    var onConnectionSuccess: (() -> Void)?
    
    init() {
        loadInitialData()
    }
    
    // MARK: - Initial Setup
    private func loadInitialData() {
        loadIPHistory()
    }
    
    // MARK: - Validation
    func validateIPAddress(_ input: String) {
        ipAddressError = nil
        
        if input.isEmpty {
            ipAddressError = "Please enter IP address"
            return
        }
        
        if input.count > maxIPLength {
            ipAddressError = "IP address cannot exceed \(maxIPLength) characters"
            return
        }
        
        let allowedCharacters = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.:/-")
            .union(.whitespacesAndNewlines)
        if !input.unicodeScalars.allSatisfy({ allowedCharacters.contains($0) }) {
            ipAddressError = "Invalid IP Address"
            return
        }
        
        if input.contains("<") || input.contains(">") {
            ipAddressError = "Invalid IP Address"
            return
        }
    }
    
    // MARK: - Form Validation
    var isFormValid: Bool {
        return !ipAddress.isEmpty && ipAddressError == nil
    }
    
    // MARK: - Actions
    func useHistoryIP(_ ip: String) {
        ipAddress = ip
        validateIPAddress(ip)
    }
    
    func connectToServer() {
        cancellables.forEach { $0.cancel() }
        
        let trimmedIP = ipAddress.trimmingCharacters(in: .whitespacesAndNewlines)
        validateIPAddress(trimmedIP)
        
        guard isFormValid else {
            return
        }
        
        var formattedURL = trimmedIP
        if !trimmedIP.hasPrefix("http://") && !trimmedIP.hasPrefix("https://") {
            formattedURL = "http://\(trimmedIP)"
        }
        
        isLoading = true
        ipAddressError = nil
        
        isNoNetwork { [weak self] isNoNetwork in
            DispatchQueue.main.async {
                if isNoNetwork {
                    self?.isLoading = false
                    self?.ipAddressError = "No Internet Connection"
                    return
                }
                
                self?.testConnection(to: formattedURL) { [weak self] result in
                    DispatchQueue.main.async {
                        self?.isLoading = false
                        switch result {
                        case .success:
                            URLManager.shared.saveBaseURL(formattedURL)
                            self?.addToHistory(formattedURL)
                            self?.ipAddressError = nil
                            self?.onConnectionSuccess?()
                        case .failure(let errorMessage):
                            self?.ipAddressError = errorMessage
                        }
                    }
                }
            }
        }
    }
    
    // MARK: - Connection Test
    private func testConnection(to urlString: String, completion: @escaping (ConnectionResult) -> Void) {
        guard var urlComponents = URLComponents(string: urlString) else {
            completion(.failure("Invalid URL format"))
            return
        }
        
        if urlComponents.scheme == nil {
            urlComponents.scheme = "http"
        }
        
        guard let url = urlComponents.url else {
            completion(.failure("Invalid URL format"))
            return
        }
        
        var request = URLRequest(url: url)
        request.timeoutInterval = 15.0
        
        URLSession.shared.dataTaskPublisher(for: request)
            .map { response -> ConnectionResult in
                if let httpResponse = response.response as? HTTPURLResponse, httpResponse.statusCode == 200 {
                    return .success
                }
                return .failure("Server returned invalid response")
            }
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { completionStatus in
                switch completionStatus {
                case .failure(let error):
                    let errorMessage: String
                    if (error as NSError).code == NSURLErrorTimedOut {
                        errorMessage = "Connection timed out"
                    } else {
                        errorMessage = "Invalid IP Address"
                    }
                    completion(.failure(errorMessage))
                case .finished:
                    break
                }
            }, receiveValue: { result in
                completion(result)
            })
            .store(in: &cancellables)
    }
    
    // MARK: - History Management
    private func addToHistory(_ ip: String) {
        if !ipHistory.contains(ip) {
            ipHistory.insert(ip, at: 0)
            if ipHistory.count > maxHistoryCount {
                ipHistory = Array(ipHistory.prefix(maxHistoryCount))
            }
            saveIPHistory()
        }
    }
    
    private func loadIPHistory() {
        guard let data = userDefaults.data(forKey: ipHistoryKey) else { return }
        do {
            ipHistory = try JSONDecoder().decode([String].self, from: data)
        } catch {
            print("Error decoding IP history: \(error.localizedDescription)")
            ipHistory = []
        }
    }
    
    private func saveIPHistory() {
        if let data = try? JSONEncoder().encode(ipHistory) {
            userDefaults.set(data, forKey: ipHistoryKey)
        }
    }
}

extension EnvironmentViewModel {
    enum ConnectionResult {
        case success
        case failure(String)
    }
    // MARK: - Network Check
    func isNoNetwork(completion: @escaping (Bool) -> Void) {
        let monitor = NWPathMonitor()
        let queue = DispatchQueue(label: "NetworkMonitor")
        
        monitor.pathUpdateHandler = { path in
            let isNoNetwork = path.status != .satisfied
            completion(isNoNetwork)
            monitor.cancel()
        }
        
        monitor.start(queue: queue)
    }
}
