//
//  DayView.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 25/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct DayView: View {
    let date: Date
    let isSelected: Bool
    let isToday: Bool
    let isCurrentMonth: Bool
    
    private let dayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "d"
        return formatter
    }()
    
    var body: some View {
        VStack {
            Text(dayFormatter.string(from: date))
                .font(isToday ? FontFamily.Pretendard.semiBold.swiftUIFont(size: 14) : FontFamily.Pretendard.regular.swiftUIFont(size: 14))
                .foregroundColor(textColor)
                .frame(width: 40, height: 40)
                .background(backgroundColor)
                .clipShape(Circle())
                .animation(.easeInOut(duration: 0.2), value: isSelected)
        }
        .frame(height: 50)
        .contentShape(Rectangle())
    }
    
    private var textColor: Color {
        if isSelected {
            return Asset.Colors.colorFFFFFF.swiftUIColor
        } else if isToday {
            return Asset.Colors.colorFFFFFF.swiftUIColor
        } else if isCurrentMonth {
            return Asset.Colors.color37383B.swiftUIColor
        } else {
            return Asset.Colors.colorD0D0D0.swiftUIColor
        }
    }
    
    private var backgroundColor: Color {
        if isSelected {
            return  Asset.Colors.colorF58232.swiftUIColor
        } else if isToday {
            return Asset.Colors.colorFDB933.swiftUIColor
        } else {
            return .clear
        }
    }
}
