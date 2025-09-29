//
//  HiddenView.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 19/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI

struct HiddenViewModifier: ViewModifier {
    @Binding var isHidden: Bool
    
    func body(content: Content) -> some View {
        if isHidden == true {
            content.hidden()
        } else {
            content
        }
    }
}

extension View {
    func setHidden(isHidden: Binding<Bool>) -> some View {
        modifier(HiddenViewModifier(isHidden: isHidden))
    }
}
