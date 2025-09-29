//
//  WebViewModel.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 10/9/25.
//

import Foundation
import WebKit
import Combine

enum WebRequestAction: String, Decodable {
    case getDeviceInfo
    case getToken
    case getGpsInfor
    case getLanguage
    case getCameraPermission
    case getPhotoLibraryPermission
    case getNotificationPermission
    case deleteToken
    case saveToken
}

enum WebResponseAction: String, Decodable {
    case setDeviceInfo
    case setToken
    case setGpsInfor
    case setLanguage
    case setCameraPermission
    case setPhotoLibraryPermission
    case setNotificationPermission
    case deleteTokenResponse
    case saveTokenResponse
}

class WebViewModel: BaseViewModel {
    let webMessageSubject = PassthroughSubject<WebMessage, Never>()
    weak var webView: WKWebView?
    
    override init() {
        super.init()
        addListener()
    }
    
    func addListener() {
        webMessageSubject
            .sink { [weak self] message in
                self?.handleWebAction(message)
            }
            .store(in: &cancellables)
    }
    
    private func handleWebAction(_ message: WebMessage) {
        switch message.action {
        case .getDeviceInfo:
            setDeviceInfo()
        case .getToken:
            setToken()
        case .getGpsInfor:
            setGpsInfor()
        case .getCameraPermission:
            setCameraPermission()
        case .getPhotoLibraryPermission:
            setPhotoLibraryPermission()
        case .getNotificationPermission:
            setNotificationPermission()
        case .deleteToken:
            deleteTokenResponse()
        case .saveToken:
            saveTokenResponse(accessToken: message.data?["accessToken"], refreshToken: message.data?["refreshToken"])
        case .getLanguage:
           // setLanguage()
            break
        }
    }
    
    func sendDataToWeb<T: Codable>(action: String, payload: WebMessageData<T>, onSended: (() -> Void)? = nil) {
        guard let data = try? JSONEncoder().encode(payload),
              let jsonString = String(data: data, encoding: .utf8) else {
            return
        }
        
        let script = "\(action)('\(jsonString)')"
        webView?.evaluateJavaScript(script) { _, error in
            if let error = error {
                Logger.log("JavaScript evaluation FAILED: \(error.localizedDescription)")
                return
            }
            
            Logger.log("Send data to web successfully")
            onSended?()
        }
    }
}
