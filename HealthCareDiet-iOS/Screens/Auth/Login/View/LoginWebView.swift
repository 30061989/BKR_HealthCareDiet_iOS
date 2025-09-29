//
//  LoginWebView.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 12/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI
import Resolver

struct LoginWebView: View {
    private var loginWebViewUrl = URLManager.shared.currentBaseURL
    @InjectedObject var viewModel: WebViewModel
    
    var body: some View {
        CommonWebView(viewModel: viewModel, url: URL(string: loginWebViewUrl))
    }
}
