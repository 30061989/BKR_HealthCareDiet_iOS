//
//  SignupViewModel.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation
import Combine
import Resolver

final class SignupViewModel: BaseViewModel {
    @Published var name: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    
    private let signupService: SignupServiceProtocol
    let router: SignupRouterProtocol
    
    init(signupService: SignupServiceProtocol, router: SignupRouterProtocol) {
        self.signupService = signupService
        self.router = router
        super.init()
    }
    
    // MARK: - Validation
    var isFormValid: Bool {
        !name.isEmpty &&
        !email.isEmpty &&
        !password.isEmpty &&
        !confirmPassword.isEmpty &&
        password == confirmPassword &&
        password.count >= 8 &&
        email.contains("@")
    }
    
    var nameValidationMessage: String {
        if name.isEmpty { return "" }
        return name.count < 2 ? "Name must be at least 2 characters" : ""
    }
    
    var emailValidationMessage: String {
        if email.isEmpty { return "" }
        return email.contains("@") ? "" : "Please enter a valid email address"
    }
    
    var passwordValidationMessage: String {
        if password.isEmpty { return "" }
        return password.count >= 8 ?
        "" : "Password must be at least 8 characters"
    }
    
    var confirmPasswordValidationMessage: String {
        if confirmPassword.isEmpty { return "" }
        return password == confirmPassword ? "" : "Passwords do not match"
    }
    
    // MARK: - Actions
    func signup() async {
        // Validation
        guard !name.isEmpty else {
            showAlert(message: "Please enter your full name.")
            return
        }
        
        guard !email.isEmpty else {
            showAlert(message: "Please enter your email.")
            return
        }
        
        guard !password.isEmpty else {
            showAlert(message: "Please enter your password.")
            return
        }
        
        guard password == confirmPassword else {
            showAlert(message: "Passwords do not match.")
            return
        }
        
        guard password.count >= 8 else {
            showAlert(message: "Password must be at least 8 characters.")
            return
        }
        
        setLoading(true)
        
        do {
            let response = try await signupService.signup(name: name, email: email, password: password)
            
            setLoading(false)
            
            if response.success {
                showToast(.init(message: "Signup successful! Please check your email to verify your account.", type: .info))
                
                // Navigate back to login after successful signup
                try await Task.sleep(nanoseconds: 1_000_000_000)
                await MainActor.run {
                    self.router.navigateToLoginAfterSignup()
                }
            } else {
                let errorMessage = response.message ?? "Signup failed. Please try again."
                showAlert(message: errorMessage)
            }
        } catch {
            setLoading(false)
            handleError(error)
        }
    }
}
