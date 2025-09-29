//
//  LoginRouter.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI
import Foundation

protocol LoginRouterProtocol {
    func navigateToSignup()
    func navigateToMainTab()
    func navigateToForgotPassword()
}

final class LoginRouter: LoginRouterProtocol {
    private let authRouter: AuthRouterProtocol
    
    init(authRouter: AuthRouterProtocol) {
        self.authRouter = authRouter
        print("🔧 LoginRouter initialized with authRouter: \(authRouter)")
    }
    
    func navigateToSignup() {
        print("🔧 LoginRouter.navigateToSignup() called")
        authRouter.navigateToSignup()
    }

    func navigateToMainTab() {
        print("🔧 LoginRouter.navigateToMainTab() called")
        authRouter.navigateToMainApp()
    }
    
    func navigateToForgotPassword() {
        print("🔧 LoginRouter.navigateToForgotPassword() called")
        authRouter.navigateToForgotPassword()
    }
}
