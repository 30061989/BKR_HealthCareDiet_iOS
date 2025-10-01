//
//  CreateBookingRouter.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 30/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI
import Foundation

protocol CreateBookingRouterProtocol {
    func navigateToConfirmBooking(confirmBooking: ConfirmBookingData)
}

final class CreateBookingRouter: CreateBookingRouterProtocol {

    private let bookingRouter: BookingRouterProtocol
    
    init(bookingRouter: BookingRouterProtocol) {
        self.bookingRouter = bookingRouter
    }
    
    func navigateToConfirmBooking(confirmBooking: ConfirmBookingData) {
        bookingRouter.navigateToConfirmBooking(confirmBooking: confirmBooking)
    }
}
