//
//  Lab3View.swift
//  Charts_solution
//

import SwiftUI
import Charts

struct StudentData: Identifiable {
    let id = UUID()
    let month: String
    let group: String
    let students: Int
}

struct Lab3View: View {

    @State private var chartType = "Grouped"

    let data = [
        StudentData(month: "Jan", group: "Boys", students: 30),
        StudentData(month: "Jan", group: "Girls", students: 25),
        StudentData(month: "Feb", group: "Boys", students: 35),
        StudentData(month: "Feb", group: "Girls", students: 28),
        StudentData(month: "Mar", group: "Boys", students: 40),
        StudentData(month: "Mar", group: "Girls", students: 32)
    ]

    var body: some View {

        VStack {
            Text("Grouped and Stacked Bars")
                .font(.title)

            Picker("Chart Type", selection: $chartType) {
                Text("Grouped").tag("Grouped")
                Text("Stacked").tag("Stacked")
            }
            .pickerStyle(.segmented)

            Chart(data) { item in

                if chartType == "Grouped" {
                    BarMark(
                        x: .value("Month", item.month),
                        y: .value("Students", item.students)
                    )
                    .foregroundStyle(by: .value("Group", item.group))
                    .position(by: .value("Group", item.group))

                } else {
                    BarMark(
                        x: .value("Month", item.month),
                        y: .value("Students", item.students)
                    )
                    .foregroundStyle(by: .value("Group", item.group))
                }
            }
        }
        .padding()
    }
}

#Preview {
    Lab3View()
}
