//
//  ShoppingStore.swift
//  data_models
//

import Foundation
import Observation

@Observable
final class ShoppingStore {
    var items: [Item] = [] { didSet { save() } }
    private let fileURL = URL.documentsDirectory.appending(path: "shopping.json")
    init() {
        if let data = try? Data(contentsOf: fileURL),
           let savedItems = try? JSONDecoder().decode([Item].self, from: data) {
            items = savedItems
        }
    }
    private func save() {
        do {
            let data = try JSONEncoder().encode(items)
            try data.write(to: fileURL, options: .atomic)
        } catch { print("Save failed: \(error)") }
    }
}
