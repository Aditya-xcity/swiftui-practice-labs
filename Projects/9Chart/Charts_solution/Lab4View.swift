//
//  Lab4View.swift
//  Charts_solution
//

import SwiftUI
import Charts

struct DayTemperature: Identifiable {
    let id = UUID()
    let day: Int
    let temperature: Double
}

struct Lab4View: View {

    @State private var selectedDay: Int?

    let temperatures = [
        DayTemperature(day: 1, temperature: 20.0),
        DayTemperature(day: 2, temperature: 22.0),
        DayTemperature(day: 3, temperature: 21.0),
        DayTemperature(day: 4, temperature: 24.0),
        DayTemperature(day: 5, temperature: 23.0),
        DayTemperature(day: 6, temperature: 25.0),
        DayTemperature(day: 7, temperature: 26.0),
        DayTemperature(day: 8, temperature: 24.0),
        DayTemperature(day: 9, temperature: 27.0),
        DayTemperature(day: 10, temperature: 28.0)
    ]

    var body: some View {

        VStack {
            Text("Temperature by Day")
                .font(.title)

            if let selectedDay = selectedDay {
                Text("Selected day: \(selectedDay)")
            }

            Chart(temperatures) { item in
                LineMark(
                    x: .value("Day", item.day),
                    y: .value("Temperature", item.temperature)
                )
            }
            .chartXSelection(value: $selectedDay)
        }
        .padding()
    }
}

#Preview {
    Lab4View()
}
