//
//  ProfileViewModel.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation
import Combine
import Resolver

final class ProfileViewModel: BaseViewModel {
    private let router: ProfileRouterProtocol
    @Injected private var tokenManager: TokenManagerProtocol
    
    init(router: ProfileRouterProtocol = ProfileRouter()) {
        self.router = router
        super.init()
    }

    func logout() {
        setLoading(true)
        DispatchQueue.main.async {
            self.setLoading(false)
            self.showConfirm(message: Localizable.areYouSureToLogout,
                             cancelText: Localizable.cancel,
                             confirmText: Localizable.ok) { [weak self] in
                self?.tokenManager.clearToken()
                AppRouter.shared.setRoot(.login)
            }
        }
    }
}
