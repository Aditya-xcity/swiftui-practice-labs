//
//  TodoModels.swift
//  ObservableLab_Solutions
//

import Observation

enum TodoFilter: String, CaseIterable, Identifiable
{
    case all = "All"
    case active = "Active"
    case done = "Done"

    var id: String { rawValue }
}

@Observable
class TodoItem: Identifiable
{
    let id = UUID()
    var title: String
    var isDone = false

    init(title: String)
    {
        self.title = title
    }
}

@Observable
class TodoStore
{
    var items: [TodoItem] = []
    var filter: TodoFilter = .all

    func add(_ title: String)
    {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        items.append(TodoItem(title: trimmed))
    }

    func delete(at offsets: IndexSet)
    {
        let visibleItems = filteredItems
        let idsToDelete = Set(offsets.map { visibleItems[$0].id })
        items.removeAll { idsToDelete.contains($0.id) }
    }

    var remainingCount: Int
    {
        items.filter { !$0.isDone }.count
    }

    var filteredItems: [TodoItem]
    {
        switch filter
        {
        case .all:
            return items
        case .active:
            return items.filter { !$0.isDone }
        case .done:
            return items.filter { $0.isDone }
        }
    }
}
