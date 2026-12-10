import SwiftUI

struct ContentView: View {
    @State private var isFavorite = false
    @State private var showingAdded = false

    var body: some View {
        NavigationStack {
            Text("Graphic Era University")
                .navigationTitle("Placement")
                .toolbar {
                    ToolbarItemGroup(placement: .topBarTrailing) {
                        ShareLink(item: "Graphic Era University — Placement")
                        Button("Favorite", systemImage: isFavorite ? "heart.fill" : "heart") {
                            isFavorite.toggle()
                        }
                        .accessibilityValue(isFavorite ? "Selected" : "Not selected")
                        Button("Add", systemImage: "plus") { showingAdded = true }
                    }
                }
                .alert("Placement saved", isPresented: $showingAdded) {
                    Button("OK", role: .cancel) {}
                }
        }
    }
}

#Preview { ContentView() }
