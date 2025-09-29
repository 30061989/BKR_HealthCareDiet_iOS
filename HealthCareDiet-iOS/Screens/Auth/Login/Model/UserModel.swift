//
//  UserModel.swift
//  HealthCareDiet
//
//  Created by brycen on 5/8/25.
//

public struct UserModel: Codable {
    let id: Int?
    let username: String?
    let email: String?
    let roles: [String]?
    let refreshToken: String?
    let accessToken: String?
}
