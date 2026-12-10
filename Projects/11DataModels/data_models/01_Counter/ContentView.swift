//
//  ContentView.swift
//  data_models
//

import SwiftUI

struct StepperRow: View {
    let title: String
    @Binding var value: Int
    var body: some View {
        HStack {
            Text(title)
            Spacer()
            Button("-") { value -= 1 }
            Text("\(value)")
            Button("+") { value += 1 }
        }
        .buttonStyle(.bordered)
    }
}
struct ContentView: View {
    @State private var firstCount = 0
    @State private var secondCount = 0
    @State private var thirdCount = 0
    var body: some View {
        VStack(spacing: 20) {
            StepperRow(title: "First", value: $firstCount)
            StepperRow(title: "Second", value: $secondCount)
            StepperRow(title: "Third", value: $thirdCount)
            Text("Total: \(firstCount + secondCount + thirdCount)")
                .font(.title)
        }.padding()
    }
}
