//
//  ProfileView.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI
import Resolver

struct ProfileView: View {
    @InjectedObject private var viewModel: ProfileViewModel
    
    var body: some View {
        BaseView(state: viewModel.viewState) {
            GeometryReader { geometry in
                VStack {
                    Text(Localizable.home)
                        .font(.system(size: 30, weight: .bold))
                    Spacer()
                    Asset.Images.imgLogo.swiftUIImage
                        .padding(.bottom, 20)
                    Text(Localizable.welcomeToHealthCareDiet)
                        .font(.system(size: 25, weight: .medium))
                        .multilineTextAlignment(.center)
                    VStack {
                        Spacer()
                        CommonButton(Localizable.logOut) {
                            viewModel.logout()
                        }
                        .padding(.horizontal, 20)
                    }.frame(height: geometry.size.height / 1.8)
                }
            }
        }
    }
}

#Preview {
    ProfileView()
        .onAppear {
            Resolver.registerAllServices()
        }
}
