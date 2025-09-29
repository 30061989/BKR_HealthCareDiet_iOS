//
//  BaseView.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//
import SwiftUI
import Combine

struct BaseView<Content: View>: View {
    @ObservedObject var state: ViewState
    let content: () -> Content
    
    var body: some View {
        ZStack {
            content()
                .disabled(state.isLoading)
               // .blur(radius: state.isLoading ? 3 : 0)
            
//            if state.isLoading {
//                ProgressView()
//                    .progressViewStyle(.circular)
//                    .scaleEffect(1.5)
//            }
        }
        .confirmDialog(confirm: $state.confirm)
        .alertDialog(alert: $state.alert)
        .toastView(toast: $state.toast)
    }
}
