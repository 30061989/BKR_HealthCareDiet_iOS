//
//  ViewState.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 2/8/25.
//
import Foundation

class ViewState: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var alert: AlertModel?
    @Published var confirm: ConfirmModel?
    @Published var toast: ToastModel?
}
