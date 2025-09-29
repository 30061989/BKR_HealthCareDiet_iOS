//
//  ContentHeightKey.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 25/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct ContentHeightKey: PreferenceKey {
    static var defaultValue: CGFloat = .zero
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = max(value, nextValue())
    }
}

struct HeightMeasurer: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                GeometryReader { proxy in
                    Color.clear.preference(key: ContentHeightKey.self, value: proxy.size.height)
                }
            )
    }
}

extension View {
    func measureHeight() -> some View {
        self.modifier(HeightMeasurer())
    }
}
