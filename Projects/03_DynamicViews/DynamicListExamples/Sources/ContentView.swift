import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Learning categories") { LearningCategoriesView() }
                NavigationLink("Menu items") { MenuItemsView() }
                NavigationLink("Movie cards") { MovieCardsView() }
                NavigationLink("Workout schedule") { WorkoutScheduleView() }
            }
            .navigationTitle("Dynamic View Examples")
        }
    }
}

#Preview {
    ContentView()
}
