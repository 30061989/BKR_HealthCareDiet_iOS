//
//  AppLanguage.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 18/8/25.
//

import Foundation

enum AppLanguage: String, CaseIterable {
    case en, zh, ko

    var title: String {
        switch self {
        case .en: return "English"
        case .zh: return "中文"
        case .ko: return "한국"
        }
    }

    var key: String {
        switch self {
        case .en: return "En"
        case .zh: return "Zh"
        case .ko: return "Ko"
        }
    }

    var locale: Locale {
        switch self {
        case .en: return Locale(identifier: "en_US")
        case .zh: return Locale(identifier: "zh_Hans_CN")
        case .ko: return Locale(identifier: "ko_Kr")
        }
    }
    
    var langKey: String {
        switch self {
        case .en: return "en"
        case .zh: return "zh-Hans"
        case .ko: return "ko"
        }
    }
}
