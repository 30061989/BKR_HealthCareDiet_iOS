//
//  GroupTableModel.swift
//  HealthCareDiet_iOS
//
//  Created by BrycenVN on 29/9/25.
//  Copyright © 2025 BrycenVN. All rights reserved.
//

struct GroupTableModel: Hashable, Equatable {
    var id: Int
    var name: String
    var seats: Int
    
    static var groups: [GroupTableModel] = [
        GroupTableModel(id: 1, name: "2 Seats", seats: 2),
        GroupTableModel(id: 2, name: "4 Seats", seats: 4),
        GroupTableModel(id: 3, name: "6 Seats", seats: 6)
    ]
}
