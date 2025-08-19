//
//  ManageCategoriesView.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 16/08/25.
//

import SwiftUI
import SwiftData

struct ManageCategoriesView: View {
	@Environment(\.modelContext) private var context
	@Query(sort: \CategoryModel.name) private var categories: [CategoryModel]
	
	@State private var newCategoryName: String = ""
	
	var body: some View {
		VStack {
			List {
				Section(header: Text("Categories")) {
					if categories.isEmpty {
						Text("No categories available")
							.foregroundColor(.gray)
					} else {
						ForEach(categories) { category in
							Text(category.name)
						}
						.onDelete(perform: deleteCategory)
					}
				}
				
				Section(header: Text("Add New Category")) {
					HStack {
						TextField("Enter category name", text: $newCategoryName)
							.textFieldStyle(.roundedBorder)
						
						Button(action: addCategory) {
							Image(systemName: "plus.circle.fill")
								.font(.system(size: 20))
								.foregroundColor(.accentColor)
						}
						.disabled(newCategoryName.trimmingCharacters(in: .whitespaces).isEmpty)
					}
				}
			}
			.listStyle(.insetGrouped)
		}
		.navigationTitle("Manage Categories")
	}
	
	// MARK: - Functions
	
	private func addCategory() {
		let trimmed = newCategoryName.trimmingCharacters(in: .whitespacesAndNewlines)
		guard !trimmed.isEmpty else { return }
		
		// Avoid duplicates
		if categories.contains(where: { $0.name.lowercased() == trimmed.lowercased() }) {
			newCategoryName = ""
			return
		}
		
		let category = CategoryModel(name: trimmed)
		context.insert(category)
		try? context.save()
		
		newCategoryName = ""
	}
	
	private func deleteCategory(at offsets: IndexSet) {
		for index in offsets {
			let category = categories[index]
			context.delete(category)
		}
		try? context.save()
	}
}
