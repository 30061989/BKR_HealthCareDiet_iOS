//
//  ConfirmBookingViewModel.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 30/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI
import Resolver

protocol ConfirmBookingViewModelProtocol {
    func setUp(selectDate: Date?, selectTime: Date?, selectTable: TableModel?)
}

class ConfirmBookingViewModel: BaseViewModel, ConfirmBookingViewModelProtocol {
    @Published var selectDate: Date?
    @Published var selectTime: Date?
    @Published var selectTable: TableModel?
    
    @Injected var router: ConfirmBookingRouterProtocol
    
    func setUp(selectDate: Date? = nil, selectTime: Date? = nil, selectTable: TableModel? = nil) {
        self.selectDate = selectDate
        self.selectTime = selectTime
        self.selectTable = selectTable
    }
    
    func navigateBack() {
        router.navigateBack()
    }
}
