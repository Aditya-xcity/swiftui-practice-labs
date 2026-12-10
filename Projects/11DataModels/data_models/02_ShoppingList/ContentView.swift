//
//  ContentView.swift
//  data_models
//

import SwiftUI
struct ContentView: View {
    @State private var items = [Item(name: "Milk"), Item(name: "Bread")]
    var body: some View {
        NavigationStack {
            List {
                ForEach($items) { $item in
                    VStack(alignment: .leading) {
                        TextField("Name", text: $item.name)
                        Toggle("Bought", isOn: $item.isBought)
                        Stepper("Quantity: \(item.quantity)", value: $item.quantity, in: 1...99)
                    }
                }.onDelete { items.remove(atOffsets: $0) }
            }
            .navigationTitle("Shopping List")
            .toolbar { Button("Add") { items.append(Item(name: "New item")) } }
        }
    }
}
