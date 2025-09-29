//
//  CommonCheckBox.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 5/9/25.
//
import SwiftUI

struct CommonCheckBox: View {
    @Binding var isChecked: Bool
    var title: String?
    
    var body: some View {
        Button(action: {
            withAnimation {
                isChecked.toggle()
            }
        }, label: {
            HStack(spacing: 8) {
                checkMarkView
                titleView
            }
        })
    }
    
    var checkMarkView: some View {
        if isChecked {
            Asset.Icons.icChecked.swiftUIImage
                .frame(width: 20, height: 20)
        } else {
            Asset.Icons.icUnCheck.swiftUIImage
                .frame(width: 20, height: 20)
        }
    }
    
    var titleView: some View {
        Text(title ?? "")
            .foregroundStyle(Asset.Colors.color37383B.swiftUIColor)
            .font(.system(size: 14))
    }
}

#Preview {
    CommonCheckBox(isChecked: .constant(false), title: "Title")
}
