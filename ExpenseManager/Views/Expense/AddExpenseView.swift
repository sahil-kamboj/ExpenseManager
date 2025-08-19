//
//  AddExpenseView.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 12/08/25.
//

import SwiftUI
import SwiftData

struct AddExpenseView: View {
	@Environment(\.modelContext) private var context
	@Environment(\.dismiss) private var dismiss
	
	@Query(sort: \CategoryModel.name) private var categories: [CategoryModel]
	
	@State private var title = ""
	@State private var amount = ""
	@State private var date = Date()
	@State private var selectedCategory: CategoryModel?
	
	var body: some View {
		NavigationView {
			Form {
				TextField("Title", text: $title)
				TextField("Amount", text: $amount)
					.keyboardType(.decimalPad)
				Picker("Category", selection: $selectedCategory) {
					ForEach(categories) { category in
						Text(category.name).tag(Optional(category))
					}
				}
				DatePicker("Date", selection: $date, in: ...Date(), displayedComponents: .date)
			}
			.navigationTitle("Add Expense")
			.toolbar {
				ToolbarItem(placement: .confirmationAction) {
					Button("Save") {
						guard let category = selectedCategory else { return }
						let expense = Expense(
							title: title,
							amount: Double(amount) ?? 0,
							date: date,
							category: category.name
						)
						context.insert(expense)
						try? context.save()
						dismiss()
					}
					.disabled(title.isEmpty || Double(amount) == nil || selectedCategory == nil)
				}
				ToolbarItem(placement: .cancellationAction) {
					Button("Cancel") { dismiss() }
				}
			}
			.onAppear {
				if selectedCategory == nil {
					selectedCategory = categories.first
				}
			}
		}
	}
	
}
