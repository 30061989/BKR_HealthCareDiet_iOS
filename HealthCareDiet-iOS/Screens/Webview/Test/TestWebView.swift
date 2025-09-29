//
//  TestWebView.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 25/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI
import Resolver

struct TestWebView: View {
    @InjectedObject var viewModel: WebViewModel
    @State private var showLanguageSheet = false
    @State private var selectedLanguage: Language = Language(
        code: "en",
        name: "English",
        nativeName: "English",
        flag: "🇺🇸"
    )
    
    var body: some View {
        CommonWebView(viewModel: viewModel, url: URL(string: "http://192.168.12.16:3000"))
            .sheet(isPresented: $showLanguageSheet) {
                LanguageSelectionBottomSheet(
                    isPresented: $showLanguageSheet,
                    selectedLanguage: $selectedLanguage
                )
            }
            .onChange(of: selectedLanguage) { _ in
                viewModel.setLanguage()
            }
            .onReceive(viewModel.webMessageSubject) { message in
                handleWebMessage(message)
            }
    }
    
    private func handleWebMessage(_ message: WebMessage) {
        switch message.action {
        case .getLanguage:
            showLanguageSheet = true
        default:
            break
        }
    }
}

struct Language: Equatable {
    let code: String
    let name: String
    let nativeName: String
    let flag: String
}

// MARK: - Language Selection Bottom Sheet
struct LanguageSelectionBottomSheet: View {
    @Binding var isPresented: Bool
    @Binding var selectedLanguage: Language
    
    let languages = [
        Language(code: "en", name: "English", nativeName: "English", flag: "🇺🇸"),
        Language(code: "zh", name: "Chinese", nativeName: "中文", flag: "🇨🇳"),
        Language(code: "ko", name: "Korean", nativeName: "한국어", flag: "🇰🇷")
    ]
    
    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 0) {
                // Header
                headerView
                
                // Language List
                LazyVStack(spacing: 0) {
                    ForEach(languages, id: \.code) { language in
                        languageRow(language: language)
                            .onTapGesture {
                                selectLanguage(language)
                            }
                    }
                }
                
                Spacer()
            }
            .background(Color(.systemBackground))
            .navigationBarHidden(true)
        }
        .presentationDetents([.height(280)])
        .presentationDragIndicator(.visible)
    }
    
    // MARK: - Header View
    private var headerView: some View {
        VStack(spacing: 16) {
            // Drag Indicator (optional, as presentationDragIndicator already shows one)
            
            // Title
            HStack {
                Text("Select Language")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.primary)
                Spacer()
                Button(action: {
                    isPresented = false
                }, label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.secondary)
                })
            }
            .padding(.horizontal, 20)
            
            Divider()
        }
        .padding(.top, 12)
    }
    
    // MARK: - Language Row
    private func languageRow(language: Language) -> some View {
        HStack(spacing: 16) {
            // Flag
            Text(language.flag)
                .font(.system(size: 32))
            
            // Language Names
            VStack(alignment: .leading, spacing: 4) {
                Text(language.name)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.primary)
                
                Text(language.nativeName)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Selection Indicator
            if selectedLanguage.code == language.code {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 20))
                    .foregroundColor(.blue)
            } else {
                Image(systemName: "circle")
                    .font(.system(size: 20))
                    .foregroundColor(.secondary.opacity(0.5))
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(
            selectedLanguage.code == language.code ?
            Color.blue.opacity(0.1) : Color.clear
        )
        .contentShape(Rectangle())
    }
    
    // MARK: - Actions
    private func selectLanguage(_ language: Language) {
        withAnimation(.easeInOut(duration: 0.2)) {
            selectedLanguage = language
            AppData.languageCode = language.code
        }
        
        // Auto close after selection (optional)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            isPresented = false
        }
    }
}
