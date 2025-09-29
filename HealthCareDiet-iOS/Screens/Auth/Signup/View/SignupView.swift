//
//  SignupView.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI
import Resolver

struct SignupView: View {
    @StateObject private var viewModel: SignupViewModel
    
    init(viewModel: SignupViewModel = Resolver.resolve()) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        BaseView(state: viewModel.viewState) {
            NavigationView {
                ScrollView {
                    VStack(spacing: 24) {
                        // Header
                        VStack(spacing: 8) {
                            Text("Create Account")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                            
                            Text("Sign up to start your health journey")
                                .font(.body)
                                .foregroundColor(.secondary)
                        }
                        .padding(.top, 40)
                        
                        // Form
                        VStack(spacing: 16) {
                            // Name Field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Full Name")
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                
                                TextField("Enter your full name", text: $viewModel.name)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .autocapitalization(.words)
                                
                                if !viewModel.nameValidationMessage.isEmpty {
                                    Text(viewModel.nameValidationMessage)
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                            }
                            
                            // Email Field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Email")
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                
                                TextField("Enter your email", text: $viewModel.email)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .keyboardType(.emailAddress)
                                    .autocapitalization(.none)
                                
                                if !viewModel.emailValidationMessage.isEmpty {
                                    Text(viewModel.emailValidationMessage)
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                            }
                            
                            // Password Field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Password")
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                
                                SecureField("Enter your password", text: $viewModel.password)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                
                                if !viewModel.passwordValidationMessage.isEmpty {
                                    Text(viewModel.passwordValidationMessage)
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                            }
                            
                            // Confirm Password Field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Confirm Password")
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                
                                SecureField("Confirm your password", text: $viewModel.confirmPassword)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                
                                if !viewModel.confirmPasswordValidationMessage.isEmpty {
                                    Text(viewModel.confirmPasswordValidationMessage)
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                            }
                        }
                        
                        // Sign Up Button
                        CommonButton("Sign Up", style: .primary) {
                            Task {
                                await viewModel.signup()
                            }
                        }
                        .disabled(!viewModel.isFormValid)
                        
                        // Sign In Link
                        HStack {
                            Text("Already have an account?")
                                .foregroundColor(.secondary)
                            
                            Button("Sign In") {
                                print("🔧 SignupView: Sign In button tapped")
                                viewModel.router.navigateToLogin()
                            }
                            .foregroundColor(.blue)
                        }
                        
                        Spacer()
                    }
                    .padding(.horizontal, 24)
                }
            }
        }
    }
}

#Preview {
    SignupView()
        .onAppear {
            Resolver.registerAllServices()
        }
}
