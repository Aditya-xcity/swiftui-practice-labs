import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Contacts") { ContactListView() }
                NavigationLink("Movies") { MovieListView() }
                NavigationLink("Student names") { StudentNamesView() }
                NavigationLink("Shopping list") { ShoppingListView() }
                NavigationLink("Expense tracker") { ExpenseTrackerView() }
                NavigationLink("Frequently asked questions") { FAQView() }
                NavigationLink("Controlled expansion") { ControlledExpansionView() }
                NavigationLink("Timetable") { TimetableView() }
                NavigationLink("Company hierarchy") { CompanyHierarchyView() }
                NavigationLink("Book library") { BookLibraryView() }
            }
            .navigationTitle("List Exercises")
        }
    }
}

#Preview {
    ContentView()
}
