import SwiftUI

struct PathDemo2: View {

    @State private var path = NavigationPath()

    let items = ["Pizza", "Burger", "Pasta", "Sandwich"]

    var body: some View {

        NavigationStack(path: $path) {

            VStack {

                List(items, id: \.self) { item in

                    Button("Item \(item)") {
                        path.append(item)
                    }
                }
            }
            .navigationTitle("Home")
            .navigationDestination(for: String.self) { item in

                Text("Item \(item)")
                    .navigationTitle(item)
            }
        }
    }
}

#Preview {
    PathDemo2()
}
