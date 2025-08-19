//
//  ExpenseChartView.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 12/08/25.
//

import SwiftUI
import SwiftData
import Charts

struct ExpenseChartView: View {
	@Query private var expenses: [Expense]
	@State private var selectedChart: ChartType = .donut
	
	// Calculates totals for each category
	private var data: [ChartDataItem] {
		let grouped = Dictionary(grouping: expenses, by: { $0.category })
			.mapValues { $0.reduce(0) { $0 + $1.amount } }
		
		return grouped.map { ChartDataItem(category: $0.key, value: $0.value) }
	}
	
	var body: some View {
		VStack {
			Picker("Chart Type", selection: $selectedChart) {
				ForEach(ChartType.allCases) { chart in
					Text(chart.rawValue).tag(chart)
				}
			}
			.pickerStyle(.segmented)
			.padding()
			
			if expenses.isEmpty {
				Spacer()
				Text("No expense data to display.")
					.foregroundColor(.gray)
				Spacer()
			} else {
				switch selectedChart {
					case .donut:
						DonutChartView( data: data)
					case .bar:
						BarChartView( data: data)
					case .line:
						LineChartView( data: data)
				}
			}
		}
		.navigationTitle("Expense Chart")
	}
}

