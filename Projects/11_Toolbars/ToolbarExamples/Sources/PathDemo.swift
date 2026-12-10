import SwiftUI

struct PathDemo: View {

    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                Text("Home")

                Button("Pizza") {
                    path.append("pizza")
                }
            }
            .navigationTitle("Home")
            .navigationDestination(for: String.self) { item in
                Text("Item \(item)")
            }
        }
    }
}

#Preview {
    PathDemo()
}
