//
//  ChartStyles.swift
//  ExpenseManager
//
//  Created by Sahil Kamboj on 13/08/25.
//

import SwiftUI
import Charts

enum ChartType: String, CaseIterable, Identifiable {
	case donut = "Donut Chart"
	case bar = "Bar Chart"
	case line = "Line Chart"
	
	var id: String { self.rawValue }
}

struct ChartDataItem: Identifiable {
	let id = UUID()
	let category: String
	let value: Double
}


struct DonutChartView: View {
	let data: [ChartDataItem]
	
	var body: some View {
		Chart {
			ForEach(data) { item in
				SectorMark(
					angle: .value("Amount", item.value),
					innerRadius: .ratio(0.6),
					angularInset: 5
				)
				.foregroundStyle(by: .value("Category", item.category))
			}
		}
		.chartLegend(.visible)
		.frame(height: 300)
	}
}

struct BarChartView: View {
	let data: [ChartDataItem]
	
	var body: some View {
		Chart {
			ForEach(data) { item in
				BarMark(
					x: .value("Category", item.category),
					y: .value("Amount", item.value)
				)
				.foregroundStyle(by: .value("Category", item.category))
			}
		}
		.chartLegend(.visible)
		.frame(height: 300)
	}
}

struct LineChartView: View {
	let data: [ChartDataItem]
	
	var body: some View {
		Chart {
			ForEach(data) { item in
				LineMark(
					x: .value("Category", item.category),
					y: .value("Amount", item.value)
				)
				.foregroundStyle(.blue)
				.symbol(.circle)
			}
		}
		.frame(height: 300)
	}
}
