//
//  App+.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Resolver

public extension Resolver {
    static func registerAllServices() {
        // Network Services
        register { NetworkService() as NetworkServiceProtocol }
        register { AuthErrorHandler.shared as AuthErrorHandlerProtocol }
        
        // App Router
        register { AppRouter.shared as AppRouterProtocol }
        
        // Auth Router - Register both class and protocol
        register { AuthRouter.shared }
        register { AuthRouter.shared as AuthRouterProtocol }
        
        // Splash
        register {SplashViewModel()}
        
        // Token Management
        register { AccessTokenManager() as TokenManagerProtocol }
            .scope(.application)
        
        // Login Services
        register { LoginServiceImpl(networkService: Resolver.resolve()) as LoginServiceProtocol }
        register { LoginRouter(authRouter: Resolver.resolve()) as LoginRouterProtocol }
        register { LoginViewModel(loginService: Resolver.resolve(), router: Resolver.resolve()) }
        
        // Signup Services
        register { SignupService(networkService: Resolver.resolve()) as SignupServiceProtocol }
        register { SignupRouter(authRouter: Resolver.resolve()) as SignupRouterProtocol }
        register { SignupViewModel(signupService: Resolver.resolve(), router: Resolver.resolve()) }
        
        // Home Services
        register { HomeServiceImpl(networkService: Resolver.resolve()) as HomeServiceProtocol }
        register { HomeRouter() as HomeRouterProtocol }
        register { HomeViewModel(router: Resolver.resolve(), service: Resolver.resolve()) }
        
        // Profile Services
        register { ProfileRouter() as ProfileRouterProtocol }
        register { ProfileViewModel(router: Resolver.resolve()) }
        
        // Permission
        register { LocationManager.shared}
            .scope(.shared)
        register { MediaManager.shared as MediaManagerProtocol }
            .scope(.shared)
        register { NotificationManager.shared as NotificationManagerProtocol}
        
        // WebviewModel
        register { WebViewModel() }.scope(.shared)
        
        // Booking
        register { CreateBookingViewModel() }
        register { BookingSeatViewModel()}
        register { ConfirmBookingViewModel() }
        
        register { BookingRouter.shared }
        register { BookingRouter.shared as BookingRouterProtocol }
        
        register { ConfirmBookingRouter(bookingRouter: Resolver.resolve()) as ConfirmBookingRouterProtocol  }
        register { CreateBookingRouter(bookingRouter: Resolver.resolve()) as CreateBookingRouterProtocol  }
    }
}
