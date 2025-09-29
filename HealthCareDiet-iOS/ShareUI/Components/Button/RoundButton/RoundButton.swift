//
//  CustomButton.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 22/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI

struct RoundButton<Label: View>: View {
    
    var height: CGFloat?
    var font: SwiftUI.Font?
    var textColor: Color?
    var bgColor: Color?
    var borderColor: Color?
    var cornerRadius: CGFloat?
    var type: RoundButtonType
    
    let action: () -> Void
    let label: Label
    
    init(
        height: CGFloat? = nil,
        font: SwiftUI.Font? = nil,
        textColor: Color? = nil,
        bgColor: Color? = nil,
        borderColor: Color? = nil,
        cornerRadius: CGFloat? = nil,
        type: RoundButtonType,
        action: @escaping () -> Void,
        @ViewBuilder label: () -> Label) {
            
            self.action = action
            self.height = height
            self.font = font
            self.textColor = textColor
            self.bgColor = bgColor
            self.borderColor = borderColor
            self.cornerRadius = cornerRadius
            self.type = type
            self.label = label()
        }
    
    var body: some View {
        Button(action: action) {
            label
        }
        .buttonStyle(RoundButtonStyle(
            height: height ?? type.height,
            font: font ?? type.font,
            textColor: textColor ?? type.textColor,
            bgColor: bgColor ?? type.backgroundColor,
            borderColor: borderColor ?? type.borderColor,
            cornerRadius: cornerRadius ?? type.cornerRadius,
            type: type)
        )
    }
}

#Preview {
    VStack(spacing: 20) {
        RoundButton(height: 36, type: .primary, action: {
            print("Custom button tapped")
        }, label: {
            HStack(spacing: 10) {
                Image(systemName: "envelope.fill")
                Text("Login with Email")
            }.padding(.horizontal, 12)
        })
    }
    .padding()
}
