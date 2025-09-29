//
//  WebMessageModel.swift
//  HealthCareDiet_iOS
//
//  Created by brycen on 10/9/25.
//

import Foundation

struct WebMessage: Decodable {
    let action: WebRequestAction
    let data: [String: String]?
}
