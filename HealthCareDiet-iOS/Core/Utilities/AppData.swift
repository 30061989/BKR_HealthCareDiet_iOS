//
//  AppData.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 18/8/25.
//
import Foundation

struct AppData {
    @Storage(key: "languageCode", defaultValue: AppLanguage.ko.langKey)
    static var languageCode: String?
    
    @Storage(key: "rememberId", defaultValue: nil)
    static var rememberId: String?
    
    @Storage(key: "isAutoLogin", defaultValue: false)
    static var isAutoLogin: Bool?
    
    @Storage(key: "bookingTableIds", defaultValue: nil)
    static var bookingTableIds: [Int]?
    
    @Storage(key: "reservationStartTime", defaultValue: nil)
    static var reservationStartTime: Date?
}
