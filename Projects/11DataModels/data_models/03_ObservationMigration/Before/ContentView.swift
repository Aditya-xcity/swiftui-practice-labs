//
//  ContentView.swift
//  data_models
//

import SwiftUI
import Combine
final class CounterStore: ObservableObject {
    @Published var count = 0
}

struct ContentView: View {
    @StateObject private var store = CounterStore()
    var body: some View {
        VStack(spacing: 20) {
            CounterEditor(store: store)
            CounterSummary()
        }
        .environmentObject(store)
    }
}
struct CounterEditor: View {
    @ObservedObject var store: CounterStore
    var body: some View {
        Stepper("Count: \(store.count)", value: $store.count)
            .padding()
    }
}
struct CounterSummary: View {
    @EnvironmentObject private var store: CounterStore
    var body: some View { Text("Total: \(store.count)") }
}
