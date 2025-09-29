//
//  Logger.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

enum LogLevel: String {
    case debug = "DEBUG"
    case info = "INFO"
    case warning = "WARNING"
    case error = "ERROR"
}

enum Logger {
    static func log(_ message: String, level: LogLevel = .debug) {
        #if DEBUG
        print("[\(level.rawValue.uppercased())] \(message)")
        #endif
    }
}
