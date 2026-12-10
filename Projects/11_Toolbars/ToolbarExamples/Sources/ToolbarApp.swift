import SwiftUI

@main
struct ToolbarApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                List {
                    NavigationLink("Countries and to-do") { ContentView() }
                    NavigationLink("Photo viewer") { FullScreenPhoto() }
                    NavigationLink("Back button") { BackButtonRoot() }
                    NavigationLink("Edit and discard") { EditScreen() }
                    NavigationLink("Navigation path") { NavigationPathDemo() }
                    NavigationLink("Path controls") { PathControlDemo() }
                    NavigationLink("Food path") { PathDemo() }
                    NavigationLink("Number path") { PathDemo2() }
                }
                .navigationTitle("Toolbars")
            }
        }
    }
}
