//
//  HomeViewModel.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation
import Combine

class HomeViewModel: BaseViewModel {
    @Published var user: UserModel?
    
    private let router: HomeRouterProtocol
    private let service: HomeServiceProtocol
    
    init(router: HomeRouterProtocol = HomeRouter(), service: HomeServiceProtocol) {
        self.router = router
        self.service = service
        super.init()
        loadHomeData()
    }
    
    private func loadHomeData() {
        setLoading(false)
    }
    
//    func startDietPlan() {
//        setLoading(true)
//        
//        Task {
//            do {
//                // Simulate API call
//                try await Task.sleep(nanoseconds: 1_000_000_000)
//                setLoading(false)
//                router.navigateToDietPlan()
//                showToast("Starting diet plan...")
//            } catch {
//                handleError(error)
//            }
//        }
//    }
//    
//    func trackProgress() {
//        setLoading(true)
//        
//        Task {
//            do {
//                // Simulate API call
//                try await Task.sleep(nanoseconds: 1_000_000_000)
//                setLoading(false)
//                router.navigateToProgress()
//                showToast("Opening progress tracker...")
//            } catch {
//                handleError(error)
//            }
//        }
//    }
    
    func getUser() {
        setLoading(true)
        Task {
            do {
                let fetchedUser = try await service.getUser()
                await MainActor.run {
                  user = fetchedUser
                  setLoading(false)
                }
            } catch {
                handleError(error)
            }
        }
    }
}
