import SwiftUI

struct TabExamplesView: View {
    var body: some View {
        List {
            NavigationLink("Pages") { PageStyleView() }
            NavigationLink("Store tabs") { Games() }

        }
        .navigationTitle("Tab Examples")
    }
}
