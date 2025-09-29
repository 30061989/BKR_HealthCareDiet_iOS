//
//  HealthCareDietApp.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI
import Resolver

@main
struct HealthCareDietApp: App {
    @StateObject private var appRouter = AppRouter.shared
    
    init() {
        Resolver.registerAllServices()
    }
    
    var body: some Scene {
        WindowGroup {
           BookingView()
            // RootView()
                .environmentObject(appRouter)
                .onAppear {}
        }
    }
}
