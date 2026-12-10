import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Sheets") { LearnSheets() }
                NavigationLink("Alerts") { LearnAlerts() }
                NavigationLink("Popover") { LearnPopover() }
                NavigationLink("Presentation sizes") { LearnPresentationDetents() }
            }
            .navigationTitle("Presentations")
        }
    }
}

#Preview { ContentView() }
