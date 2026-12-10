//
//  TodoRow.swift
//  ObservableLab_Solutions
//

import SwiftUI

struct TodoRow: View
{
    @Bindable var item: TodoItem

    var body: some View
    {
        HStack
        {
            Toggle("Done", isOn: $item.isDone)
                .labelsHidden()

            TextField("Task", text: $item.title)
        }
    }
}
