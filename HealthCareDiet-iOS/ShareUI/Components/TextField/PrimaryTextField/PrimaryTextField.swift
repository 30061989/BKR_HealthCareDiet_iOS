//
//  PrimaryTextField.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 23/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct PrimaryTextField<Trailling: View>: View {
    @Binding var text: String
    @Binding var errorText: String?
    @State var textLength: Int = 0
    
    var noteText: String?
    let placeholder: String
    let title: String?
    let isSecure: Bool
    let isRequired: Bool
    let isEditting: Bool
    let maxLength: Int
    
    let traillingView: Trailling
    let traillingPadding: CGFloat
    
    var keyboardType: UIKeyboardType
    let type: PrimaryTextFieldType
    
    init(text: Binding<String>,
         errorText: Binding<String?> = .constant(nil),
         noteText: String? = nil,
         placeholder: String,
         title: String? = nil,
         isSecure: Bool = false,
         isRequired: Bool = false,
         isEditting: Bool = false,
         maxLength: Int = 0,
         type: PrimaryTextFieldType = .primary,
         keyboardType: UIKeyboardType  = .default,
         traillingPadding: CGFloat = 12,
         @ViewBuilder traillingView: () -> Trailling) {
        self._text = Binding(projectedValue: text)
        self.noteText = noteText
        self._errorText = errorText
        self.placeholder = placeholder
        self.title = title
        self.isRequired = isRequired
        self.isSecure = isSecure
        self.keyboardType = keyboardType
        self.type = type
        self.isEditting = isEditting
        self.maxLength = maxLength
        self.traillingPadding = traillingPadding
        self.traillingView = traillingView()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            if title != nil {
                titleView
            }
            if isSecure == true {
                passwordTextField
            } else {
                normalTextField
            }
            infoView
        }
        .animation(noteText != nil ? .default : .none, value: noteText)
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
            } else if let noteText = noteText, (!isEditting && text.isEmpty) || (isEditting && !text.isEmpty) {
                Text(noteText)
                    .font(FontFamily.Pretendard.medium.swiftUIFont(size: 12))
                    .foregroundStyle(Asset.Colors.color8E8E8E.swiftUIColor)
            }
            Spacer()
            if maxLength > 0 && ((!text.isEmpty && isEditting) || errorText != nil) {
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
    
    private var normalTextField: some View {
        TextField("", text: $text, prompt: textPlaceHolderContent)
            .keyboardType(keyboardType)
            .textFieldStyle(PrimaryTextFieldStyle(
                isEditing: isEditting,
                isError: errorText != nil,
                padding: EdgeInsets(top: 0, leading: 12, bottom: 0, trailing: hasTraillingView ? traillingPadding : 12),
                type: type)
            )
            .overlay(alignment: .trailing) {
                traillingView
                    .padding(.horizontal, 12)
            }.onChange(of: text) { newValue in
                if maxLength > 0 && newValue.count > maxLength {
                    text = String(newValue.prefix(maxLength))
                }
            }
    }
    
    private var passwordTextField: some View {
        SecureField("", text: $text, prompt: textPlaceHolderContent)
            .keyboardType(keyboardType)
            .textFieldStyle(PrimaryTextFieldStyle(
                isEditing: isEditting,
                isError: errorText != nil,
                padding: EdgeInsets(top: 0, leading: 12, bottom: 0, trailing: hasTraillingView ? traillingPadding : 12),
                type: type)
            ).overlay(alignment: .trailing) {
                traillingView
                    .padding(.horizontal, 12)
            }
    }
    
    private var hasTraillingView: Bool {
        return !(traillingView is EmptyView)
    }
    
    private var textPlaceHolderContent: Text {
        Text(placeholder)
            .foregroundColor(Asset.Colors.color6D6E71.swiftUIColor)
            .font(FontFamily.Pretendard.medium.swiftUIFont(size: 14))
    }
}

extension PrimaryTextField where Trailling == EmptyView {
    init(text: Binding<String>,
         errorText: Binding<String?> = .constant(nil),
         noteText: String? = nil,
         placeholder: String,
         title: String? = nil,
         isSecure: Bool = false,
         isEditting: Bool = false,
         maxLength: Int = 0,
         type: PrimaryTextFieldType = .primary,
         keyboardType: UIKeyboardType  = .default) {
        
        self.init(text: text,
                  errorText: errorText,
                  noteText: noteText,
                  placeholder: placeholder,
                  title: title,
                  isSecure: isSecure,
                  isEditting: isEditting,
                  maxLength: maxLength, type: type,
                  keyboardType: keyboardType) {
            EmptyView()
        }
    }
}

#Preview {
    VStack {
        PrimaryTextField(
            text: .constant("12312"),
            noteText: "Please input your name",
            placeholder: "Enter your name",
            title: "Title",
            isEditting: true
        )
        .disabled(false)
        
        PrimaryTextField(
            text: .constant("Andrew"),
            noteText: "Please input your name",
            placeholder: "Enter your name",
            title: "Title",
            isEditting: true,
            traillingPadding: 41,
            traillingView: {
                Button(action: {}, label: { Asset.Icons.icClear.swiftUIImage })
            }
        )
        .disabled(false)
        
        PrimaryTextField(
            text: .constant("Andrew"),
            placeholder: "Enter your name",
            title: "Title",
            isEditting: false
        )
        .disabled(true)
        
        PrimaryTextField(
            text: .constant(""),
            placeholder: "Enter your name",
            title: "Title",
            isEditting: false
        )
    }
}
