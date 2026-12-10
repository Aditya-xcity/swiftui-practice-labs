import SwiftUI

struct ChartsHomeView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Canteen sales") { Lab1View() }
                NavigationLink("Sensor temperatures") { Lab2View() }
                NavigationLink("Student enrollment") { Lab3View() }
                NavigationLink("Temperature selection") { Lab4View() }
                NavigationLink("Student budget") { Lab5View() }
            }
            .navigationTitle("Charts")
        }
    }
}
