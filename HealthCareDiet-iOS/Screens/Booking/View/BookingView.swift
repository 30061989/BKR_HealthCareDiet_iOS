//
//  BookingScreen.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 26/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct BookingView: View {
    
    @State var showCalendar: Bool = false
    @State var showTimePicker: Bool = false
    @State var showBookingSeat: Bool = false
    @State var showMenu: Bool = false
    @State private var selectedCart: [CartItem] = []
    @State var selectedDate: Date?
    @State var selectedTime: Date?
    
    var body: some View {
        VStack {
            Button(action: {
                showCalendar = true
            }, label: {
                Text("Select date")
            })
            
            Button(action: {
                showBookingSeat = true
            }, label: {
                Text("Select seat")
            })
            
            Button(action: {
                showMenu = true
            }, label: {
                Text("Select menu")
            })
        }
        .sheet(isPresented: $showCalendar) {
            CalendarView(onSelectedDateChanged: { date in
                selectedDate = date
                showCalendar = false
                showTimePicker = true
            }, onClose: {
                showCalendar = false
            }, selectedDate: selectedDate ?? Date())
        }
        .sheet(isPresented: $showTimePicker) {
            TimePickerView(onSelectedTimeChanged: { date in
                selectedTime = date
                showTimePicker = false
            }, onClose: {
                showTimePicker = false
            }, selectedTime: selectedTime ?? Date())
        }
        .fullScreenCover(isPresented: $showBookingSeat) {
            BookingSeatView(onClose: {
                showBookingSeat = false
            })
            .presentationDetents([.large])
        }
        .fullScreenCover(isPresented: $showMenu) {
            MenuView(onClose: {
                showMenu = false
            }, onOrder: { cart in
                selectedCart = cart
            })
            .presentationDetents([.large])
        }
    }
}

#Preview {
    BookingView()
}
