//
//  CommonSegment.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 29/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct CommonSegmented<Segment>: View where Segment: Hashable {
    
    @Binding var selectedSegment: Segment
    var data: [Segment]
    
    let segmentLabel: (Segment) -> Text
    
    var body: some View {
        HStack {
            ForEach(data, id: \.self) { segment in
                Button {
                    selectedSegment = segment
                } label: {
                    segmentView(for: segment)
                }
            }
        }
        .padding(5)
    }
    
    @ViewBuilder
    func segmentView(for segment: Segment) -> some View {
        let isSelect = selectedSegment == segment
        let font = isSelect ? FontFamily.Pretendard.bold.swiftUIFont(size: 20) : FontFamily.Pretendard.medium.swiftUIFont(size: 20)
        let bgColor = isSelect ? Asset.Colors.colorFDB933.swiftUIColor : Asset.Colors.colorD0D0D0.swiftUIColor
        let foreColor = isSelect ? Asset.Colors.colorFFFFFF.swiftUIColor : Asset.Colors.color6D6E71.swiftUIColor
        
        segmentLabel(segment)
            .font(font)
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity)
            .background(bgColor)
            .foregroundColor(foreColor)
            .cornerRadius(12)
    }
}

#Preview {
    CommonSegmented(
        selectedSegment: .constant(GroupTableModel.groups.first),
        data: GroupTableModel.groups) { group in
            return Text(group?.name ?? "")
        }
}
