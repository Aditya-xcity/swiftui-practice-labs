import SwiftUI

struct TaskOverviewView: View {
    var body: some View {
        Text("Today's Overview")
            .font(.title)
    }
}

struct TaskItem: Identifiable {
    var id = UUID()
    var name: String
    var details: String
    init(_ name: String, _ details: String) {
        self.name = name
        self.details = details
    }
}

private let tasks = [
    TaskItem("Complete SwiftUI Assignment", "Complete SwiftUI Assignment"),
    TaskItem("Practice TabView", "Practice TabView"),
    TaskItem("Submit Project", "Submit Project"),
]

struct TaskListView: View {
    var body: some View {
        NavigationStack {
            List {
                ForEach(tasks) { task in
                    NavigationLink(task.name) {
                        TaskDetailView(task: task)
                    }
                }
            }
            .navigationTitle("My Tasks")
        }
    }
}

struct TaskDetailView: View {
    var task: TaskItem
    var body: some View {
        Text(task.details)
            .font(.title)
            .bold()
    }
}

struct TaskTabsView: View {
    var body: some View {
        TabView {
            Tab("Today", systemImage: "calendar") {
                TaskOverviewView()
            }
            Tab("Tasks", systemImage: "checklist") {
                TaskListView()
            }
            .badge(Text("3"))
            Tab("Messages", systemImage: "message.fill"){

            }
            Tab("Profile", systemImage: "person.circle.fill"){

            }
        }
    }
}

#Preview {
    TaskTabsView()
}
