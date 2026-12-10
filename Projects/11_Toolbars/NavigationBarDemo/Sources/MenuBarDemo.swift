import SwiftUI

struct MenuBarDemo: View {
    @State private var sortAscending = true
    private let subjects = ["SwiftUI", "Navigation", "State", "Toolbars"]
    var body: some View {
        NavigationStack {
            List(subjects.sorted(by: { sortAscending ? $0 < $1 : $0 > $1 }), id: \.self) { Text($0) }
                .navigationTitle("Topics")
                .toolbar {
                    Menu("Sort", systemImage: "arrow.up.arrow.down") {
                        Button("A to Z") { sortAscending = true }
                        Button("Z to A") { sortAscending = false }
                    }
                }
        }
    }
}

#Preview { MenuBarDemo() }
