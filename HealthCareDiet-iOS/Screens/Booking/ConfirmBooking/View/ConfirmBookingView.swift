//
//  ConfirmBookingView.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 30/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI
import Resolver

struct ConfirmBookingView: View {
    @InjectedObject var viewModel: ConfirmBookingViewModel
    
    var selectDate: Date?
    var selectTime: Date?
    var selectTable: TableModel?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                headerView
            }
            HStack {
                reversationTableView
                VStack(spacing: 8) {
                    dateAndTimeView(title: selectDate?.formatDate("MMM") ?? "", content: selectDate?.formatDate("dd") ?? "")
                    dateAndTimeView(title: "Time", content: selectTime?.formatDate("hh:mm a") ?? "")
                }
                .frame(maxWidth: .infinity)
            }
            menuListView
            Spacer()
        }
        .padding(.horizontal, 12)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Asset.Colors.colorFFFFFF.swiftUIColor)
        .onAppear {
            viewModel.setUp(selectDate: selectDate, selectTime: selectTime, selectTable: selectTable)
        }
        .toolbar(.hidden)
    }
    
    var headerView: some View {
        HStack {
            Button(action: {
                viewModel.navigateBack()
            }, label: {
                Asset.Icons.icArrowBack.swiftUIImage
                    .resizable()
                    .frame(width: 10, height: 18)
            })
            .frame(width: 24, height: 24)
            .padding(12)
            Text("Confirm Booking")
                .font(FontFamily.Pretendard.bold.swiftUIFont(size: 18))
                .foregroundStyle(Asset.Colors.color101116.swiftUIColor)
            Spacer()
        }
    }
    
    func dateAndTimeView(title: String, content: String) -> some View {
        VStack(spacing: 5) {
            Text(title)
                .font(FontFamily.Pretendard.regular.swiftUIFont(size: 20))
                .foregroundStyle(Asset.Colors.color101116.swiftUIColor)
                .padding(.top, 10)
            
            Text(content)
                .font(FontFamily.Pretendard.medium.swiftUIFont(size: 25))
                .foregroundStyle(Asset.Colors.color101116.swiftUIColor)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(Asset.Colors.colorFFFFFF.swiftUIColor)
                .cornerRadius(20)
                .overlay {
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Asset.Colors.colorD0D0D0.swiftUIColor, lineWidth: 1)
                }
        }
        .frame(maxWidth: .infinity)
        .background(Asset.Colors.colorFADFAA.swiftUIColor)
        .cornerRadius(20)
    }
    
    var reversationTableView: some View {
        VStack {
            Text("Table")
                .font(FontFamily.Pretendard.medium.swiftUIFont(size: 30))
                .foregroundStyle(Asset.Colors.color101116.swiftUIColor)
            Text(selectTable?.name ?? "")
                .font(FontFamily.Pretendard.bold.swiftUIFont(size: 60))
                .foregroundStyle(Asset.Colors.color101116.swiftUIColor)
            HStack {
                Text("Seats:")
                    .font(FontFamily.Pretendard.regular.swiftUIFont(size: 16))
                    .foregroundStyle(Asset.Colors.color101116.swiftUIColor)
                Text("\(selectTable?.seats ?? 0)")
                    .font(FontFamily.Pretendard.bold.swiftUIFont(size: 16))
                    .foregroundStyle(Asset.Colors.color101116.swiftUIColor)
            }
        }
        .padding(.vertical, 50)
        .frame(maxWidth: .infinity)
        .background(Asset.Colors.colorFFFFFF.swiftUIColor)
        .cornerRadius(12)
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(Asset.Colors.colorD0D0D0.swiftUIColor, lineWidth: 0.5)
        }
    }
    
    var menuListView: some View {
        VStack {
            Text("List of dishes")
                .font(FontFamily.Pretendard.bold.swiftUIFont(size: 18))
        }
    }
}

#Preview {
    ConfirmBookingView(selectDate: Date(), selectTime: Date(), selectTable: TableModel.getTables().first)
}
