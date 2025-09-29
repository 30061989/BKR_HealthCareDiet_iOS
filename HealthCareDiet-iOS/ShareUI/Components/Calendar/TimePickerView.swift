import SwiftUI

struct TimePickerView: View {
    @State private var selectHour: Int = 1
    @State private var selectMinute: Int = 0
    @State private var selectAMPM: String = "AM"
    @State private var contentHeight: CGFloat = 0
    
    private var selectedTime: Date = Date()
    private let hours = Array(1...12)
    private let minutes = Array(0...59)
    private let ampm = ["AM", "PM"]
    
    var onClose: () -> Void
    var onSelectedTimeChanged: (Date) -> Void
    
    private let calendar: Calendar = {
        var cal = Calendar.current
        cal.timeZone = TimeZone.current
        return cal
    }()
    
    init(onSelectedTimeChanged: @escaping (Date) -> Void,
         onClose: @escaping () -> Void,
         selectedTime: Date ) {
        self.onSelectedTimeChanged = onSelectedTimeChanged
        self.onClose = onClose
        self.selectedTime = selectedTime
    }
    
    var body: some View {
        VStack {
            VStack {
                navigationBarView
                HStack(spacing: 0) {
                    customView(0...12, $selectHour)
                    customView(0...59, $selectMinute)
                    amPMView
                }
                .background {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Asset.Colors.color2F3F5F.swiftUIColor.opacity(0.16))
                        .frame(height: 40)
                }
                PrimaryButton(Localizable.ok, type: .primaryFill) {
                    let calendar = Calendar.current
                    let updatedDate = calendar.date(bySetting: .hour,
                                                    value: selectAMPM == "AM" ? selectHour : selectHour + 12,
                                                    of: selectedTime) ?? Date()
                    let finalDate = calendar.date(bySetting: .minute,
                                                  value: selectMinute,
                                                  of: updatedDate) ?? Date()
                    onSelectedTimeChanged(finalDate)
                }
                .fullWidth()
                .padding(.horizontal, 20)
                .padding(.vertical, 21)
            }
            .measureHeight()
        }
        .onPreferenceChange(ContentHeightKey.self) { newHeight in
            if newHeight > 0 {
                self.contentHeight = newHeight
            }
        }
        .presentationDetents([.height(contentHeight)])
        .setPresentationCornerRadius(24)
        .task {
            do {
                try await Task.sleep(for: .seconds(0.1))
                updateTimeComponents()
            } catch {}
        }
    }
    
    private func updateTimeComponents() {
        let hour = calendar.component(.hour, from: selectedTime)
        let minute = calendar.component(.minute, from: selectedTime)
        
        withAnimation {
            selectHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour)
            selectAMPM = hour >= 12 ? ampm[1] : ampm[0]
            selectMinute = minute
        }
    }
    
    private var amPMView: some View {
        PickerViewWithoutIndicator(selection: $selectAMPM) {
            ForEach(ampm, id: \.self) { value in
                Text(value)
                    .font(FontFamily.Pretendard.bold.swiftUIFont(size: 18))
                    .tag(ampm.firstIndex(of: value) ?? 0)
            }
        }.frame(width: 96, height: 180)
    }
    
    @ViewBuilder
    private func customView(_ range: ClosedRange<Int>, _ selection: Binding<Int>) -> some View {
        PickerViewWithoutIndicator(selection: selection) {
            ForEach(range, id: \.self) { value in
                Text(String(format: "%02d", value))
                    .font(FontFamily.Pretendard.bold.swiftUIFont(size: 18))
                    .tag(value)
            }
        }.frame(width: 96, height: 180)
    }
    
    private var navigationBarView: some View {
        HStack {
            Text(Localizable.timeOfOperation)
                .font(FontFamily.Pretendard.semiBold.swiftUIFont(size: 18))
                .foregroundStyle(Asset.Colors.color101116.swiftUIColor)
            Spacer()
            Button(action: onClose, label: {
                Asset.Icons.icClose.swiftUIImage
                    .resizable()
                    .frame(width: 18, height: 18)
            })
            .padding(.trailing, 3)
        }
        .padding(EdgeInsets(top: 24, leading: 24, bottom: 16, trailing: 24))
    }
}

#Preview {
    TimePickerView(onSelectedTimeChanged: { _ in }, onClose: {}, selectedTime: Date())
}
