//
//  NotificationManager.swift
//  HealthCareDiet_iOS
//

import UserNotifications
import SwiftUI

enum PermissionStatus: String {
    case granted
    case denied
}

protocol NotificationManagerProtocol {
    func requestNotificationPermission(completion: @escaping (PermissionStatus?) -> Void)
}

class NotificationManager: NSObject, NotificationManagerProtocol {
    static let shared = NotificationManager()
    
    func requestNotificationPermission(completion: @escaping (PermissionStatus?) -> Void) {
        let center = UNUserNotificationCenter.current()
        
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            DispatchQueue.main.async {
                if error != nil {
                    completion(nil)
                    return
                }
                
                if granted {
                    completion(.granted)
                    UIApplication.shared.registerForRemoteNotifications()
                } else {
                    completion(.denied)
                }
            }
        }
    }
}
