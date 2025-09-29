//
//  PrimaryTextAreaStyle.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 24/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

enum PrimaryTextAreaType {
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
