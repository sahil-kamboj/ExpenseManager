//
//  Expense.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 12/08/25.
//

import Foundation
import SwiftData

@Model
class Expense: Identifiable {
	var id = UUID()
	var title: String
	var amount: Double
	var date: Date
	var category: String
	
	init(title: String, amount: Double, date: Date = Date(), category: String) {
		self.title = title
		self.amount = amount
		self.date = date
		self.category = category
	}
}
