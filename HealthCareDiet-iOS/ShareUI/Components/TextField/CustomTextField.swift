//
//  CustomTextField.swift
//  HealthCareDiet
//
//  Created by brycen on 27/8/25.
//

import SwiftUI

// MARK: - Base Custom TextField
struct CustomTextField: UIViewRepresentable {
    @Binding var text: String
    let placeholder: String
    let keyboardType: UIKeyboardType
    let textContentType: UITextContentType?
    let isSecure: Bool
    let validator: ((String) -> Bool)?
    let formatter: ((String) -> String)?
    let onEditingChanged: ((Bool) -> Void)?
    let onCommit: (() -> Void)?
    
    init(
        text: Binding<String>,
        placeholder: String,
        keyboardType: UIKeyboardType = .default,
        textContentType: UITextContentType? = nil,
        isSecure: Bool = false,
        validator: ((String) -> Bool)? = nil,
        formatter: ((String) -> String)? = nil,
        onEditingChanged: ((Bool) -> Void)? = nil,
        onCommit: (() -> Void)? = nil
    ) {
        self._text = text
        self.placeholder = placeholder
        self.keyboardType = keyboardType
        self.textContentType = textContentType
        self.isSecure = isSecure
        self.validator = validator
        self.formatter = formatter
        self.onEditingChanged = onEditingChanged
        self.onCommit = onCommit
    }
    
    func makeUIView(context: Context) -> UITextField {
        let textField = isSecure ? SecureTextField() : UITextField()
        textField.placeholder = placeholder
        textField.keyboardType = keyboardType
        textField.textContentType = textContentType
        textField.borderStyle = .roundedRect
        textField.delegate = context.coordinator
        textField.text = text
        textField.autocorrectionType = .no
        textField.autocapitalizationType = .none
        
        return textField
    }
    
    func updateUIView(_ uiView: UITextField, context: Context) {
        if !context.coordinator.isEditing {
            uiView.text = text
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UITextFieldDelegate {
        let parent: CustomTextField
        var isEditing = false
        
        init(_ parent: CustomTextField) {
            self.parent = parent
        }
        
        func textFieldDidBeginEditing(_ textField: UITextField) {
            isEditing = true
            parent.onEditingChanged?(true)
        }
        
        func textFieldDidEndEditing(_ textField: UITextField) {
            isEditing = false
            parent.onEditingChanged?(false)
            
            if let formatter = parent.formatter {
                let formatted = formatter(textField.text ?? "")
                textField.text = formatted
                parent.text = formatted
            }
        }
        
        func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            textField.resignFirstResponder()
            parent.onCommit?()
            return true
        }
        
        func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            let currentText = textField.text ?? ""
            let newText = (currentText as NSString).replacingCharacters(in: range, with: string)
            
            // Apply validator if provided
            if let validator = parent.validator, !validator(newText) {
                return false
            }
            
            // Update binding
            DispatchQueue.main.async {
                self.parent.text = newText
            }
            
            return true
        }
    }
}

class SecureTextField: UITextField {
    override var isSecureTextEntry: Bool {
        get { return true }
        set { super.isSecureTextEntry = newValue }
    }
}
