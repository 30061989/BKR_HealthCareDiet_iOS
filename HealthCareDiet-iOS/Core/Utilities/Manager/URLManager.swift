import Foundation

class URLManager {
    static let shared = URLManager()
    
    private let userDefaults = UserDefaults.standard
    private let baseURLKey = "saved_base_url"
    private let defaultURL = "http://" + APIConfig.baseURL
    private init() {}
    
    // MARK: - Public Methods
    
    // Get the current base URL (saved or default)
    var currentBaseURL: String {
        return getSavedBaseURL() ?? defaultURL
    }
    
    // Save a new base URL to UserDefaults
    func saveBaseURL(_ url: String) {
        userDefaults.set(url, forKey: baseURLKey)
        userDefaults.synchronize()
        print("URLManager: Saved base URL: \(url)")
    }
    
    // Get saved base URL from UserDefaults
    func getSavedBaseURL() -> String? {
        return userDefaults.string(forKey: baseURLKey)
    }
}
