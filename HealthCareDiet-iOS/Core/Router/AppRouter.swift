//
//  AppRouter.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI

// MARK: - App Navigation State
enum AppNavigationState {
    case splash
    case environment
    case login
    case mainTab
}

// MARK: - App Router Protocol
protocol AppRouterProtocol {
    var root: AppNavigationState { get set }
    var path: [AppNavigationState] { get set }
    
    func setRoot(_ state: AppNavigationState)
    func push(_ state: AppNavigationState)
    func pop()
    func popToRoot()
}

// MARK: - App Router Implementation
class AppRouter: AppRouterProtocol, ObservableObject {
    @Published var root: AppNavigationState = .splash
    @Published var path: [AppNavigationState] = []
    
    static let shared = AppRouter()
    
    private init() {}
    
    func setRoot(_ state: AppNavigationState) {
        DispatchQueue.main.async { [weak self] in
            self?.root = state
            self?.path = []
        }
    }
    
    func push(_ state: AppNavigationState) {
        path.append(state)
    }
    
    func pop() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    func popToRoot() {
        path = []
    }
}
