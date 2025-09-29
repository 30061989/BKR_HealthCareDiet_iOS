//
//  String+Extension.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//
import Foundation

extension String {
    func toDate(_ format: String = "yyyy-MM-dd HH:mm:ss") -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        formatter.timeZone = TimeZone.current
        return formatter.date(from: self)
    }
}
