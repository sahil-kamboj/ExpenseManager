//
//  ExpenseListView.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 12/08/25.
//

import SwiftUI
import SwiftData

struct ExpenseListView: View {
	@Environment(\.modelContext) private var context
	@Query(sort: \Expense.date, order: .reverse) private var expenses: [Expense]
	
	private var dateFormatter: DateFormatter {
		let formatter = DateFormatter()
		formatter.dateStyle = .medium // e.g., "12 Aug 2025"
		return formatter
	}
	
	private var groupedExpenses: [(key: Date, value: [Expense])] {
		let calendar = Calendar.current
		
		let grouped = Dictionary(grouping: expenses) { expense in
			calendar.startOfDay(for: expense.date)
		}
		return grouped.sorted { $0.key > $1.key }
	}
	
	var body: some View {
		NavigationStack {
			ZStack {
				List {
					ForEach(groupedExpenses, id: \.key) { date, expensesForDay in
						Section(header: Text(dateFormatter.string(from: date))) {
							ForEach(expensesForDay) { expense in
								HStack {
									VStack(alignment: .leading) {
										Text(expense.title)
										Text(expense.category)
											.font(.caption)
											.foregroundColor(.gray)
									}
									Spacer()
									Text("₹\(expense.amount, specifier: "%.2f")")
								}
							}
							.onDelete { offsets in
								deleteExpense(offsets, in: expensesForDay)
							}
						}
					}
				}
				.navigationTitle("Expenses")
				.toolbarTitleDisplayMode(.inline)
				
				FloatingButton()
			}
			.toolbar {
				ToolbarItem(placement: .navigationBarTrailing) {
					Menu {
						NavigationLink(destination: ExpenseChartView()) {
							Label("View Chart", systemImage: "chart.pie.fill")
						}
						NavigationLink(destination: ManageCategoriesView()) {
							Label("Manage Categories", systemImage: "tag")
						}
						
//						Button {
//							// Future placeholder for Export Data
//						} label: {
//							Label("Export Data", systemImage: "square.and.arrow.up")
//						}
					} label: {
						Image(systemName: "ellipsis.circle")
					}
				}
			}
		}
	}
	
	private func deleteExpense(_ offsets: IndexSet, in expensesForDay: [Expense]) {
		for index in offsets {
			let expense = expensesForDay[index]
			context.delete(expense)
		}
		try? context.save()
	}
}

struct FloatingButton: View {
	
	var body: some View {
		VStack {
			Spacer()
			HStack {
				Spacer()
				NavigationLink(destination: AddExpenseView()) {
					Image(systemName: "plus")
						.font(.system(size: 24))
						.foregroundColor(.white)
						.padding()
						.background(Color.accentColor)
						.clipShape(Circle())
						.shadow(radius: 4)
				}
				.padding()
			}
		}
	}
}

#Preview(body: {
	ExpenseListView()
})
