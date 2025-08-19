//
//  AddTaskView.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 12/08/25.
//

import SwiftUI

struct AddTaskView: View {
	@Environment(\.modelContext) private var context
	@Environment(\.dismiss) private var dismiss
	
	@State private var title = ""
	@State private var dueDate = Date()
	@State private var hasDueDate = false
	
	var body: some View {
		NavigationView {
			Form {
				TextField("Title", text: $title)
				Toggle("Set Due Date", isOn: $hasDueDate)
				if hasDueDate {
					DatePicker("Due Date", selection: $dueDate, displayedComponents: .date)
				}
			}
			.navigationTitle("Add Task")
			.toolbar {
				ToolbarItem(placement: .confirmationAction) {
					Button("Save") {
						let task = TaskModel(
							title: title,
							dueDate: hasDueDate ? dueDate : nil
						)
						context.insert(task)
						try? context.save()
						dismiss()
					}
					.disabled(title.isEmpty)
				}
				ToolbarItem(placement: .cancellationAction) {
					Button("Cancel") { dismiss() }
				}
			}
		}
	}
}
