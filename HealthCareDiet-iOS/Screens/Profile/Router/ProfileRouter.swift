//
//  ProfileRouter.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation

protocol ProfileRouterProtocol {
    func navigateToEditProfile()
    func navigateToDietPreferences()
    func navigateToNotifications()
}

final class ProfileRouter: ProfileRouterProtocol {
    func navigateToEditProfile() {
        print("Navigate to edit profile")
    }
    
    func navigateToDietPreferences() {
        print("Navigate to diet preferences")
    }
    
    func navigateToNotifications() {
        print("Navigate to notifications")
    }
}
