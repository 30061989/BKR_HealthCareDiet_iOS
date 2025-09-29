//
//  WebViewModel+TokenManager.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 12/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import Resolver

extension WebViewModel {
    func setToken() {
        let tokenManager: TokenManagerProtocol = Resolver.resolve()
        guard let accessToken = tokenManager.getAccessToken(),
              let refreshToken = tokenManager.getRefeshToken(),
              !accessToken.isEmpty,
              !refreshToken.isEmpty else {
            
            let response = WebMessageData<EmptyData>.notAuthenticated()
            sendDataToWeb(action: WebResponseAction.setToken.rawValue, payload: response)
            return
        }
        
        let tokenData = TokenData(accessToken: accessToken, refreshToken: refreshToken)
        let response = WebMessageData.success(data: [tokenData])
        sendDataToWeb(action: WebResponseAction.setToken.rawValue, payload: response)
    }
    
    func deleteTokenResponse() {
        let manager: TokenManagerProtocol = Resolver.resolve()
        manager.saveAccessToken("")
        manager.saveRefeshToken("")
        let response = WebMessageData<EmptyData>.successNoData()
        sendDataToWeb(action: WebResponseAction.deleteTokenResponse.rawValue, payload: response)
    }
    
    func saveTokenResponse(accessToken: String?, refreshToken: String?) {
        let manager: TokenManagerProtocol = Resolver.resolve()
        guard let accessToken = accessToken, let refreshToken = refreshToken, !accessToken.isEmpty, !refreshToken.isEmpty else {
            let response = WebMessageData<EmptyData>.serverError()
            sendDataToWeb(action: WebResponseAction.saveTokenResponse.rawValue, payload: response)
            return
        }
        manager.saveAccessToken(accessToken)
        manager.saveRefeshToken(refreshToken)
        let response = WebMessageData<EmptyData>.successNoData()
        sendDataToWeb(action: WebResponseAction.saveTokenResponse.rawValue, payload: response)
    }
}
