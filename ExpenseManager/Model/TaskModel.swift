//
//  TaskModel.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 12/08/25.
//

import Foundation
import SwiftData

@Model
class TaskModel: Identifiable {
	var id = UUID()
	var title: String
	var isCompleted: Bool = false
	var dueDate: Date?
	
	init(title: String, dueDate: Date? = nil, isCompleted: Bool = false) {
		self.title = title
		self.dueDate = dueDate
		self.isCompleted = isCompleted
	}
}
