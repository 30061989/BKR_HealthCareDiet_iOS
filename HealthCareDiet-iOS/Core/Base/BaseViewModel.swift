//
//  BaseViewModel.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI
import Combine

public class BaseViewModel: ObservableObject {
    @Published var viewState = ViewState()
    var cancellables = Set<AnyCancellable>()
    
    func showAlert(title: String = Localizable.error,
                   message: String, confirmText: String = Localizable.ok,
                   onConfirm: (() -> Void)? = nil) {
        if Thread.isMainThread {
            self.viewState.alert = AlertModel(title: title,
                                              message: message,
                                              confirmText: confirmText,
                                              onConfirm: onConfirm)
        } else {
            DispatchQueue.main.async {
                self.viewState.alert = AlertModel(title: title,
                                                  message: message,
                                                  confirmText: confirmText,
                                                  onConfirm: onConfirm)
            }
        }
    }
    
    func showConfirm(title: String = Localizable.error,
                     message: String,
                     cancelText: String = Localizable.cancel,
                     confirmText: String = Localizable.ok,
                     onConfirm: (() -> Void)? = nil) {
        if Thread.isMainThread {
            self.viewState.confirm = ConfirmModel(title: title,
                                                message: message,
                                                cancelText: cancelText,
                                                confirmText: confirmText,
                                                onConfirm: onConfirm)
        } else {
            DispatchQueue.main.async {
                self.viewState.confirm = ConfirmModel(title: title,
                                                    message: message,
                                                    cancelText: cancelText,
                                                    confirmText: confirmText,
                                                    onConfirm: onConfirm)
            }
        }
    }
    
    func showToast(_ toast: ToastModel) {
        if Thread.isMainThread {
            self.viewState.toast = toast
        } else {
            DispatchQueue.main.async {
                self.viewState.toast = toast
            }
        }
    }
    
    func setLoading(_ isLoading: Bool) {
        if Thread.isMainThread {
            self.viewState.isLoading = isLoading
        } else {
            DispatchQueue.main.async {
                self.viewState.isLoading = isLoading
            }
        }
    }
    
    // MARK: - Error Handling
    func handleError(_ error: Error) {
        setLoading(false)
        
        if let apiError = error as? APIError {
            switch apiError {
            case .unauthorized, .forbidden, .noInternet, .timeout, .invalidURL, .decodingError, .encodingError, .notFound:
                showAlert(message: apiError.errorDescription ?? "")
            case .serverError(let response):
                showAlert(message: response.error)
            case .unknown(let underlyingError):
                showAlert(message: underlyingError.localizedDescription)
            }
        } else {
            showAlert(message: error.localizedDescription)
        }
    }
}
