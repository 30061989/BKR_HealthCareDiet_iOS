//
//  WindowManager.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 29/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI
import UIKit

class WindowManager {
    static let shared = WindowManager()
    private var window: UIWindow?

    private init() {}

    func showPopup<Content: View>(content: Content) {
        hidePopup()

        let windowScene = UIApplication.shared.connectedScenes
            .first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene
        
        guard let scene = windowScene else { return }

        window = UIWindow(windowScene: scene)
        
        let hostingController = UIHostingController(rootView: content)
        
        hostingController.view.backgroundColor = .clear

        window?.rootViewController = hostingController
        
        window?.windowLevel = .alert + 1
        window?.makeKeyAndVisible()
    }

    func hidePopup() {
        if window != nil {
            window?.isHidden = true
            window = nil
        }
    }
}
