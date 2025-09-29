//
//  HomeView.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI
import Resolver

struct HomeView: View {
    @InjectedObject private var viewModel: HomeViewModel
    
    var body: some View {
        BaseView(state: viewModel.viewState) {
            VStack {
                Text("Home")
                    .font(.system(size: 30, weight: .bold))
                Spacer()
            }
        }
    }
}

#Preview {
    HomeView()
        .onAppear {
            Resolver.registerAllServices()
        }
}
