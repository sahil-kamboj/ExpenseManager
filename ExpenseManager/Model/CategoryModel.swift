//
//  CategoryModel.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 14/08/25.
//

import Foundation
import SwiftData

@Model
class CategoryModel: Identifiable {
	var id: UUID
	var name: String
	
	init(name: String) {
		self.id = UUID()
		self.name = name
	}
}
