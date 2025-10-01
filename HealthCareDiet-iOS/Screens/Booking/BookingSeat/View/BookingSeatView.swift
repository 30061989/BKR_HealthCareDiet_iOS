//
//  BookingSeatView.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 29/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

import SwiftUI

enum TableStatus: Int, CaseIterable {
    case reserved = 1
    case available = 0
    case selected = 2
    
    var name: String {
        switch self {
        case .reserved:
            return Localizable.reserved
        case .available:
            return Localizable.available
        case .selected:
            return Localizable.selected
        }
    }
    
    var bgColor: Color {
        switch self {
        case .reserved:
            return Asset.Colors.colorF58232.swiftUIColor
        case .available:
            return Asset.Colors.color8E8E8E.swiftUIColor
        case .selected:
            return Asset.Colors.colorFDB933.swiftUIColor
        }
    }
    
    var titleColor: Color {
        switch self {
        case .reserved:
            return Asset.Colors.color101116.swiftUIColor
        case .available:
            return Asset.Colors.color101116.swiftUIColor
        case .selected:
            return Asset.Colors.color101116.swiftUIColor
        }
    }
    
    var textColor: Color {
        switch self {
        case .reserved:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        case .available:
            return Asset.Colors.color101116.swiftUIColor
        case .selected:
            return Asset.Colors.colorFFFFFF.swiftUIColor
        }
    }
}

struct BookingSeatView: View {
    
    @StateObject var viewModel = BookingSeatViewModel()
    
    var onBookingSeat: (TableModel) -> Void
    var onClose: () -> Void
    
    let columns = [
        GridItem(.flexible(), spacing: 11),
        GridItem(.flexible(), spacing: 11),
        GridItem(.flexible(), spacing: 11),
        GridItem(.flexible(), spacing: 0)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            noteView
                .padding(.vertical, 24)
            tabView
                .padding(.bottom, 32)
            ScrollView(showsIndicators: false) {
                LazyVGrid(columns: columns, spacing: 11) {
                    ForEach(viewModel.tables, id: \.self) { table in
                        seatView(table)
                    }
                }
                PrimaryButton(Localizable.ok, type: .primaryFill) {
                    if let selectTable = viewModel.selectTable {
                        onBookingSeat(selectTable)
                    }
                }
                .fullWidth()
                .padding(.vertical, 10)
            }
        }
        .padding(.horizontal, 11)
        .onAppear {
            viewModel.changeData()
        }
        .onChange(of: viewModel.selectSegment) { _ in
            viewModel.changeData()
        }
    }
    
    var noteView: some View {
        HStack(spacing: 11) {
            ForEach(TableStatus.allCases, id: \.self) { status in
                noteItemView(circleColor: status.bgColor, text: status.name, textColor: status.titleColor)
            }
            Spacer()
            Button(action: {
                onClose()
            }, label: {
                Asset.Icons.icClose.swiftUIImage
                    .resizable()
                    .frame(width: 18, height: 18)
            })
            .padding(.trailing, 3)
        }
    }
    
    func noteItemView(circleColor: Color, text: String, textColor: Color) -> some View {
        HStack(spacing: 8) {
            Circle()
                .fill(circleColor)
                .frame(width: 15, height: 15)
            Text(text)
                .foregroundStyle(textColor)
                .font(FontFamily.Pretendard.medium.swiftUIFont(size: 18))
        }
    }
    
    var tabView: some View {
        return CommonSegmented(selectedSegment: $viewModel.selectSegment, data: GroupTableModel.groups) { group in
            return Text(group?.name ?? "")
        }
    }
    
    func seatView(_ item: TableModel) -> some View {
        
        return VStack(alignment: .center, spacing: 0) {
            Text(Localizable.table)
                .font(FontFamily.Pretendard.medium.swiftUIFont(size: 24))
                .foregroundStyle(item.status.textColor)
            Text("\(item.name)")
                .font(FontFamily.Pretendard.bold.swiftUIFont(size: 43))
                .foregroundStyle(item.status.textColor)
            Text("(\(Localizable.seats): \(item.seats))")
                .font(FontFamily.Pretendard.regular.swiftUIFont(size: 14))
                .foregroundStyle(item.status.textColor)
        }
        .padding(11)
        .frame(maxWidth: .infinity)
        .background(item.status.bgColor)
        .cornerRadius(12)
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(Asset.Colors.colorD0D0D0.swiftUIColor, lineWidth: 0.5)
        }.onTapGesture {
            viewModel.toggleTableSelection(item)
        }
    }
}

#Preview {
    BookingSeatView(onBookingSeat: { _ in }, onClose: {})
}
