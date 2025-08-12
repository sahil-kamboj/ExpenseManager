//
//  Item.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 12/08/25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
