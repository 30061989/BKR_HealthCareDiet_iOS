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
}
