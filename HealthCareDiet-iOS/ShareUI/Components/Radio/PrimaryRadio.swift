//
//  PrimaryRadio.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 22/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI

enum PrimaryRadioType {
    case large
    case small
    
    var select: Image {
        switch self {
        case .large:
            return Asset.Icons.icRadioSelect.swiftUIImage
        case .small:
            return Asset.Icons.icRadioSmallSelect.swiftUIImage
        }
    }
    
    var unSelect: Image {
        switch self {
        case .large:
            return Asset.Icons.icRadioDefault.swiftUIImage
        case .small:
            return Asset.Icons.icRadioSmallDefault.swiftUIImage
        }
    }
    
    var unSelectDisable: Image {
        switch self {
        case .large:
            return Asset.Icons.icRadioDefaultDisable.swiftUIImage
        case .small:
            return Asset.Icons.icRadioSmallDefaultDisable.swiftUIImage
        }
    }
    
    var selectDisable: Image {
        switch self {
        case .large:
            return Asset.Icons.icRadioSelectDisable.swiftUIImage
        case .small:
            return Asset.Icons.icRadioSmallSelectDisable.swiftUIImage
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

struct PrimaryRadio: View {
    
    @Environment(\.isEnabled) private var isEnabled
    var isSelected: Bool
    
    let action: () -> Void
    var title: String?
    var type: PrimaryRadioType
    
    init(isSelected: Bool,
         title: String? = nil,
         type: PrimaryRadioType,
         action: @escaping () -> Void) {
        
        self.action = action
        self.isSelected = isSelected
        self.title = title
        self.type = type
    }
    
    var body: some View {
        Button(action: action, label: {
            HStack(spacing: 8) {
                checkMarkView
                if title != nil {
                    titleView
                }
            }
        })
    }
    
    var checkMarkView: some View {
        if isSelected {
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
        return isEnabled ? type.select : type.selectDisable
    }
    
    var unCheckImage: Image {
        return isEnabled ? type.unSelect : type.unSelectDisable
    }
}

#Preview {
    VStack(alignment: .leading) {
        PrimaryRadio(isSelected: true, title: "Label", type: .large, action: {
            print("Custom button tapped")
        })
        .disabled(true)
        PrimaryRadio(isSelected: true, title: "Label", type: .small, action: {
            print("Custom button tapped")
        })
        .disabled(true)
    }
}
