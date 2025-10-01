//
//  Date+Extension.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 26/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import Foundation

extension Date {
    private var calendar: Calendar {
        var cal = Calendar.current
        cal.timeZone = TimeZone.current
        return cal
    }
    
    func formatDate(_ format: String = "yyyy-MM-dd HH:mm:ss") -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        formatter.timeZone = TimeZone.current
        return formatter.string(from: self)
    }
    
    var normalizedDate: Date {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month, .day], from: self)
        return calendar.date(from: components) ?? self
    }
    
    func isSameDate (selectDate: Date?) -> Bool {
        guard let selectDate = selectDate else { return false }
        
        var calendar = Calendar.current
        calendar.timeZone = TimeZone.current
        let currentYear = calendar.component(.year, from: self)
        let targetYear = calendar.component(.year, from: selectDate)
        
        let currentMonth = calendar.component(.month, from: self)
        let targetMonth = calendar.component(.month, from: selectDate)
        
        let currentDay = calendar.component(.day, from: self)
        let targetDay = calendar.component(.day, from: selectDate)
        
        return currentDay == targetDay && currentMonth == targetMonth && currentYear == targetYear
    }
    
    func isSameMonth(selectDate: Date) -> Bool {
        var calendar = Calendar.current
        calendar.timeZone = TimeZone.current
        let currentYear = calendar.component(.year, from: self)
        let targetYear = calendar.component(.year, from: selectDate)
        
        let currentMonth = calendar.component(.month, from: self)
        let targetMonth = calendar.component(.month, from: selectDate)
    
        return currentMonth == targetMonth && currentYear == targetYear
    }
    
    func getDaysInMonth() -> [Date?] {
        guard let monthInterval = calendar.dateInterval(of: .month, for: self) else {
            return []
        }
        
        let firstOfMonth = monthInterval.start
        
        // Find the first Monday of the week containing the first day of the month
        var startDate = firstOfMonth
        let firstWeekday = calendar.component(.weekday, from: firstOfMonth)
        // weekday: 1=Sun, 2=Mon, 3=Tue, ... 7=Sat
        // We want to start from Mon, so we need to adjust
        let daysFromMonday = (firstWeekday + 5) % 7 // Convert so T2=0, T3=1, ...
        startDate = calendar.date(byAdding: .day, value: -daysFromMonday, to: firstOfMonth) ?? firstOfMonth
        
        var days: [Date?] = []
        var currentDate = startDate
        
        // Create 6 weeks (42 days) to ensure full display
        for _ in 0..<42 {
            days.append(currentDate)
            currentDate = calendar.date(byAdding: .day, value: 1, to: currentDate) ?? currentDate
        }
        
        return days
    }
}
