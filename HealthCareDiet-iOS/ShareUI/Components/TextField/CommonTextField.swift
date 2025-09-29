//
//  CommonTextField.swift
//  HealthCareDiet
//

import SwiftUI

struct CommonTextField: View {
    
    @Binding var text: String
    @Binding var errorMsg: String?
    
    let placeholder: String
    let title: String?
    let isSecure: Bool?
    var keyboardType: UIKeyboardType
    
    init(text: Binding<String>,
         errorMsg: Binding<String?> = .constant(nil),
         placeholder: String,
         title: String? = nil,
         isSecure: Bool? = false,
         keyboardType: UIKeyboardType  = .default) {
        self._text = Binding(projectedValue: text)
        self._errorMsg = Binding(projectedValue: errorMsg)
        self.placeholder = placeholder
        self.title = title
        self.isSecure = isSecure
        self.keyboardType = keyboardType
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            if let title = title {
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Asset.Colors.color454855.swiftUIColor)
                    .padding(.bottom, 4)
            }
            if isSecure == true {
                SecureField("", text: $text, prompt: textPlaceHolderContent)
                    .background(.white)
                    .cornerRadius(12)
                    .frame(height: 48)
                    .padding(.horizontal, 12)
                    .keyboardType(keyboardType)
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Asset.Colors.colorD0D0D0.swiftUIColor,
                                    lineWidth: 1)
                    }
            } else {
                TextField("", text: $text, prompt: textPlaceHolderContent)
                    .background(.white)
                    .cornerRadius(12)
                    .frame(height: 48)
                    .padding(.horizontal, 12)
                    .keyboardType(keyboardType)
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Asset.Colors.colorD0D0D0.swiftUIColor,
                                    lineWidth: 1)
                    }
            }
            
            if let errorMsg = errorMsg {
                Text(errorMsg)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(Asset.Colors.colorFF0000.swiftUIColor)
            }
        }
        .animation(errorMsg == nil ? .default : .none, value: errorMsg)
    }
    
    var textPlaceHolderContent: Text {
        Text(placeholder).foregroundColor(Asset.Colors.color8E8E8E.swiftUIColor)
            .font(.system(size: 14, weight: .medium))
    }
}

#Preview {
    CommonTextField(
        text: .constant("Andrew"),
        errorMsg: .constant("Error message"),
        placeholder: "Enter your name",
        title: "Title"
    )
}
