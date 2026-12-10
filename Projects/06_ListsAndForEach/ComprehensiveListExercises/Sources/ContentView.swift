import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Contacts") { StudentContactsView() }
                NavigationLink("Students") { StudentNames() }
                NavigationLink("Shopping") { ShoppingList() }
                NavigationLink("Expenses") { ExpenseTracker() }
                NavigationLink("Movies") { MovieListView() }
                NavigationLink("Timetable") { TimetableView() }
                NavigationLink("FAQ") { FAQ() }
                NavigationLink("Company hierarchy") { CompanyHierarchyView() }
                NavigationLink("Top students") { ToppersView() }
                NavigationLink("Controlled expansion") { ControlledExpansion() }
            }
            .navigationTitle("Lists and Disclosure")
        }
    }
}

#Preview { ContentView() }
