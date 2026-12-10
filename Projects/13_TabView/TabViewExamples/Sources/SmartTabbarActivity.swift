import SwiftUI

struct SmartTabBar: View {

    var body: some View {
        TabView {
            Tab("Today", systemImage: "doc.text.image") {
                Text("Today's Overview")
                    .font(.largeTitle)
            }

            Tab("Tasks", systemImage: "checklist") {
                Text("My Tasks")
                    .font(.largeTitle)
                List {
                    Text("Complete SwiftUI Assignment")
                    Text("Practice TabView")
                    Text("Submit Project")
                }
            }
            .badge(3)

            Tab("Messages", systemImage: "message") {
                ContentUnavailableView("No Messages", systemImage: "message")
            }

            Tab("Profile", systemImage: "person.fill") {
                ProfileView()
            }
        }
    }
}

#Preview {
    SmartTabBar()
}
