//
//  SeatModel.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 29/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//
import SwiftUI

struct TableModel: Identifiable, Hashable {
    var id: Int
    var name: String
    var seats: Int
    var status: TableStatus
    var tableGroupId: Int
    
    private static var tables: [TableModel] = []
    
    static func getTables() -> [TableModel] {
        if !tables.isEmpty {
            return tables
        }
        for group in GroupTableModel.groups {
            for index in 1...20 {
                tables.append(
                    TableModel(
                        id: (group.id * 100) + index,
                        name: String(format: "%02d", index),
                        seats: group.seats,
                        status: index % 2 == 0 ? TableStatus.available : TableStatus.reserved,
                        tableGroupId: group.id
                    )
                )
            }
        }
        return tables
    }
}
