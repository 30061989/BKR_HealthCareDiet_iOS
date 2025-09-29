//
//  ConfirmDialog.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 19/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI

struct ConfirmDialog: View {
    let message: String
    let cancelText: String
    let confirmText: String
    @Binding var isConfirmed: Bool
    @Binding var isCancel: Bool
    
    init(
        message: String,
        cancelText: String,
        confirmText: String,
        isConfirmed: Binding<Bool>,
        isCancel: Binding<Bool>
    ) {
        self.message = message
        self.cancelText = cancelText
        self.confirmText = confirmText
        self._isConfirmed = isConfirmed
        self._isCancel = isCancel
    }
    
    var body: some View {
        ZStack {
            Asset.Colors.color000000.swiftUIColor
                .opacity(0.3)
                .edgesIgnoringSafeArea(.all)
            VStack(spacing: 20) {
                Text(message)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(Asset.Colors.color101116.swiftUIColor)
                    .multilineTextAlignment(.center)
                HStack(spacing: 8) {
                    CommonButton(cancelText, style: .secondary) {
                        withAnimation {
                            isCancel = false
                        }
                    }
                    CommonButton(confirmText, style: .primary) {
                        withAnimation {
                            isConfirmed = false
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
            .background(Asset.Colors.colorFFFFFF.swiftUIColor)
            .cornerRadius(16)
            .shadow(radius: 14)
            .padding(.horizontal, 30)
        }
        .transition(.identity)
        .animation(.easeInOut(duration: 0.3), value: isConfirmed)
        .animation(.easeInOut(duration: 0.3), value: isCancel)
    }
}

struct ConfirmViewModifier: ViewModifier {
    @Binding var confirmModel: ConfirmModel?
    
    func body(content: Content) -> some View {
        ZStack {
            content
            
            if let confirm = confirmModel {
                ConfirmDialog(
                    message: confirm.message ?? "",
                    cancelText: confirm.cancelText ?? "",
                    confirmText: confirm.confirmText ?? "",
                    isConfirmed: Binding(
                        get: { confirm.message != nil },
                        set: {
                            if !$0 {
                                confirmModel?.onConfirm?()
                                confirmModel = nil
                            }
                        }
                    ),
                    isCancel: Binding(
                        get: { confirm.message != nil },
                        set: {
                            if !$0 {
                                confirmModel = nil
                            }
                        }
                    )
                )
            }
        }
    }
}

extension View {
    func confirmDialog(confirm: Binding<ConfirmModel?>) -> some View {
        modifier(ConfirmViewModifier(confirmModel: confirm))
    }
}

#Preview {
    VStack(spacing: 20) {
        Text("Content")
            .confirmDialog(
                confirm: .constant(
                    ConfirmModel(title: "title", message: "Message", cancelText: "Cancel", confirmText: "Confirm")
                )
            )
    }
}
