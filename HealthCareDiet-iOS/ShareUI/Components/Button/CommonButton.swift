import SwiftUI

struct CommonButton: View {
    let title: String
    let action: (() -> Void)?
    let style: CommonButtonStyle
    @Binding var isLoading: Bool

    init(_ title: String,
         style: CommonButtonStyle = .primary,
         isLoading: Binding<Bool> = .constant(false),
         action: (() -> Void)? = nil) {
        self.title = title
        self.style = style
        self.action = action
        self._isLoading = isLoading
    }
    
    var body: some View {
        ZStack(alignment: .center) {
            Button(action: {
                action?()
            }, label: {
                Text(isLoading ? "" : title)
                    .font(FontFamily.Pretendard.bold.swiftUIFont(size: 14))
                    .foregroundColor(style.textColor)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(style.backgroundColor)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(style.borderColor, lineWidth: 0.5)
                    )
            })
            if isLoading == true {
                CommonLoading()
            }
        }
    }
}

enum CommonButtonStyle {
    case primary
    case secondary
    
    var backgroundColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorF58232.swiftUIColor
        case .secondary:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        }
    }
    
    var textColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        case .secondary:
            return Asset.Colors.color37383B.swiftUIColor
        }
    }
    
    var borderColor: Color {
        switch self {
        case .primary:
            return .clear
        case .secondary:
            return Asset.Colors.color8E8E8E.swiftUIColor
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        CommonButton("Primary Button") {
            print("Primary tapped")
        }
        
        CommonButton("Secondary Button", style: .secondary) {
            print("Secondary tapped")
        }
    }
    .padding()
}
