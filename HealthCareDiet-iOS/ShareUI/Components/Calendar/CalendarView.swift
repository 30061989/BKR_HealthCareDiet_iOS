//
//  CalendarView.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 25/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct CalendarView: View {
    @State private var selectedDate: Date?
    @State private var currentMonth = Date()
    @State private var animationDirection: AnimationDirection = .none
    @State private var contentHeight: CGFloat = 0
    
    var onSelectedDateChanged: (Date) -> Void
    var onClose: () -> Void
    
    enum AnimationDirection {
        case none, forward, backward
    }
    
    init(onSelectedDateChanged: @escaping (Date) -> Void,
         onClose: @escaping () -> Void,
         selectedDate: Date? = nil) {
        self.selectedDate = selectedDate
        self.onSelectedDateChanged = onSelectedDateChanged
        self.onClose = onClose
    }
    
    private let calendar: Calendar = {
        var cal = Calendar.current
        cal.timeZone = TimeZone.current
        return cal
    }()
    
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        formatter.timeZone = TimeZone.current
        if AppData.languageCode == AppLanguage.ko.langKey {
            formatter.locale = AppLanguage.ko.locale
        } else if AppData.languageCode == AppLanguage.en.langKey {
            formatter.locale = AppLanguage.en.locale
        } else if AppData.languageCode == AppLanguage.zh.langKey {
            formatter.locale = AppLanguage.zh.locale
        }
        
        return formatter
    }()
    
    private let dayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "d"
        formatter.timeZone = TimeZone.current
        return formatter
    }()
    
    // Get the names of the days of the week from the Swift system (Mon, Tue, Wed, etc.)
    private var weekDays: [String] {
        let formatter = DateFormatter()
        if AppData.languageCode == AppLanguage.ko.langKey {
            formatter.locale = AppLanguage.ko.locale
        } else if AppData.languageCode == AppLanguage.en.langKey {
            formatter.locale = AppLanguage.en.locale
        } else if AppData.languageCode == AppLanguage.zh.langKey {
            formatter.locale = AppLanguage.zh.locale
        }
        
        // Get the abbreviated day name from the system
        let days = formatter.shortWeekdaySymbols!
        
        // Rearrange to start from Monday instead of Sunday
        // Default shortWeekdaySymbols: [Sun, Mon, Tue, Wed, Thu, Fri, Sat]
        // We want: [Mon, Tue, Wed, Thu, Fri, Sat, Sun]
        let reorderedDays = Array(days[1...]) + [days[0]]
        return reorderedDays
    }
    
    var body: some View {
        VStack(spacing: 0) {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    navigationBarView
                    headerView
                    weekdayHeaderView
                    calendarWithAnimation
                    
                    PrimaryButton(Localizable.ok, type: .primaryFill) {
                        if let selectedDate = selectedDate {
                            onSelectedDateChanged(selectedDate)
                        }
                    }
                    .fullWidth()
                    .padding(.horizontal, 20)
                    .padding(.vertical, 21)
                    .disabled(selectedDate == nil)
                }
                .background(Asset.Colors.colorFFFFFF.swiftUIColor)
                .measureHeight()
            }
        }
        .onPreferenceChange(ContentHeightKey.self) { newHeight in
            if newHeight > 0 {
                self.contentHeight = newHeight
            }
        }
        .presentationDetents([.height(contentHeight)])
        .setPresentationCornerRadius(24)
        .onAppear {
            processMonth(current: currentMonth, next: self.selectedDate, false)
        }
    }
    
    private var calendarWithAnimation: some View {
        ZStack {
            calendarGridView
                .id(currentMonth)
                .transition(advancedPageTransition)
                .animation(.spring(response: 0.5, dampingFraction: 0.8, blendDuration: 0), value: currentMonth)
        }
        .clipped()
    }
    
    private var navigationBarView: some View {
        HStack {
            Text(Localizable.timeOfOperation)
                .font(FontFamily.Pretendard.semiBold.swiftUIFont(size: 18))
                .foregroundStyle(Asset.Colors.color101116.swiftUIColor)
            Spacer()
            Button(action: {
                onClose()
            }, label: {
                Asset.Icons.icClose.swiftUIImage
                    .resizable()
                    .frame(width: 18, height: 18)
            })
            .padding(.trailing, 3)
        }
        .padding(EdgeInsets(top: 24, leading: 24, bottom: 32, trailing: 24))
    }
    
    // MARK: - Header View
    private var headerView: some View {
        HStack {
            Spacer()
            Button(action: previousStartMonth) {
                Text("«")
                    .font(FontFamily.Pretendard.medium.swiftUIFont(size: 14))
                    .foregroundColor(
                        isEnablePreviousMonth ?
                        Asset.Colors.color37383B.swiftUIColor :
                            Asset.Colors.colorD0D0D0.swiftUIColor
                    )
            }
            Spacer()
            Button(action: {
                previousMonth()
            }, label: {
                Text("‹")
                    .font(FontFamily.Pretendard.medium.swiftUIFont(size: 14))
                    .foregroundColor(
                        isEnablePreviousMonth ?
                        Asset.Colors.color37383B.swiftUIColor :
                            Asset.Colors.colorD0D0D0.swiftUIColor
                    )
            })
            .disabled(!isEnablePreviousMonth)
            Spacer()
            
            Text(dateFormatter.string(from: currentMonth))
                .font(FontFamily.Pretendard.medium.swiftUIFont(size: 16))
                .foregroundStyle(Asset.Colors.color37383B.swiftUIColor)
                .animation(.easeInOut(duration: 0.3), value: currentMonth)
            
            Spacer()
            Button(action: {
                nextMonth()
            }, label: {
                Text("›")
                    .font(FontFamily.Pretendard.medium.swiftUIFont(size: 14))
                    .foregroundColor(Asset.Colors.color37383B.swiftUIColor)
            })
            .disabled(!isEnableNextMonth)
            Spacer()
            Button(action: nextEndMonth) {
                Text("»")
                    .font(FontFamily.Pretendard.medium.swiftUIFont(size: 14))
                    .foregroundColor(Asset.Colors.color37383B.swiftUIColor)
            }
            Spacer()
        }
        .padding(.bottom, 20)
    }
    
    // MARK: - Weekday Header
    private var weekdayHeaderView: some View {
        HStack(spacing: 0) {
            ForEach(weekDays, id: \.self) { day in
                Text(day)
                    .font(FontFamily.Pretendard.medium.swiftUIFont(size: 14))
                    .foregroundColor(Asset.Colors.color101116.swiftUIColor)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
            }
        }
        .padding(.horizontal, 20)
    }
    
    // MARK: - Calendar Grid
    private var calendarGridView: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 1) {
            ForEach(currentMonth.getDaysInMonth(), id: \.self) { date in
                if let date = date {
                    DayView(
                        date: date,
                        isSelected: date.isSameDate(selectDate: selectedDate),
                        isToday: calendar.isDateInToday(date),
                        isCurrentMonth: calendar.isDate(date, equalTo: currentMonth, toGranularity: .month)
                    )
                    .onTapGesture {
                        if calendar.isEarlierDay(date, than: Date()) {
                            showError()
                        } else {
                            processMonth(current: currentMonth, next: date)
                            let components = calendar.dateComponents([.year, .month, .day], from: date)
                            let newDate = calendar.date(from: components) ?? date
                            selectedDate = newDate
                        }
                    }
                } else {
                    Rectangle()
                        .fill(Color.clear)
                        .frame(height: 50)
                }
            }
        }
        .padding(.horizontal, 20)
    }
    
    func showError() {
        WindowManager.shared.showPopup(content: AlertDialog(
            message: Localizable.cannotSelectDate,
            titleButton: Localizable.close,
            isPresented: .init(get: { return true }, set: { _ in
                WindowManager.shared.hidePopup()
            }))
        )
    }
}

