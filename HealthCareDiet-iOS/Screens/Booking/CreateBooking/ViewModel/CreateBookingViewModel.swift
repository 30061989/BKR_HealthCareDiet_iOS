//
//  BookingViewModel.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 26/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI
import Resolver

protocol CreateBookingViewModelProtocol {
    func saveReservationStartTime()
}

class CreateBookingViewModel: BaseViewModel, CreateBookingViewModelProtocol {
    
    @Injected var router: CreateBookingRouterProtocol
    
    func saveReservationStartTime() {
        AppData.reservationStartTime = Date()
    }
    
    func navigateToConfirmBooking(date: Date, time: Date, table: TableModel) {
        let data = ConfirmBookingData(selectDate: date, selectTime: time, selectTable: table)
        router.navigateToConfirmBooking(confirmBooking: data)
    }
}
