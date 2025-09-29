//
//  AuthView.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI
import Resolver

struct AuthView: View {
    @InjectedObject private var authRouter: AuthRouter

    var body: some View {
        NavigationStack(path: $authRouter.path) {
            Group {
                switch authRouter.currentState {
                case .login:
                    LoginView()
                case .signup:
                    SignupView()
                case .forgotPassword:
                    ForgotPasswordView()
                }
            }
            .navigationDestination(for: AuthNavigationState.self) { state in
                switch state {
                case .forgotPassword:
                    ForgotPasswordView()
                case .login, .signup:
                    EmptyView()
                }
            }
        }
        .environmentObject(authRouter)
    }
}

// MARK: - Forgot Password View (Placeholder)
struct ForgotPasswordView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Forgot Password")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Enter your email to reset your password")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            
            TextField("Email", text: .constant(""))
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.emailAddress)
                .autocapitalization(.none)
            
            CommonButton(
                "Send Reset Link",
                style: .primary, action: {
                }
            )
            
            Spacer()
        }
        .padding()
        .navigationTitle("Forgot Password")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    AuthView()
        .onAppear {
            Resolver.registerAllServices()
        }
}
