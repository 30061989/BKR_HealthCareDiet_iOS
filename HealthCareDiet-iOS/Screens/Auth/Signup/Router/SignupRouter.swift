//
//  SignupRouter.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI

protocol SignupRouterProtocol {
    func navigateToLoginAfterSignup()
    func navigateToLogin()
}

final class SignupRouter: SignupRouterProtocol {
    private let authRouter: AuthRouterProtocol
    
    init(authRouter: AuthRouterProtocol) {
        self.authRouter = authRouter
    }
    
    func navigateToLoginAfterSignup() {
        authRouter.navigateToLogin()
    }
    
    func navigateToLogin() {
        print("🔧 SignupRouter.navigateToLogin() called")
        authRouter.navigateToLogin()
    }
}
