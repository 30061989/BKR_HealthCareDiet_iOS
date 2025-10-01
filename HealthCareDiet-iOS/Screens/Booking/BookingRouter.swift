//
//  Untitled.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 30/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct ConfirmBookingData: Hashable {
    var selectDate: Date?
    var selectTime: Date?
    var selectTable: TableModel?
}

enum BookingNavigationState: Hashable {
    case createBooking
    case confirmBooking(ConfirmBookingData)
}

// MARK: - Auth Router Protocol
protocol BookingRouterProtocol {
    var currentState: BookingNavigationState { get set }
    var path: NavigationPath { get set }
    
    func navigateToConfirmBooking(confirmBooking: ConfirmBookingData)
    func navigateBack()
    func popToRoot()
}

// MARK: - Auth Router Implementation
class BookingRouter: BookingRouterProtocol, ObservableObject {
    @Published var currentState: BookingNavigationState = .createBooking
    @Published var path: NavigationPath = NavigationPath()
    
    static let shared = BookingRouter()

    // MARK: - Navigation Methods
    func navigateToConfirmBooking(confirmBooking: ConfirmBookingData) {
        if Thread.isMainThread {
            self.path.append(BookingNavigationState.confirmBooking(confirmBooking))
        } else {
            DispatchQueue.main.async {
                self.path.append(BookingNavigationState.confirmBooking(confirmBooking))
            }
        }
    }
    
    func navigateBack() {
        if Thread.isMainThread {
            if !self.path.isEmpty {
                self.path.removeLast()
            }
        } else {
            DispatchQueue.main.async {
                if !self.path.isEmpty {
                    self.path.removeLast()
                }
            }
        }
    }
    
    func popToRoot() {
        if Thread.isMainThread {
            self.path = NavigationPath()
        } else {
            DispatchQueue.main.async {
                self.path = NavigationPath()
            }
        }
    }
}
