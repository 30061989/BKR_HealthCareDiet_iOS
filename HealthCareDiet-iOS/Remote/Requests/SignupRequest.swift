//
//  SignupRequest.swift
//  HealthCareDiet
//
//  Created by brycen on 5/8/25.
//

struct SignupRequest: Codable {
    let email: String
    let password: String
    let name: String?
}
