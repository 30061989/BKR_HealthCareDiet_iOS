//
//  HomeRouter.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation

public protocol HomeRouterProtocol {
    func navigateToDietPlan()
    func navigateToProgress()
}

public final class HomeRouter: HomeRouterProtocol {
    public func navigateToDietPlan() {
        print("Navigate to diet plan")
    }
    
    public func navigateToProgress() {
        print("Navigate to progress tracking")
    }
}
