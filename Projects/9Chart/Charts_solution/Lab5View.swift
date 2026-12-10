//
//  Lab5View.swift
//  Charts_solution
//

import SwiftUI
import Charts

struct Lab5View: View {

    let expenses = [
        ("Rent", 9000),
        ("Food", 4000),
        ("Travel", 1500),
        ("Other", 2000)
    ]

    let monthlyExpenses = [
        ("Jan", 15000),
        ("Feb", 16000),
        ("Mar", 14500),
        ("Apr", 17000)
    ]

    var body: some View {

        ScrollView {
            VStack {

                Text("Student Budget")
                    .font(.title)

                Text("Expenses")
                    .font(.headline)
                Chart(expenses, id: \.0) { item in
                    SectorMark(
                        angle: .value("Amount", item.1)
                    )
                    .foregroundStyle(by: .value("Category", item.0))
                }
                .frame(height: 200)

                Text("Monthly Expenses")
                    .font(.headline)

                // Line Chart
                Chart(monthlyExpenses, id: \.0) { item in
                    LineMark(
                        x: .value("Month", item.0),
                        y: .value("Amount", item.1)
                    )
                }
                .frame(height: 200)

                // Bar Chart
                Chart(monthlyExpenses, id: \.0) { item in
                    BarMark(
                        x: .value("Month", item.0),
                        y: .value("Amount", item.1)
                    )
                }
                .frame(height: 200)
            }
            .padding()
        }
    }
}

#Preview {
    Lab5View()
}
