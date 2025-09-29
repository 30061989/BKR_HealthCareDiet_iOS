//
//  LanguageRefresh.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 24/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI

struct LanguageRefresh: ViewModifier {
    @AppStorage("languageCode") private var languageCode = AppLanguage.en.langKey
    func body(content: Content) -> some View {
        content.id(languageCode)
    }
}

extension View {
    func refreshOnLanguageChange() -> some View {
        modifier(LanguageRefresh())
    }
}
