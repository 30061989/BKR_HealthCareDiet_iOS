//
//  BookingScreen.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 26/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI
import Resolver

struct BookingView: View {
    
    @InjectedObject private var bookingRouter: BookingRouter
    
    var body: some View {
       
        NavigationStack(path: $bookingRouter.path) {
            VStack {
                Group {
                    switch bookingRouter.currentState {
                    case .createBooking:
                        CreateBookingView()
                    case .confirmBooking(let booking):
//                        ConfirmBookingView(selectDate: booking.selectDate,
//                                           selectTime: booking.selectTime,
//                                           selectTable: booking.selectTable
//                        )
                        EmptyView()
                    }
                }
                .id(bookingRouter.currentState)
                .transition(.move(edge: .trailing))
            }
            .animation(.easeInOut(duration: 0.4), value: bookingRouter.currentState) 
            .navigationDestination(for: BookingNavigationState.self) { state in
                switch state {
                case .confirmBooking(let booking):
                    ConfirmBookingView(selectDate: booking.selectDate,
                                       selectTime: booking.selectTime,
                                       selectTable: booking.selectTable
                    )
                case .createBooking:
                    EmptyView()
                }
            }
        }
        .environmentObject(bookingRouter)
    }
}

#Preview {
    BookingView()
}
