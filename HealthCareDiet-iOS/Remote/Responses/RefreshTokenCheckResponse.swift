//
//  RefreshTokenCheckResponse.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 3/9/25.
//

public struct RefreshTokenCheckResponse: Codable {
    public let data: RefreshTokenCheckData?
    public let status: Int?
}

public struct RefreshTokenCheckData: Codable {
    public let isRefreshToken: Bool?
}
