//
//  AlertDialog.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI

struct AlertDialog: View {
    let message: String
    let titleButton: String
    @Binding var isPresented: Bool
    
    init(
        message: String,
        titleButton: String,
        isPresented: Binding<Bool>
    ) {
        self.message = message
        self.titleButton = titleButton
        self._isPresented = isPresented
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
                CommonButton(titleButton, style: .primary) {
                    withAnimation {
                        isPresented = false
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
        .animation(.easeInOut(duration: 0.3), value: isPresented)
    }
}

struct AlertViewModifier: ViewModifier {
    @Binding var alertModel: AlertModel?
    
    func body(content: Content) -> some View {
        ZStack {
            content
            
            if let alert = alertModel {
                AlertDialog(
                    message: alert.message ?? "",
                    titleButton: alert.confirmText ?? "",
                    isPresented: Binding(
                        get: { alert.message != nil },
                        set: {
                            if !$0 {
                                alertModel?.onConfirm?()
                                alertModel = nil
                            }
                        }
                    )
                )
            }
        }
    }
}

extension View {
    func alertDialog(alert: Binding<AlertModel?>) -> some View {
        modifier(AlertViewModifier(alertModel: alert))
    }
}

#Preview {
    VStack(spacing: 20) {
        Text("Content")
            .alertDialog(alert: .constant(AlertModel(title: "title", message: "Message")))
    }
}
