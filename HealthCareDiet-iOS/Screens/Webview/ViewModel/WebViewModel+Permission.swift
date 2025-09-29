//
//  WebViewModel+Permission.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 12/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import Resolver

extension WebViewModel {
    func setGpsInfor() {
        let manager = LocationManager.shared
        manager.requestLocationUpdate {[weak self] latitude, longitude in
            guard let statusName = manager.locationStatusName else {
                return
            }
            
            let response = WebMessageData.success(data: [
                LocationData(
                    latitude: latitude != nil ? "\(latitude ?? 0)" : "Unknown",
                    longitude: longitude != nil ? "\(longitude ?? 0)" : "Unknown",
                    status: statusName)
            ])
            self?.sendDataToWeb(action: WebResponseAction.setGpsInfor.rawValue, payload: response)
        }
    }
}

extension WebViewModel {
    func setCameraPermission() {
        let manager: MediaManagerProtocol = Resolver.resolve()
        manager.requestCameraPermission { [weak self] permission in
            let data = CameraPhotoPermissionData(status: permission.rawValue)
            let response = WebMessageData.success(data: [data])
            self?.sendDataToWeb(action: WebResponseAction.setCameraPermission.rawValue, payload: response)
        }
    }
    
    func setPhotoLibraryPermission() {
        let manager: MediaManagerProtocol = Resolver.resolve()
        manager.requestPhotoLibraryPermission { [weak self] permission in
            let data = CameraPhotoPermissionData(status: permission.rawValue)
            let response = WebMessageData.success(data: [data])
            self?.sendDataToWeb(action: WebResponseAction.setPhotoLibraryPermission.rawValue, payload: response)
        }
    }
}

extension WebViewModel {
    func setNotificationPermission() {
        let manager: NotificationManagerProtocol = NotificationManager.shared
        manager.requestNotificationPermission {[weak self] status in
            guard let status = status else { return }
            let data = NotificationPermisionData(status: status.rawValue)
            let response = WebMessageData.success(data: [data])
            self?.sendDataToWeb(action: WebResponseAction.setNotificationPermission.rawValue, payload: response)
        }
    }
}
