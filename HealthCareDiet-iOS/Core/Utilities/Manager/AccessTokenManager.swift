import Foundation
import Security

public protocol TokenManagerProtocol {
    func getAccessToken() -> String?
    func getRefeshToken() -> String?
    func saveAccessToken(_ token: String)
    func saveRefeshToken(_ token: String)
    func saveToken(_ accessToken: String, _ refreshToken: String)
    func clearToken()
}

public class AccessTokenManager: TokenManagerProtocol {
    private static let accessTokenKey = "accessToken"
    private static let refreshTokenKey = "refreshToken"
    private static let service = "com.healthcarediet.HealthCareDiet"
    
    private func saveToKeychain(key: String, value: String) -> Bool {
        guard let data = value.data(using: .utf8) else { return false }
        
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: Self.service,
            kSecAttrAccount as String: key,
            kSecValueData as String: data
        ]
        
        SecItemDelete(query as CFDictionary)
        
        let status = SecItemAdd(query as CFDictionary, nil)
        return status == errSecSuccess
    }
    
    private func getFromKeychain(key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: Self.service,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        
        guard status == errSecSuccess,
              let data = item as? Data,
              let string = String(data: data, encoding: .utf8) else {
            return nil
        }
        
        return string
    }
    
    private func deleteFromKeychain(key: String) -> Bool {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: Self.service,
            kSecAttrAccount as String: key
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        return status == errSecSuccess || status == errSecItemNotFound
    }
    
    public func getAccessToken() -> String? {
        return getFromKeychain(key: Self.accessTokenKey)
    }
    
    public func getRefeshToken() -> String? {
        return getFromKeychain(key: Self.refreshTokenKey)
    }
    
    public func saveAccessToken(_ token: String) {
        _ = saveToKeychain(key: Self.accessTokenKey, value: token)
    }
    
    public func saveRefeshToken(_ token: String) {
        _ = saveToKeychain(key: Self.refreshTokenKey, value: token)
    }
    
    public func saveToken(_ accessToken: String, _ refreshToken: String) {
        saveAccessToken(accessToken)
        saveRefeshToken(refreshToken)
    }
    
    public func clearToken() {
        _ = deleteFromKeychain(key: Self.accessTokenKey)
        _ = deleteFromKeychain(key: Self.refreshTokenKey)
    }
}
