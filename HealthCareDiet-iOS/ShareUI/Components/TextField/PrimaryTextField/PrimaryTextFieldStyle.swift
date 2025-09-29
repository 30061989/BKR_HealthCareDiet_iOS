//
//  PrimaryTextField.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 23/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct PrimaryTextFieldStyle: TextFieldStyle {
    @Environment(\.isEnabled) private var isEnabled
    var isEditing: Bool
    var isError: Bool = false
    var padding: EdgeInsets = EdgeInsets(top: 0, leading: 12, bottom: 0, trailing: 12)
    var type: PrimaryTextFieldType
    
    private func currentBackgroundColor() -> Color {
        if !isEnabled {
            return type.backgroundDisableColor
        } else if isEditing {
            return type.backgroundTypingColor
        } else {
            return type.backgroundColor
        }
    }
    
    private func currentBorderColor() -> Color {
        if !isEnabled {
            return type.borderDisableColor
        } else if isError {
            return type.borderErrorColor
        } else if isEditing {
            return type.borderTypingColor
        } else {
            return type.borderColor
        }
    }
    
    private func currentTextColor() -> Color {
        if !isEnabled {
            return type.textDisableColor
        } else if isEditing {
            return type.textTypingColor
        } else {
            return type.textColor
        }
    }
    
    // swiftlint:disable:next identifier_name
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding(padding)
            .tint(currentTextColor())
            .frame(height: type.height)
            .foregroundStyle(currentTextColor())
            .background(currentBackgroundColor())
            .cornerRadius(type.cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: type.cornerRadius)
                    .stroke(currentBorderColor(), lineWidth: 1)
            )
    }
}

enum PrimaryTextFieldType {
    case primary
    
    var backgroundColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        }
    }
    
    var backgroundTypingColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        }
    }
    
    var backgroundDisableColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorF7F7F7.swiftUIColor
        }
    }
    
    var textColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.color101116.swiftUIColor
        }
    }
    
    var textTypingColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.color101116.swiftUIColor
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
            return Asset.Colors.colorD0D0D0.swiftUIColor
        }
    }
    
    var borderTypingColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.color37383B.swiftUIColor
        }
    }
    
    var borderDisableColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorD0D0D0.swiftUIColor
        }
    }
    
    var borderErrorColor: Color {
        switch self {
        case .primary:
            return Asset.Colors.colorF44120.swiftUIColor
        }
    }
    
    var height: CGFloat { return 48.0 }
    var cornerRadius: CGFloat { return 12.0 }
    
    var font: SwiftUI.Font {
        switch self {
        case .primary:
            return FontFamily.Pretendard.medium.swiftUIFont(size: 14.0)
        }
    }
}
