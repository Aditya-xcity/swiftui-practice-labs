import SwiftUI

struct NavigationPathDemo: View {
    @State private var path = NavigationPath()
    var body: some View {
        NavigationStack(path: $path) {
            List(1...5, id: \.self) { item in
                Button("Item \(item)") { path.append("\(item)") }
            }
            .navigationTitle("Navigation Path")
            .navigationDestination(for: String.self) { item in Text("Item \(item)") }
        }
    }
}

#Preview { NavigationPathDemo() }
