//
//  BookingSeatViewModel.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 29/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

class BookingSeatViewModel: BaseViewModel {
    @Published var tables: [TableModel] = []
    @Published var selectTable: TableModel?
    @Published var selectSegment: GroupTableModel? =  GroupTableModel.groups.first
    
    func changeData() {
        tables = TableModel.getTables().filter { $0.tableGroupId == selectSegment?.id }
    }
}
