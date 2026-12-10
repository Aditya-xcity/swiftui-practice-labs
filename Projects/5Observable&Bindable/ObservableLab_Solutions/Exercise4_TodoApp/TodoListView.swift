//
//  TodoListView.swift
//  ObservableLab_Solutions
//

import SwiftUI

struct TodoListView: View
{
    @State private var store = TodoStore()
    @State private var newTitle = ""

    var body: some View
    {
        NavigationStack
        {
            VStack
            {
                Picker("Filter", selection: $store.filter)
                {
                    ForEach(TodoFilter.allCases)
                    { filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                List
                {
                    ForEach(store.filteredItems)
                    { item in
                        TodoRow(item: item)
                    }
                    .onDelete(perform: store.delete)
                }

                HStack
                {
                    TextField("New task", text: $newTitle)
                        .textFieldStyle(.roundedBorder)

                    Button("Add")
                    {
                        store.add(newTitle)
                        newTitle = ""
                    }
                    .disabled(newTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                .padding()
            }
            .navigationTitle("\(store.remainingCount) tasks remaining")
        }
    }
}


#Preview
{
    TodoListView()
}
