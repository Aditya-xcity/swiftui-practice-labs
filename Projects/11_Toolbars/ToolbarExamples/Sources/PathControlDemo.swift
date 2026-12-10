import SwiftUI

struct PathControlDemo: View {

    @State private var path = NavigationPath()

    var body: some View {

        NavigationStack(path: $path) {

            VStack(spacing: 20) {

                Text("Home")

                Text("Screens Pushed: \(path.count)")

                Button("Push Screen") {
                    path.append("Screen \(path.count + 1)")
                }
            }
            .navigationTitle("Home")
            .navigationDestination(for: String.self) { name in
                DeepScreen(name: name, path: $path)
            }
        }
    }
}

struct DeepScreen: View {

    let name: String

    @Binding var path: NavigationPath

    var body: some View {

        VStack(spacing: 20) {

            Text(name)

            Text("Screens Pushed: \(path.count)")

            Button("Push Screen") {
                path.append("Screen \(path.count + 1)")
            }

            Button("Pop One") {
                if !path.isEmpty {
                    path.removeLast()
                }
            }

            Button("Pop to Root") {
                path = NavigationPath()
            }
        }
        .navigationTitle(name)
    }
}

#Preview {
    PathControlDemo()
}
