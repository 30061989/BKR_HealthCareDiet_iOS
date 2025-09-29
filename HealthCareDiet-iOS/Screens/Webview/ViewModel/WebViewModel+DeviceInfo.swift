//
//  WebViewModel+DeviceInfo.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 12/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import UIKit

extension WebViewModel {
    func setDeviceInfo() {
        let deviceInfo = UIDevice.current
        let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "N/A"
        let response = WebMessageData.success(data: [
            DeviceInfoData(
                deviceId: deviceInfo.identifierForVendor?.uuidString ?? "N/A",
                deviceName: deviceInfo.name,
                deviceModel: deviceInfo.model,
                systemName: deviceInfo.systemName,
                systemVersion: deviceInfo.systemVersion,
                appVersion: appVersion
            )
        ])
        sendDataToWeb(action: WebResponseAction.setDeviceInfo.rawValue, payload: response)
    }
}
