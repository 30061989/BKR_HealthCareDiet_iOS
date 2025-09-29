//
//  SignupResponse.swift
//  HealthCareDiet
//
//  Created by brycen on 5/8/25.
//

struct SignupResponse: Codable {
    let success: Bool
    let message: String?
    let user: UserModel?
}
