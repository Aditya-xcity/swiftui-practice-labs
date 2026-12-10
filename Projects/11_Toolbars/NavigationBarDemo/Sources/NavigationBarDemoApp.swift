import SwiftUI

@main
struct NavigationBarDemoApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Placement", systemImage: "graduationcap") { ContentView() }
                Tab("Cart", systemImage: "cart") { BottomBarDemo() }
                Tab("Topics", systemImage: "list.bullet") { MenuBarDemo() }
            }
        }
    }
}
