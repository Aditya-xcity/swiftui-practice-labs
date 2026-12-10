//
//  Lab2View.swift
//  Charts_solution
//

import SwiftUI
import Charts

struct Temperature: Identifiable {
    let id = UUID()
    let time: String
    let value: Double
    let room: String
}

struct Lab2View: View {

    let temperatures = [
        Temperature(time: "9 AM", value: 22, room: "Room 1"),
        Temperature(time: "10 AM", value: 25, room: "Room 1"),
        Temperature(time: "11 AM", value: 27, room: "Room 1"),
        Temperature(time: "12 PM", value: 29, room: "Room 1"),

        Temperature(time: "9 AM", value: 20, room: "Room 2"),
        Temperature(time: "10 AM", value: 23, room: "Room 2"),
        Temperature(time: "11 AM", value: 24, room: "Room 2"),
        Temperature(time: "12 PM", value: 26, room: "Room 2")
    ]

    var body: some View {

        VStack {
            Text("Sensor Temperatures")
                .font(.title)

            Chart(temperatures) { item in
                LineMark(
                    x: .value("Time", item.time),
                    y: .value("Temperature", item.value)
                )
                .foregroundStyle(by: .value("Room", item.room))
            }
        }
        .padding()
    }
}

#Preview {
    Lab2View()
}
