//
//  DeviceInfoData.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 11/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI

struct DeviceInfoData: Codable {
    let deviceId: String?
    let deviceName: String?
    let deviceModel: String?
    let systemName: String?
    let systemVersion: String?
    let appVersion: String?
}
