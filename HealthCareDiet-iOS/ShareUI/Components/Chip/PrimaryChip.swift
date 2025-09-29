//
//  CustomButton.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 22/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI

struct PrimaryChip<Label: View>: View {
    
    let action: () -> Void
    @Binding var isSelected: Bool
    
    var height: CGFloat?
    var font: SwiftUI.Font?
    var textColor: Color?
    var bgColor: Color?
    var borderColor: Color?
    var cornerRadius: CGFloat?
    var type: PrimaryChipType
    let label: Label
    
    init(isSelected: Binding<Bool>,
         height: CGFloat? = nil,
         font: SwiftUI.Font? = nil,
         textColor: Color? = nil,
         bgColor: Color? = nil,
         borderColor: Color? = nil,
         cornerRadius: CGFloat? = nil,
         type: PrimaryChipType,
         action: @escaping () -> Void,
         @ViewBuilder label: () -> Label) {
        
        self.action = action
        self._isSelected = isSelected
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
        Button(action: {
            isSelected.toggle()
            action()
        }, label: {
            label
        })
        .buttonStyle(PrimaryChipStyle(
            isSelected: isSelected,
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
        PrimaryChip(isSelected: .constant(true), height: 48, type: .primary, action: {
            print("Custom button tapped")
        }, label: {
            HStack(spacing: 10) {
                Image(systemName: "envelope.fill")
                Text("레이블")
                Text("99")
                    .foregroundStyle(Asset.Colors.colorF58232.swiftUIColor)
            }.padding(.horizontal, 12)
        })
    }
    .padding()
}
