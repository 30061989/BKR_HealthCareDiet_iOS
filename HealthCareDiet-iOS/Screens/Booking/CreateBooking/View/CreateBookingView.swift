//
//  CreateBookingView.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 30/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI
import Resolver

struct CreateBookingView: View {
    @InjectedObject var viewModel: CreateBookingViewModel
    
    @State var showCalendar: Bool = false
    @State var showTimePicker: Bool = false
    @State var showBookingSeat: Bool = false
    @State var showMenu: Bool = false
    
    @State private var selectedCart: [CartItem] = []
    @State var selectedDate: Date?
    @State var selectedTime: Date?
    @State var selectedTable: TableModel?
    
    var body: some View {
        VStack {
            PrimaryButton(isLoading: .constant(false), height: 48, type: .primaryFill, action: {
                showCalendar = true
            }, label: {
                Text("Create Booking")
                    .font(FontFamily.Pretendard.medium.swiftUIFont(size: 16))
                    .padding(.horizontal, 12)
            })
        }
        .sheet(isPresented: $showCalendar, content: {
            CalendarView(onSelectedDateChanged: { date in
                selectedDate = date
                showCalendar = false
                showTimePicker = true
            }, onClose: {
                showCalendar = false
            }, selectedDate: selectedDate)
            .interactiveDismissDisabled(true)
        })
        .sheet(isPresented: $showTimePicker, content: {
            TimePickerView(onSelectedTimeChanged: { date in
                selectedTime = date
                showTimePicker = false
                showBookingSeat = true
            }, onClose: {
                showTimePicker = false
                showCalendar = true
            }, selectedTime: selectedTime ?? Date())
            .interactiveDismissDisabled(true)
        })
        .fullScreenCover(isPresented: $showBookingSeat, content: {
            BookingSeatView(onBookingSeat: { table in
                selectedTable = table
                showBookingSeat = false
                showMenu = true
            }, onClose: {
                showBookingSeat = false
                showTimePicker = true
            })
        })
        .fullScreenCover(isPresented: $showMenu) {
            MenuView(onClose: {
                showMenu = false
                showBookingSeat = true
            }, onOrder: { cart in
                showMenu = false
                selectedCart = cart
                if let selectedDate = selectedDate, let selectedTime = selectedTime, let selectedTable = selectedTable {
                    viewModel.navigateToConfirmBooking(date: selectedDate, time: selectedTime, table: selectedTable)
                }
            })
            .presentationDetents([.large])
        }
    }
}
