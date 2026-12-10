import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Custom back button") { BackButtonRoot() }
                NavigationLink("Navigation path") { PathDemo() }
                NavigationLink("Control navigation path") { PathControlDemo() }
                NavigationLink("Full-screen photo") { FullScreenPhoto() }
            }
            .navigationTitle("Navigation Path Examples")
        }
    }
}

#Preview {
    ContentView()
}
