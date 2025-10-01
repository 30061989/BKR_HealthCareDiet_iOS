//
//  ConfirmBookingRouter.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 30/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

protocol ConfirmBookingRouterProtocol {
    func navigateBack()
}

// MARK: - Booking Router Implementation
class ConfirmBookingRouter: ConfirmBookingRouterProtocol {
    private let bookingRouter: BookingRouterProtocol
    
    init(bookingRouter: BookingRouterProtocol) {
        self.bookingRouter = bookingRouter
    }

    // MARK: - Navigation Methods

    func navigateBack() {
        bookingRouter.navigateBack()
    }
}
