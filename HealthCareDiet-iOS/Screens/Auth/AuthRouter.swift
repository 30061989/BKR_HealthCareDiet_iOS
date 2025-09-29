//
//  AuthRouter.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI

// MARK: - Auth Navigation State
enum AuthNavigationState {
    case login
    case signup
    case forgotPassword
}

// MARK: - Auth Router Protocol
protocol AuthRouterProtocol {
    var currentState: AuthNavigationState { get set }
    var path: NavigationPath { get set }
    
    func navigateToLogin()
    func navigateToSignup()
    func navigateToForgotPassword()
    func navigateToMainApp()
    func navigateBack()
    func popToRoot()
}

// MARK: - Auth Router Implementation
class AuthRouter: AuthRouterProtocol, ObservableObject {
    @Published var currentState: AuthNavigationState = .login
    @Published var path: NavigationPath = NavigationPath()
    
    private let appRouter: AppRouterProtocol
    
    static let shared = AuthRouter(appRouter: AppRouter.shared)
    
    init(appRouter: AppRouterProtocol = AppRouter.shared) {
        self.appRouter = appRouter
    }
    
    // MARK: - Navigation Methods
    func navigateToLogin() {
        if Thread.isMainThread {
            self.currentState = .login
            self.path = NavigationPath()
        } else {
            DispatchQueue.main.async {
                self.currentState = .login
                self.path = NavigationPath()
            }
        }
    }
    
    func navigateToSignup() {
        print("🔧 AuthRouter.navigateToSignup() called")
        if Thread.isMainThread {
            self.currentState = .signup
            self.path = NavigationPath()
            print("🔧 AuthRouter: currentState set to .signup")
        } else {
            DispatchQueue.main.async {
                self.currentState = .signup
                self.path = NavigationPath()
                print("🔧 AuthRouter: currentState set to .signup (async)")
            }
        }
    }
    
    func navigateToForgotPassword() {
        if Thread.isMainThread {
            self.path.append(AuthNavigationState.forgotPassword)
        } else {
            DispatchQueue.main.async {
                self.path.append(AuthNavigationState.forgotPassword)
            }
        }
    }
    
    func navigateToMainApp() {
        appRouter.setRoot(.mainTab)
    }
    
    func navigateBack() {
        if Thread.isMainThread {
            if !self.path.isEmpty {
                self.path.removeLast()
            }
        } else {
            DispatchQueue.main.async {
                if !self.path.isEmpty {
                    self.path.removeLast()
                }
            }
        }
    }
    
    func popToRoot() {
        if Thread.isMainThread {
            self.path = NavigationPath()
        } else {
            DispatchQueue.main.async {
                self.path = NavigationPath()
            }
        }
    }
}
