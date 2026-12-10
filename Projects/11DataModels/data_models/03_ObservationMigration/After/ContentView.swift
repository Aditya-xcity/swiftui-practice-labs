//
//  ContentView.swift
//  data_models
//

import SwiftUI
import Observation
@Observable
final class CounterStore {
    var count = 0
}

struct ContentView: View {
    @State private var store = CounterStore()
    var body: some View {
        VStack(spacing: 20) {
            CounterEditor(store: store)
            CounterSummary()
        }
        .environment(store)
    }
}
struct CounterEditor: View {
    @Bindable var store: CounterStore
    var body: some View {
        Stepper("Count: \(store.count)", value: $store.count)
            .padding()
    }
}
struct CounterSummary: View {
    @Environment(CounterStore.self) private var store: CounterStore
    var body: some View { Text("Total: \(store.count)") }
}
