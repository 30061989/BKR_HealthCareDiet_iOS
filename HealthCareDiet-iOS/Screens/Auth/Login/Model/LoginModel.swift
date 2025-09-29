//
//  LoginModel.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 19/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import Foundation

struct LoginModel: Codable {
    let accessToken: String?
    let refreshToken: String?
    let passwordExpired: Bool?
    let mbrSeq: Int?
    let isNewMember: Bool?
}