// MARK: - Calendar with Page Animation
extension CalendarView {
    private var advancedPageTransition: AnyTransition {
        switch animationDirection {
        case .forward:
            return .asymmetric(
                insertion: .move(edge: .trailing).combined(with: .opacity),
                removal: .move(edge: .leading).combined(with: .opacity)
            )
        case .backward:
            return .asymmetric(
                insertion: .move(edge: .leading).combined(with: .opacity),
                removal: .move(edge: .trailing).combined(with: .opacity)
            )
        case .none:
            return .opacity
        }
    }
}

// MARK: - Helper Methods
extension CalendarView {
    private func processMonth(current: Date, next: Date?, _ hasAnimation: Bool = true) {
        guard let next = next else { return }
        
        let currentYear = calendar.component(.year, from: current)
        let targetYear = calendar.component(.year, from: next)
     
        let currentMonth = calendar.component(.month, from: current)
        let targetMonth = calendar.component(.month, from: next)
        
        if currentYear == targetYear {
            if currentMonth < targetMonth {
                nextMonth(hasAnimation)
            } else if currentMonth > targetMonth {
                previousMonth(hasAnimation)
            }
        }
    }
    
    private func getPreviousMonth() -> Date {
        return calendar.date(byAdding: .month, value: -1, to: currentMonth) ?? currentMonth
    }
    
    private var isEnablePreviousMonth: Bool {
        let month = getPreviousMonth()
        let currentYear = calendar.component(.year, from: currentMonth)
        let targetYear = calendar.component(.year, from: month)
        
        let currentMonth = calendar.component(.month, from: Date())
        let targetMonth = calendar.component(.month, from: month)
        
        return currentYear == targetYear && currentMonth <= targetMonth
    }
    
    private var isEnableNextMonth: Bool {
        let targetMonth = getNextMonth()
        let currentYear = calendar.component(.year, from: currentMonth)
        let targetYear = calendar.component(.year, from: targetMonth)
        
        return currentYear == targetYear
    }
    
    private func getNextMonth() -> Date {
        return calendar.date(byAdding: .month, value: 1, to: currentMonth) ?? currentMonth
    }
    
    private func previousStartMonth() {
        if currentMonth.isSameMonth(selectDate: Date()) {
            return
        }
        animationDirection = .backward
        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
           // currentMonth = calendar.startOfYear(for: currentMonth)
            currentMonth = Date()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            animationDirection = .none
        }
    }
    
    private func previousMonth(_ hasAnimation: Bool = true) {
        let targetMonth = getPreviousMonth()
        animationDirection = .backward
        
        if hasAnimation {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                currentMonth = targetMonth
            }
            // Reset direction sau animation
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                animationDirection = .none
            }
        } else {
            currentMonth = targetMonth
            animationDirection = .none
        }
    }
    
    private func nextEndMonth() {
        animationDirection = .forward
        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
            currentMonth = calendar.endOfYear(for: currentMonth) ?? currentMonth
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            animationDirection = .none
        }
    }
    
    private func nextMonth(_ hasAnimation: Bool = true) {
        animationDirection = .forward
        
        let targetMonth = getNextMonth()
        if hasAnimation {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                currentMonth = targetMonth
            }
            // Reset direction sau animation
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                animationDirection = .none
            }
        } else {
            currentMonth = targetMonth
            animationDirection = .none
        }
    }
}

#Preview {
    CalendarView(onSelectedDateChanged: { _ in }, onClose: {})
}
