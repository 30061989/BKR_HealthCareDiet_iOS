//
//  AppData.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 18/8/25.
//

struct AppData {
    @Storage(key: "languageCode", defaultValue: AppLanguage.ko.langKey)
    static var languageCode: String?
    
    @Storage(key: "rememberId", defaultValue: nil)
    static var rememberId: String?
    
    @Storage(key: "isAutoLogin", defaultValue: false)
    static var isAutoLogin: Bool?
}
