//
//  LoginView.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//

import SwiftUI
import Resolver

public struct LoginView: View {
    
    enum FocusedField {
        case userName
        case password
    }
    
    @AppStorage("languageCode") private var languageCode = AppLanguage.en.langKey
    @InjectedObject private var viewModel: LoginViewModel
    @FocusState var focusedField: FocusedField?
    
    public var body: some View {
        BaseView(state: viewModel.viewState) {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    logoImage
                        .padding(.top, 80)
                    sloganText
                        .padding(.top, 64)
                    userNameInput
                        .padding(.top, 32)
                    passwordInput
                        .padding(.top, 12)
                    rememberView
                        .padding(.top, 16)
                    loginView
                        .padding(.top, 32)
                    findIdView
                        .padding(.top, 16)
                    socialView
                        .padding(.init(top: 56, leading: 0, bottom: 51, trailing: 0))
                }
                .padding(.horizontal, 32)
            }
            .padding(.top)
        }
        .onTapToHideKeyboard()
    }
    
    var logoImage: some View {
        Asset.Images.imgLogo.swiftUIImage
            .resizable()
            .frame(width: 92, height: 52)
    }
    
    var sloganText: some View {
        Text(Localizable.enjoyDeliciousMeal)
            .font(.system(size: 22, weight: .bold))
            .foregroundStyle(Asset.Colors.color000000.swiftUIColor)
            .multilineTextAlignment(.center)
    }
    
    var userNameInput: some View {
        let userNamePlaceholder = Localizable.enterID
        
        return PrimaryTextField(
            text: $viewModel.userName,
            placeholder: userNamePlaceholder,
            isEditting: focusedField == .userName
        )
        .focused($focusedField, equals: .userName)
    }
    
    var passwordInput: some View {
        let passwordPlaceholder = Localizable.enterPassword
        
        return PrimaryTextField(
            text: $viewModel.password,
            placeholder: passwordPlaceholder,
            isSecure: true,
            isEditting: focusedField == .password
        )
        .focused($focusedField, equals: .password)
    }
    
    var rememberView: some View {
        HStack(spacing: 40) {
            CommonCheckBox(isChecked: $viewModel.isAutoLogin, title: Localizable.autoLogin)
            CommonCheckBox(isChecked: $viewModel.isRememberID, title: Localizable.rememberID)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    var loginView: some View {
        VStack {
            HStack {
                CommonButton("English", style: .primary) {
                    languageCode = AppLanguage.en.langKey
                }
                
                CommonButton("中文", style: .primary) {
                    languageCode = AppLanguage.zh.langKey
                }
                
                CommonButton("한국어", style: .primary) {
                    languageCode = AppLanguage.ko.langKey
                }
            }
            CommonButton(Localizable.logIn, style: .primary, isLoading: $viewModel.viewState.isLoading) {
                Task {
                    let result = await viewModel.login()
                    if result {
                        AppRouter.shared.setRoot(.mainTab)
                    }
                }
            }
        }
    }
    
    var findIdView: some View {
        HStack(spacing: 14) {
            findView(title: Localizable.findId)
            dividerView
            findView(title: Localizable.findPassword)
            dividerView
            findView(title: Localizable.signUp)
        }
    }
    
    func findView(title: String) -> some View {
        Text(title)
            .foregroundStyle(Asset.Colors.color6D6E71.swiftUIColor)
            .font(.system(size: 14, weight: .medium))
    }
    
    var dividerView: some View {
        Divider()
            .foregroundStyle(Asset.Colors.colorC5C4C4.swiftUIColor)
            .frame(width: 1, height: 10)
    }
    
    var socialView: some View {
        VStack(spacing: 16) {
            Text(Localizable.easyLogin)
                .foregroundStyle(Asset.Colors.color101116.swiftUIColor)
                .font(.system(size: 16, weight: .bold))
            HStack(spacing: 12) {
                Button(action: {}, label: {
                    Asset.Icons.icNaver.swiftUIImage
                        .frame(width: 40, height: 40)
                })
                Button(action: {}, label: {
                    Asset.Icons.icKakao.swiftUIImage
                        .frame(width: 40, height: 40)
                })
            }
        }
    }
}

#Preview {
    LoginView()
        .onAppear {
            Resolver.registerAllServices()
        }
}
