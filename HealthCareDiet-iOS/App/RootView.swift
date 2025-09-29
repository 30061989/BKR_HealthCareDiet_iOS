//
//  RootView.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI
import Resolver

struct RootView: View {
    @EnvironmentObject var appRouter: AppRouter
    var body: some View {
        Group {
            switch appRouter.root {
            case .splash:
                SplashView()
            case .environment:
                EnvironmentView()
            case .login:
                AuthView()
            case .mainTab:
                MainTabView()
            }
        }
        .animation(.default, value: appRouter.root)
        .refreshOnLanguageChange()
    }
}

struct MainTabView: View {
    var body: some View {
//        TabView {
//            NavigationView {
//                HomeView()
//            }
//            .tabItem {
//                Image(systemName: "house.fill")
//                Text("Home")
//            }
//            
//            NavigationView {
//                ProfileView()
//            }
//            .tabItem {
//                Image(systemName: "person.fill")
//                Text("Profile")
//            }
//        }
        ProfileView()
    }
}

#Preview {
    RootView()
        .environmentObject(AppRouter.shared)
}
