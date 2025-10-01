//
//  CustomButtonStyle.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 22/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct PrimaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    
    var width: ButtonWidth?
    var height: CGFloat?
    var font: SwiftUI.Font?
    var textColor: Color?
    var bgColor: Color?
    var borderColor: Color?
    var cornerRadius: CGFloat?
    var type: PrimaryButtonType
    
    init(width: ButtonWidth? = nil,
         height: CGFloat? = nil,
         font: SwiftUI.Font? = nil,
         textColor: Color? = nil,
         bgColor: Color? = nil,
         borderColor: Color? = nil,
         cornerRadius: CGFloat? = nil,
         type: PrimaryButtonType) {
        self.width = width
        self.height = height
        self.font = font
        self.textColor = textColor
        self.bgColor = bgColor
        self.borderColor = borderColor
        self.cornerRadius = cornerRadius
        self.type = type
    }
    
    // Helper functions (same as before)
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
            .font(font ?? type.font)
            .foregroundColor(currentTextColor(isPressed: isPressed))
            .frame(height: height)
            .frame(maxWidth: width == .fullWidth ? .infinity : nil)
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

enum PrimaryButtonType {
    case primaryFill
    case primaryLine
    case secondaryLine
    case secondaryFill
    case thirdFill
    var backgroundColor: Color {
        switch self {
        case .primaryFill:
            return Asset.Colors.colorF58232.swiftUIColor
        case .primaryLine:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        case .secondaryLine:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        case .secondaryFill:
            return Asset.Colors.colorFADFAA.swiftUIColor
        case .thirdFill:
            return Asset.Colors.colorC5C4C4.swiftUIColor
        }
    }
    
    var backgroundPressColor: Color {
        switch self {
        case .primaryFill:
            return Asset.Colors.colorC95300.swiftUIColor
        case .primaryLine:
            return Asset.Colors.colorD3D6DE.swiftUIColor
        case .secondaryLine:
            return Asset.Colors.colorD3D6DE.swiftUIColor
        case .secondaryFill:
            return Asset.Colors.colorE6A015.swiftUIColor
        case .thirdFill:
            return Asset.Colors.colorC5C4C4.swiftUIColor
        }
    }
    
    var backgroundDisableColor: Color {
        switch self {
        case .primaryFill:
            return Asset.Colors.colorD0D0D0.swiftUIColor
        case .primaryLine:
            return Asset.Colors.colorF7F7F7.swiftUIColor
        case .secondaryLine:
            return Asset.Colors.colorF7F7F7.swiftUIColor
        case .secondaryFill:
            return Asset.Colors.colorD0D0D0.swiftUIColor
        case .thirdFill:
            return Asset.Colors.colorD0D0D0.swiftUIColor
        }
    }
    
    var textColor: Color {
        switch self {
        case .primaryFill:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        case .primaryLine:
            return Asset.Colors.color37383B.swiftUIColor
        case .secondaryLine:
            return Asset.Colors.color37383B.swiftUIColor
        case .secondaryFill:
            return Asset.Colors.color37383B.swiftUIColor
        case .thirdFill:
            return Asset.Colors.color101116.swiftUIColor
        }
    }
    
    var textPressColor: Color {
        switch self {
        case .primaryFill:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        case .primaryLine:
            return Asset.Colors.color37383B.swiftUIColor
        case .secondaryLine:
            return Asset.Colors.color37383B.swiftUIColor
        case .secondaryFill:
            return Asset.Colors.color37383B.swiftUIColor
        case .thirdFill:
            return Asset.Colors.color37383B.swiftUIColor
        }
    }
    
    var textDisableColor: Color {
        switch self {
        case .primaryFill:
            return Asset.Colors.color6D6E71.swiftUIColor
        case .primaryLine:
            return Asset.Colors.color8E8E8E.swiftUIColor
        case .secondaryLine:
            return Asset.Colors.color8E8E8E.swiftUIColor
        case .secondaryFill:
            return Asset.Colors.color6D6E71.swiftUIColor
        case .thirdFill:
            return .clear
        }
    }
    
    var borderColor: Color {
        switch self {
        case .primaryFill:
            return .clear
        case .primaryLine:
            return Asset.Colors.color8E8E8E.swiftUIColor
        case .secondaryLine:
            return Asset.Colors.color343434.swiftUIColor
        case .secondaryFill:
            return .clear
        case .thirdFill:
            return .clear
        }
    }
    
    var borderPressColor: Color {
        switch self {
        case .primaryFill:
            return .clear
        case .primaryLine:
            return Asset.Colors.colorC5C4C4.swiftUIColor
        case .secondaryLine:
            return Asset.Colors.colorC5C4C4.swiftUIColor
        case .secondaryFill:
            return .clear
        case .thirdFill:
            return .clear
        }
    }
    
    var borderDisableColor: Color {
        switch self {
        case .primaryFill:
            return .clear
        case .primaryLine:
            return Asset.Colors.colorEAEAEA.swiftUIColor
        case .secondaryLine:
            return Asset.Colors.colorEAEAEA.swiftUIColor
        case .secondaryFill:
            return .clear
        case .thirdFill:
            return .clear
        }
    }
    
    var height: CGFloat { return 48.0 }
    var cornerRadius: CGFloat { return 12.0 }
    
    var font: SwiftUI.Font {
        switch self {
        case .primaryFill:
            return FontFamily.Pretendard.bold.swiftUIFont(size: 14.0)
            
        case .primaryLine,
                .secondaryLine,
                .secondaryFill, .thirdFill:
            return FontFamily.Pretendard.semiBold.swiftUIFont(size: 14.0)
        }
    }
    
    var loadingType: CommonLoadingType {
        switch self {
        case .primaryFill:
            return CommonLoadingType.white
        case .primaryLine:
            return CommonLoadingType.black
        case .secondaryLine:
            return CommonLoadingType.black
        case .secondaryFill:
            return CommonLoadingType.white
        case .thirdFill:
            return CommonLoadingType.white
        }
    }
}

enum ButtonWidth: Equatable {
    case auto
    case fixed(CGFloat)
    case fullWidth
    case compact
    case custom(min: CGFloat?, max: CGFloat?)
    
    var value: CGFloat? {
        switch self {
        case .auto, .compact:
            return nil
        case .fixed(let width):
            return width
        case .fullWidth:
            return nil
        case .custom(let min, _):
            return min
        }
    }
    
    var maxWidth: CGFloat? {
        switch self {
        case .auto:
            return nil
        case .fixed:
            return nil
        case .fullWidth:
            return .infinity
        case .compact:
            return 200 
        case .custom(_, let max):
            return max
        }
    }
}
