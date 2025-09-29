//
//  AlertModel.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import Foundation

struct AlertModel: Identifiable {
    init(title: String, message: String?, confirmText: String? = nil, onConfirm: (() -> Void)? = nil) {
        self.title = title
        self.message = message
        self.confirmText = confirmText
        self.onConfirm = onConfirm
    }
    
    let id = UUID()
    let title: String
    let message: String?
    let confirmText: String?
    let onConfirm: (() -> Void)?
}
