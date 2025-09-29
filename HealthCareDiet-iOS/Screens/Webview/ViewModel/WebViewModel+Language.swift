//
//  WebViewModel+Language.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 24/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

extension WebViewModel {
    func setLanguage() {
        let response = WebMessageData.success(data: [
            LanguageData(languageCode: AppData.languageCode ?? "Unknown")
        ])
        sendDataToWeb(action: WebResponseAction.setLanguage.rawValue, payload: response)
    }
}
