//
//  TaskListView.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 12/08/25.
//

import SwiftUI
import SwiftData

struct TaskListView: View {
	@Environment(\.modelContext) private var context
	@Query(sort: \TaskModel.dueDate) private var tasks: [TaskModel]
	@State private var showAddTask = false
	
	var body: some View {
		NavigationView {
			List {
				ForEach(tasks) { task in
					HStack {
						Button(action: { toggle(task) }) {
							Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
								.foregroundColor(task.isCompleted ? .green : .gray)
						}
						.buttonStyle(BorderlessButtonStyle())
						VStack(alignment: .leading) {
							Text(task.title)
							if let dueDate = task.dueDate {
								Text(dueDate, style: .date)
									.font(.caption)
									.foregroundColor(.gray)
							}
						}
					}
				}
				.onDelete(perform: deleteTask)
			}
			.navigationTitle("To-Do List")
			.toolbarTitleDisplayMode(.inline)
			.toolbar {
				Button(action: { showAddTask = true }) {
					Image(systemName: "plus")
				}
			}
			.sheet(isPresented: $showAddTask) {
				AddTaskView()
			}
		}
	}
	
	private func toggle(_ task: TaskModel) {
		task.isCompleted.toggle()
		try? context.save()
	}
	
	private func deleteTask(at offsets: IndexSet) {
		for index in offsets {
			let task = tasks[index]
			context.delete(task)
		}
		try? context.save()
	}
}
