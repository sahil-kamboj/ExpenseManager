//
//  ExpenseManagerApp.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 12/08/25.
//

import SwiftUI
import SwiftData

@main
struct ExpenseManagerApp: App {
	var sharedModelContainer: ModelContainer = {
		let schema = Schema([Expense.self, TaskModel.self, CategoryModel.self])
		let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
		return try! ModelContainer(for: schema, configurations: [configuration])
	}()

    var body: some Scene {
        WindowGroup {
            ContentView()
				.onAppear {
					preloadCategoriesIfNeeded()
				}
        }
        .modelContainer(sharedModelContainer)
    }
	
	private func preloadCategoriesIfNeeded() {
		let context = sharedModelContainer.mainContext
		let fetch = FetchDescriptor<CategoryModel>()
		
		if let existing = try? context.fetch(fetch), existing.isEmpty {
			let defaults = ["Food", "Transport", "Shopping", "Bills", "Entertainment"]
			defaults.forEach { name in
				context.insert(CategoryModel(name: name))
			}
			try? context.save()
		}
	}
}
