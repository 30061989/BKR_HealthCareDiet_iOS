//
//  CustomButton.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 22/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI

struct PrimaryButton<Label: View>: View {
    
    let action: () -> Void
    @Binding var isLoading: Bool
    
    var width: ButtonWidth?
    var height: CGFloat?
    var font: SwiftUI.Font?
    var textColor: Color?
    var bgColor: Color?
    var borderColor: Color?
    var cornerRadius: CGFloat?
    var type: PrimaryButtonType
    let label: Label
    
    init(isLoading: Binding<Bool>,
         width: ButtonWidth? = nil,
         height: CGFloat? = nil,
         font: SwiftUI.Font? = nil,
         textColor: Color? = nil,
         bgColor: Color? = nil,
         borderColor: Color? = nil,
         cornerRadius: CGFloat? = nil,
         type: PrimaryButtonType,
         action: @escaping () -> Void,
         @ViewBuilder label: () -> Label) {
        
        self.action = action
        self._isLoading = isLoading
        self.width = width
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
            ZStack {
                label
                    .opacity(isLoading ? 0 : 1)
                
                if isLoading {
                    CommonLoading(type: type.loadingType)
                }
            }
        }
        .buttonStyle(PrimaryButtonStyle(
            width: width,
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
        PrimaryButton(isLoading: .constant(false), height: 48, type: .primaryFill, action: {
            print("Custom button tapped")
        }, label: {
            HStack(spacing: 10) {
                Image(systemName: "envelope.fill")
                Text("Login with Email")
                Image(systemName: "envelope.fill")
            }.padding(.horizontal, 12)
        })
        
        PrimaryButton(isLoading: .constant(false), type: .primaryLine, action: {
            print("Custom button tapped")
        }, label: {
            HStack(spacing: 10) {
                Image(systemName: "envelope.fill")
                Text("Login with Email")
            }.padding(.horizontal, 12)
        })
        
        PrimaryButton(isLoading: .constant(false), type: .secondaryLine, action: {
            print("Custom button tapped")
        }, label: {
            HStack(spacing: 10) {
                Image(systemName: "envelope.fill")
                Text("Login with Email")
            }.padding(.horizontal, 12)
        })
        
        PrimaryButton(isLoading: .constant(false), type: .secondaryFill, action: {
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

extension PrimaryButton where Label == Text {
    init(_ title: String,
         isLoading: Binding<Bool> = .constant(false),
         width: ButtonWidth? = nil,
         type: PrimaryButtonType,
         action: @escaping () -> Void) {
        
        self.init(isLoading: isLoading, width: width, type: type, action: action) {
            Text(title)
        }
    }
}

extension PrimaryButton {
    func autoWidth() -> PrimaryButton {
        PrimaryButton(
            isLoading: $isLoading,
            width: .auto,
            height: height,
            font: font,
            textColor: textColor,
            bgColor: bgColor,
            borderColor: borderColor,
            cornerRadius: cornerRadius,
            type: type,
            action: action
        ) {
            label
        }
    }
    
    func fixedWidth(_ width: CGFloat) -> PrimaryButton {
        PrimaryButton(
            isLoading: $isLoading,
            width: .fixed(width),
            height: height,
            font: font,
            textColor: textColor,
            bgColor: bgColor,
            borderColor: borderColor,
            cornerRadius: cornerRadius,
            type: type,
            action: action
        ) {
            label
        }
    }
    
    func fullWidth() -> PrimaryButton {
        PrimaryButton(
            isLoading: $isLoading,
            width: .fullWidth,
            height: height,
            font: font,
            textColor: textColor,
            bgColor: bgColor,
            borderColor: borderColor,
            cornerRadius: cornerRadius,
            type: type,
            action: action
        ) {
            label
        }
    }
}
