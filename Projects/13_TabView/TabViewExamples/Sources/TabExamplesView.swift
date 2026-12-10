import SwiftUI

struct TabExamplesView: View {
    var body: some View {
        List {
            NavigationLink("Pages") { PageStyleView() }
            NavigationLink("Store tabs") { TabView2App() }
            NavigationLink("Task tabs") { SmartTabBar() }
        }
        .navigationTitle("Tab Examples")
    }
}
