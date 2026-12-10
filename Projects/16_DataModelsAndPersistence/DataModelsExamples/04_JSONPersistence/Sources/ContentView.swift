import SwiftUI

struct ContentView: View {
    @State private var store = ShoppingStore()
    var body: some View {
        NavigationStack {
            List {
                if let error = store.saveError { Text(error).foregroundStyle(.red) }
                ForEach($store.items) { $item in
                    VStack(alignment: .leading) {
                        TextField("Name", text: $item.name)
                        Toggle("Bought", isOn: $item.isBought)
                        Stepper("Quantity: \(item.quantity)", value: $item.quantity, in: 1...99)
                    }
                }.onDelete { store.items.remove(atOffsets: $0) }
            }
            .navigationTitle("Shopping List")
            .toolbar { Button("Add") { store.items.append(Item(name: "New item")) } }
        }
    }
}
