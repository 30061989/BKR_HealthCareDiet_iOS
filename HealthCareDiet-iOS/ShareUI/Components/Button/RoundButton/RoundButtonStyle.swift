//
//  CustomButtonStyle.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 22/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct RoundButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    
    var height: CGFloat?
    var font: SwiftUI.Font?
    var textColor: Color?
    var bgColor: Color?
    var borderColor: Color?
    var cornerRadius: CGFloat?
    var type: RoundButtonType
    
    init(height: CGFloat? = nil,
         font: SwiftUI.Font? = nil,
         textColor: Color? = nil,
         bgColor: Color? = nil,
         borderColor: Color? = nil,
         cornerRadius: CGFloat? = nil,
         type: RoundButtonType) {
        self.height = height
        self.font = font
        self.textColor = textColor
        self.bgColor = bgColor
        self.borderColor = borderColor
        self.cornerRadius = cornerRadius
        self.type = type
    }
    
    private func currentBackgroundColor(isPressed: Bool) -> Color {
        if !isEnabled {
            return type.backgroundDisableColor
        } else if isPressed {
            return type.backgroundPressColor
        } else {
            return bgColor ?? type.backgroundColor
        }
    }
    
    private func currentTextColor(isPressed: Bool) -> Color {
        if !isEnabled {
            return type.textDisableColor
        } else if isPressed {
            return type.textPressColor.opacity(0.72)
        } else {
            return textColor ?? type.textColor
        }
    }
    
    private func currentBorderColor(isPressed: Bool) -> Color {
        if !isEnabled {
            return type.borderDisableColor
        } else if isPressed {
            return type.borderPressColor
        } else {
            return borderColor ?? type.borderColor
        }
    }
    
    func makeBody(configuration: Configuration) -> some View {
        let isPressed = configuration.isPressed
        configuration.label
            .font(font)
            .foregroundColor(currentTextColor(isPressed: isPressed))
            .frame(height: height)
            .background(currentBackgroundColor(isPressed: isPressed))
            .cornerRadius(cornerRadius ?? type.cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius ?? type.cornerRadius)
                    .stroke(currentBorderColor(isPressed: isPressed), lineWidth: 0.5)
            )
            .scaleEffect(isPressed ? 0.98 : 1.0)
            .animation(.easeOut(duration: 0.2), value: isPressed || isEnabled)
    }
}

enum RoundButtonType {
    case primary
    
    var backgroundColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        }
    }
    
    var backgroundPressColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorDFDFDF.swiftUIColor
        }
    }
    
    var backgroundDisableColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorF3F4F7.swiftUIColor
        }
    }
    
    var textColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.color37383B.swiftUIColor
        }
    }
    
    var textPressColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.color37383B.swiftUIColor
        }
    }
    
    var textDisableColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.color8E8E8E.swiftUIColor
        }
    }
    
    var borderColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.color8E8E8E.swiftUIColor
        }
    }
    
    var borderPressColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorD0D0D0.swiftUIColor
        }
    }
    
    var borderDisableColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorC5C8D3.swiftUIColor
        }
    }
    
    var height: CGFloat { return 26 }
    var cornerRadius: CGFloat { return 12.0 }
    
    var font: SwiftUI.Font {
        switch self {
        case .primary:
            return FontFamily.Pretendard.medium.swiftUIFont(size: 14.0)
        }
    }
}
