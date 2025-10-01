//
//  Calendar+Extension.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 25/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import Foundation

extension Calendar {
    func endOfMonth(for date: Date) -> Date? {
        guard let monthInterval = self.dateInterval(of: .month, for: date) else { return nil }
        return self.date(byAdding: .second, value: -1, to: monthInterval.end)
    }
    
    func endOfYear(for date: Date) -> Date? {
        guard let yearInterval = self.dateInterval(of: .year, for: date) else {
            return nil
        }
        return self.date(byAdding: .second, value: -1, to: yearInterval.end)
    }
    
    func startOfYear(for date: Date) -> Date {
        let components = dateComponents([.year], from: date)
        return self.date(from: components) ?? date
    }
    
    func isDate(_ date1: Date, greaterThan date2: Date, by components: Set<Calendar.Component>) -> Bool {
        
        let components1 = self.dateComponents(components, from: date1)
        let components2 = self.dateComponents(components, from: date2)
        
        guard let normalizedDate1 = self.date(from: components1),
              let normalizedDate2 = self.date(from: components2) else {
            return false
        }
        
        return normalizedDate1 > normalizedDate2
    }
    
    func isDate(_ date1: Date, lessThan date2: Date, by components: Set<Calendar.Component>) -> Bool {
        let components1 = self.dateComponents(components, from: date1)
        let components2 = self.dateComponents(components, from: date2)
        
        guard let normalizedDate1 = self.date(from: components1),
              let normalizedDate2 = self.date(from: components2) else {
            return false
        }
        
        return normalizedDate1 < normalizedDate2
    }
    
    func isLaterDay(_ date1: Date, than date2: Date) -> Bool {
        return isDate(date1, greaterThan: date2, by: [.year, .month, .day])
    }
    
    func isEarlierDay(_ date1: Date, than date2: Date) -> Bool {
        return isDate(date1, lessThan: date2, by: [.year, .month, .day])
    }
}
