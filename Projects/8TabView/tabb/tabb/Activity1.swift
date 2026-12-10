//
//  Activity1.swift
//  tabb
//

// Create a bottom tab bar with four tabs: today, tasks, messages, profile with badges
// tasks is a listview
// each task is a detail view
// profile - name image description edit button then list account settings

import SwiftUI

struct Today: View {
    var body: some View {
        Text("Today's Overview")
            .font(.title)
    }
}

struct Task: Identifiable {
    var id = UUID()
    var name: String
    var desc: String
    init(_ name: String, _ desc: String){
        self.name = name
        self.desc = desc
    }
}

var Tasks = [Task("Complete SwiftUI Assignment", "Complete SwiftUI Assignment"),
             Task("Practice TabView", "Practice TabView"),
             Task("Submit Project", "Submit Project")]

struct TasksView: View {
    var body: some View {
        NavigationStack {
            List{
                ForEach(Tasks){ task in
                    NavigationLink(task.name){
                        TaskDetailView(task: task)
                    }
                }
            }
            .navigationTitle("My Tasks")
        }
    }
}

struct TaskDetailView: View {
    var task: Task
    var body: some View {
        Text(task.desc)
            .font(.title)
            .bold()
    }
}

struct Activity1: View {
    var body: some View {
        TabView {
            Tab("Today", systemImage: "calendar") {
                Today()
            }
            Tab("Tasks", systemImage: "checklist"){
                TasksView()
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
    Activity1()
}
