//
//  AlertModel.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation

struct ConfirmModel: Identifiable {
    init(title: String, message: String?, cancelText: String? = nil, confirmText: String? = nil, onConfirm: (() -> Void)? = nil) {
        self.title = title
        self.message = message
        self.confirmText = confirmText
        self.cancelText = cancelText
        self.onConfirm = onConfirm
    }
    
    let id = UUID()
    let title: String
    let message: String?
    let confirmText: String?
    let cancelText: String?
    let onConfirm: (() -> Void)?
}
