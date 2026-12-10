import SwiftUI

@main
struct ObservableLabEnvironmentApp: App {
    @State private var settings = AppSettings()
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                List {
                    NavigationLink("Counter") { CounterView() }
                    NavigationLink("Profile editor") { ProfileScreen() }
                    NavigationLink("Shared profile") { ProfileViewsDemo() }
                    NavigationLink("To-do list") { TodoListView() }
                    NavigationLink("Environment settings") { RootTabView() }
                    NavigationLink("Shopping cart") { CartView() }
                }
                .navigationTitle("Observation")
            }
            .environment(settings)
        }
    }
}
