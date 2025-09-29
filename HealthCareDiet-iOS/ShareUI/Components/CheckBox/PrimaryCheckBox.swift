//
//  CustomButton.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 22/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI

enum PrimaryCheckBoxType {
    case large
    case small
    
    var check: Image {
        switch self {
        case .large:
            return Asset.Icons.icChecked.swiftUIImage
        case .small:
            return Asset.Icons.icCheckedSmall.swiftUIImage
        }
    }
    
    var unCheck: Image {
        switch self {
        case .large:
            return Asset.Icons.icUnCheck.swiftUIImage
        case .small:
            return Asset.Icons.icUnCheckSmall.swiftUIImage
        }
    }
    
    var unCheckDisable: Image {
        switch self {
        case .large:
            return Asset.Icons.icUnCheckBoxDisable.swiftUIImage
        case .small:
            return Asset.Icons.icUnCheckSmallDisable.swiftUIImage
        }
    }
    
    var checkDisable: Image {
        switch self {
        case .large:
            return Asset.Icons.icCheckedDisable.swiftUIImage
        case .small:
            return Asset.Icons.icCheckedSmallDisable.swiftUIImage
        }
    }
    
    var height: CGFloat {
        switch self {
        case .large:
            return 24
        case .small:
            return 20
        }
    }
}

struct PrimaryCheckBox: View {
    
    @Environment(\.isEnabled) private var isEnabled
    @Binding var isChecked: Bool
    
    let action: () -> Void
    var title: String?
    var type: PrimaryCheckBoxType
    
    init(isChecked: Binding<Bool>,
         title: String? = nil,
         type: PrimaryCheckBoxType,
         action: @escaping () -> Void) {
        
        self.action = action
        self._isChecked = isChecked
        self.title = title
        self.type = type
    }
    
    var body: some View {
        Button(action: {
            withAnimation {
                isChecked.toggle()
            }
            action()
        }, label: {
            HStack(spacing: 8) {
                checkMarkView
                if title != nil {
                    titleView
                }
            }
        })
    }
    
    var checkMarkView: some View {
        if isChecked {
            checkImage
                .frame(width: type.height, height: type.height)
        } else {
            unCheckImage
                .frame(width: type.height, height: type.height)
        }
    }
    
    var titleView: some View {
        var textColor: Color?
        switch type {
        case .large:
            textColor = Asset.Colors.color101116.swiftUIColor
        case .small:
            textColor = Asset.Colors.color37383B.swiftUIColor
        }
        return Text(title ?? "")
            .foregroundStyle(textColor ?? Asset.Colors.color101116.swiftUIColor)
            .font(FontFamily.Pretendard.regular.swiftUIFont(size: 14))
    }
    
    var checkImage: Image {
        return isEnabled ? type.check : type.checkDisable
    }
    
    var unCheckImage: Image {
        return isEnabled ? type.unCheck : type.unCheckDisable
    }
}

#Preview {
    VStack(alignment: .leading) {
        PrimaryCheckBox(isChecked: .constant(true), title: "Label", type: .large, action: {
            print("Custom button tapped")
        })
        .disabled(false)
        PrimaryCheckBox(isChecked: .constant(false), type: .small, action: {
            print("Custom button tapped")
        })
        .disabled(false)
    }
}
