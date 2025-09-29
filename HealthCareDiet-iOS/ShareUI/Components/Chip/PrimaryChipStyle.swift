//
//  CustomButtonStyle.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 22/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct PrimaryChipStyle: ButtonStyle {
    
    var isSelected: Bool
    var height: CGFloat?
    var font: SwiftUI.Font?
    var textColor: Color?
    var bgColor: Color?
    var borderColor: Color?
    var cornerRadius: CGFloat?
    var type: PrimaryChipType
    
    init(isSelected: Bool = false,
         height: CGFloat? = nil,
         font: SwiftUI.Font? = nil,
         textColor: Color? = nil,
         bgColor: Color? = nil,
         borderColor: Color? = nil,
         cornerRadius: CGFloat? = nil,
         type: PrimaryChipType) {
        self.height = height
        self.font = font
        self.textColor = textColor
        self.bgColor = bgColor
        self.borderColor = borderColor
        self.cornerRadius = cornerRadius
        self.type = type
        self.isSelected = isSelected
    }
    
    private func currentBackgroundColor(isPressed: Bool) -> Color {
        if !isSelected {
            return type.backgroundUnSelectColor
        } else if isPressed {
            return type.backgroundPressColor
        } else {
            return bgColor ?? type.backgroundColor
        }
    }
    
    private func currentTextColor(isPressed: Bool) -> Color {
        if !isSelected {
            return type.textUnSelectColor
        } else if isPressed {
            return type.textPressColor.opacity(0.72)
        } else {
            return textColor ?? type.textColor
        }
    }
    
    private func currentBorderColor(isPressed: Bool) -> Color {
        if !isSelected {
            return type.borderUnSelectColor
        } else if isPressed {
            return type.borderPressColor
        } else {
            return borderColor ?? type.borderColor
        }
    }
    
    private func currentFont(isPressed: Bool) -> SwiftUI.Font {
        if !isSelected {
            return type.fontUnSelect
        } else if isPressed {
            return type.fontPress
        } else {
            return font ?? type.font
        }
    }
    
    func makeBody(configuration: Configuration) -> some View {
        let isPressed = configuration.isPressed
        configuration.label
            .font(currentFont(isPressed: isPressed))
            .foregroundColor(currentTextColor(isPressed: isPressed))
            .frame(height: height)
            .background(currentBackgroundColor(isPressed: isPressed))
            .cornerRadius(cornerRadius ?? type.cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius ?? type.cornerRadius)
                    .stroke(currentBorderColor(isPressed: isPressed), lineWidth: 0.5)
            )
            .scaleEffect(isPressed ? 0.98 : 1.0)
            .animation(.easeOut(duration: 0.2), value: isPressed)
    }
}

enum PrimaryChipType {
    case primary
    
    var backgroundColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.color000000.swiftUIColor
        }
    }
    
    var backgroundPressColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorF7F7F7.swiftUIColor
        }
    }
    
    var backgroundUnSelectColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        }
    }
    
    var textColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        }
    }
    
    var textPressColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.color37383B.swiftUIColor
        }
    }
    
    var textUnSelectColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.color37383B.swiftUIColor
        }
    }
    
    var borderColor: Color {
        switch self {
        case .primary:
            return .clear
        }
    }
    
    var borderPressColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorD0D0D0.swiftUIColor
        }
    }
    
    var borderUnSelectColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorD0D0D0.swiftUIColor
        }
    }
    
    var height: CGFloat { return 48.0 }
    var cornerRadius: CGFloat { return 12.0 }
    
    var font: SwiftUI.Font {
        switch self {
        case .primary:
            return FontFamily.Pretendard.bold.swiftUIFont(size: 14.0)
        }
    }
    
    var fontPress: SwiftUI.Font {
        switch self {
        case .primary:
            return FontFamily.Pretendard.medium.swiftUIFont(size: 14.0)
        }
    }
    
    var fontUnSelect: SwiftUI.Font {
        switch self {
        case .primary:
            return FontFamily.Pretendard.medium.swiftUIFont(size: 14.0)
        }
    }
}
