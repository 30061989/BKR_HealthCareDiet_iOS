//
//  RefreshTokenCheckRequest.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 3/9/25.
//

struct RefreshTokenCheckRequest: Codable {
    let accessToken: String?
    let refreshToken: String?
    
    init(_ accessToken: String?, _ refreshToken: String?) {
        self.accessToken = accessToken
        self.refreshToken = refreshToken
    }
}
