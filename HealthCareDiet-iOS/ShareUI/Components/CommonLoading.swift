//
//  CommonLoadingView.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 19/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI

enum CommonLoadingType {
    case white
    case black
    
    var image: SwiftUI.Image {
        switch self {
        case .black:
            return Asset.Icons.icLoadingBlack.swiftUIImage
        case .white:
            return Asset.Icons.icLoading.swiftUIImage
        }
    }
}

struct CommonLoading: View {
    
    @State private var rotation: Double = 0
    var type: CommonLoadingType
    
    init(type: CommonLoadingType = .white) {
        self.type = type
    }

    var body: some View {
        type.image
            .resizable()
            .frame(width: 21, height: 22)
            .rotationEffect(.degrees(rotation))
            .onAppear {
                withAnimation(.linear(duration: 1).repeatForever(autoreverses: false)) {
                    rotation = 360
                }
            }
    }
}
