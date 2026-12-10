import SwiftUI

struct NavigationHomeView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Fruit guide") { FruitListView() }
                NavigationLink("Contacts") { ContactsView() }
                NavigationLink("Library") { CategoryListView() }
                NavigationLink("Checkout") { CartView() }
                NavigationLink("Courses") { CourseListView() }
            }
            .navigationTitle("Navigation")
        }
    }
}
