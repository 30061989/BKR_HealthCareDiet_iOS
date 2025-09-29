//
//  AppViewModel.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation
import Combine

final class AppViewModel: ObservableObject {
    @Published var isLoggedIn: Bool = false
    @Published var showToast: String?
    @Published var showAlert: AlertModel?

    func logout() {
        isLoggedIn = false
        showToast = "Logged out"
    }
}
