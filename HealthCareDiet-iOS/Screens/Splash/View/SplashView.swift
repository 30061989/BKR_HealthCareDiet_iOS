//
//  SplashScreen.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 20/8/25.
//

import SwiftUI
import Resolver

public struct SplashView: View {
    @InjectedObject private var viewModel: SplashViewModel
    
    public var body: some View {
        VStack {
            Asset.Images.imgSplash.swiftUIImage
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 131, height: 77)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Asset.Colors.colorE55E00.swiftUIColor)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                if APIConfig.isDebug {
                    AppRouter.shared.setRoot(.environment)
                } else {
                    if APIConfig.isRelease {
                        processLogin()
                    } else {
                        AppRouter.shared.setRoot(.login)
                    }
                }
            }
        }
    }
    
    // MARK: - Private Methods
    private func processLogin() {
        if viewModel.checkLogin() && AppData.isAutoLogin == true {
            viewModel.doRefreshToken { success in
                if success {
                    AppRouter.shared.setRoot(.mainTab)
                } else {
                    AppRouter.shared.setRoot(.login)
                }
            }
        } else {
            Task {
                try await Task.sleep(for: .seconds(1))
                await MainActor.run {
                    AppRouter.shared.setRoot(.login)
                }
            }
        }
    }
}

#Preview {
    SplashView().onAppear {
        Resolver.registerAllServices()
    }
}
