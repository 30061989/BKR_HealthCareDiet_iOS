//
//  LoginViewModel.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation
import Combine
import Resolver

public final class LoginViewModel: BaseViewModel {
    @Published var userName: String = ""
    @Published var password: String = ""
    @Published var currentUser: UserModel?
    @Published var isRememberID: Bool = false
    @Published var isAutoLogin: Bool = false
    
    @Injected private var tokenManager: TokenManagerProtocol
    private let loginService: LoginServiceProtocol
    let router: LoginRouterProtocol
    
    init(loginService: LoginServiceProtocol, router: LoginRouterProtocol) {
        self.loginService = loginService
        self.router = router
        if let rememberId = AppData.rememberId, !rememberId.isEmpty {
            self.userName = AppData.rememberId ?? ""
            self.isRememberID = true
        }
        self.isAutoLogin = AppData.isAutoLogin ?? false
        
        super.init()
    }
    
    // MARK: - Validation
    
    // MARK: - Actions
    func login() async -> Bool {
        guard !userName.isEmpty, !password.isEmpty else {
            showAlert(message: Localizable.pleaseConfirmIDOrPassword, confirmText: Localizable.ok)
            return false
        }
        
        setLoading(true)
    
        do {
            let result = try await loginService.login(userName: userName, password: password)
            
            if let accessToken = result.data?.accessToken, let refreshToken = result.data?.refreshToken {
                tokenManager.saveToken(accessToken, refreshToken)
            }
            
            AppData.isAutoLogin = isAutoLogin
            AppData.rememberId = isRememberID ? userName : nil
            setLoading(false)
            Logger.log(Localizable.loginSuccessful, level: .debug)
            return true
        } catch {
            handleError(error)
           return false
        }
    }
}
