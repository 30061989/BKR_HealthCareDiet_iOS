//
//  Untitled.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 24/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct PrimaryTextArea: View {
    @Environment(\.isEnabled) private var isEnabled
    @Binding var text: String
    @Binding var errorText: String?
    @State var textLength: Int = 0
    
    let placeholder: String
    let title: String?
    let isRequired: Bool
    let isEditing: Bool
    let maxLength: Int
    
    var keyboardType: UIKeyboardType
    let type: PrimaryTextAreaType
    
    init(text: Binding<String>,
         errorText: Binding<String?> = .constant(nil),
         placeholder: String,
         title: String? = nil,
         isSecure: Bool = false,
         isRequired: Bool = false,
         isEditing: Bool = false,
         maxLength: Int = 0,
         type: PrimaryTextAreaType = .primary,
         keyboardType: UIKeyboardType  = .default) {
        self._text = text
        self._errorText = errorText
        self.placeholder = placeholder
        self.title = title
        self.isRequired = isRequired
        self.keyboardType = keyboardType
        self.type = type
        self.isEditing = isEditing
        self.maxLength = maxLength
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            if title != nil {
                titleView
            }
            normalTextArea
            infoView
        }
        .animation(!text.isEmpty && maxLength > 0 ? .default : .none, value: text)
        .onChange(of: text) { newValue in
            textLength = newValue.count
        }
    }
    
    private var infoView: some View {
        HStack(spacing: 0) {
            if let errorText = errorText {
                Text(errorText)
                    .font(FontFamily.Pretendard.medium.swiftUIFont(size: 12))
                    .foregroundStyle(Asset.Colors.colorF44120.swiftUIColor)
            }
            Spacer()
            if maxLength > 0 && ((!text.isEmpty && isEditing) || errorText != nil) {
                Text("\(textLength)")
                    .font(FontFamily.Pretendard.bold.swiftUIFont(size: 12))
                    .foregroundStyle(errorText != nil ?
                                     Asset.Colors.colorF44120.swiftUIColor :
                                        Asset.Colors.color101116.swiftUIColor)
                Text(" / \(maxLength)\(Localizable.characters)")
                    .font(FontFamily.Pretendard.medium.swiftUIFont(size: 12))
                    .foregroundStyle(Asset.Colors.color8E8E8E.swiftUIColor)
            }
        }
    }
    
    private var titleView: some View {
        HStack(alignment: .center, spacing: 2) {
            Text(title ?? "")
                .font(FontFamily.Pretendard.medium.swiftUIFont(size: 14))
                .foregroundStyle(Asset.Colors.color37383B.swiftUIColor)
            if isRequired {
                Text("*")
                    .font(FontFamily.Pretendard.bold.swiftUIFont(size: 14))
                    .foregroundStyle(Asset.Colors.colorF58232.swiftUIColor)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.bottom, 4)
    }
    
    private var normalTextArea: some View {
        ZStack(alignment: .topLeading) {
            TextEditor(text: $text)
                .padding(.horizontal, 14)
                .frame(height: 150)
                .cornerRadius(type.cornerRadius)
                .foregroundStyle(currentTextColor())
                .tint(currentTextColor())
                .backgroundStyle(.clear)
                .onChange(of: text) { newValue in
                    if maxLength > 0 && newValue.count > maxLength {
                        text = String(newValue.prefix(maxLength))
                    }
                }
            if text.isEmpty {
                placeholderView
            }
            if !text.isEmpty {
                clearButton
            }
        }
        .backgroundStyle(currentBackgroundColor())
        .overlay {
            RoundedRectangle(cornerRadius: type.cornerRadius)
                .stroke(currentBorderColor(), lineWidth: 1)
        }
    }
    
    private var placeholderView: some View {
        Text(placeholder)
            .font(FontFamily.Pretendard.medium.swiftUIFont(size: 16))
            .foregroundColor(Asset.Colors.color6D6E71.swiftUIColor)
            .padding(.vertical, 12)
            .padding(.horizontal, 16)
    }
    
    private var clearButton: some View {
        VStack {
            Spacer()
            HStack {
                Spacer()
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        text = ""
                    }
                }, label: {
                    Asset.Icons.icClear.swiftUIImage
                })
                .padding(.trailing, 12)
                .padding(.bottom, 12)
            }
        }
    }
    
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
        } else if errorText != nil {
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
    
    private var textPlaceHolderContent: Text {
        Text(placeholder)
            .foregroundColor(Asset.Colors.color6D6E71.swiftUIColor)
            .font(FontFamily.Pretendard.medium.swiftUIFont(size: 14))
    }
}

#Preview {
    VStack {
        PrimaryTextArea(
            text: .constant(""),
            errorText: .constant("Error message"),
            placeholder: "Enter your name",
            title: "Title",
            isEditing: true,
            maxLength: 12
        )
        .disabled(false)
    }
}
