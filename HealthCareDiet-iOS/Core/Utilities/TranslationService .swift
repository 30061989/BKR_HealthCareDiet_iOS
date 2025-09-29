//
//  TranslationService.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 18/8/25.
//

import Foundation

public class TranslationService {
    static let shared = TranslationService()

    func lookupTranslation(forKey key: String, inTable _: String, fallback _: String) -> String {
        if let bundlePath = Bundle.main.path(forResource: AppData.languageCode ?? AppLanguage.en.langKey, ofType: "lproj"),
           let bundle = Bundle(path: bundlePath) {
            return NSLocalizedString(key, tableName: nil, bundle: bundle, value: "", comment: "")
        }
        return NSLocalizedString(key, comment: "")
    }
}
