//
//  BookingSeatViewModel.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 29/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

protocol BookingSeatViewModelProtocol {
    func changeData()
    func toggleTableSelection(_ table: TableModel)
    func updateTableStatus(id: Int, newStatus: TableStatus)
}

class BookingSeatViewModel: BaseViewModel, BookingSeatViewModelProtocol {
    @Published var tables: [TableModel] = []
    @Published var selectTable: TableModel?
    @Published var selectSegment: GroupTableModel? =  GroupTableModel.groups.first
    
    func changeData() {
        tables = TableModel.getTables().filter { $0.tableGroupId == selectSegment?.id }
        if let selectTable = selectTable {
            updateTableStatus(id: selectTable.id, newStatus: .selected)
        }
    }
    
    func toggleTableSelection(_ table: TableModel) {
        if table.status == .reserved {
            return
        }
        
        if let currentSelected = selectTable, currentSelected.id == table.id {
            selectTable = nil
            updateTableStatus(id: table.id, newStatus: .available)
        } else {
            if let oldSelected = selectTable {
                updateTableStatus(id: oldSelected.id, newStatus: .available)
            }
            
            updateTableStatus(id: table.id, newStatus: .selected)
            selectTable = tables.first { $0.id == table.id }
        }
    }
    
    func updateTableStatus(id: Int, newStatus: TableStatus) {
        if let index = tables.firstIndex(where: { $0.id == id }) {
            var updatedTable = tables[index]
            updatedTable.status = newStatus
            tables[index] = updatedTable
        }
    }
}
