import SwiftUI

struct StudyTask: Identifiable, Codable {
    var id = UUID()
    var title: String
    var isComplete = false
}

struct ContentView: View {
    @AppStorage("studyTasks") private var savedTasks = Data()
    @AppStorage("profileName") private var name = "Aditya Bhardwaj"
    @AppStorage("profileEmail") private var email = "user@example.com"
    @State private var tasks = [
        StudyTask(title: "Complete SwiftUI Assignment"),
        StudyTask(title: "Practice TabView"),
        StudyTask(title: "Submit Project"),
    ]
    @State private var showingProfile = false
    private var remainingCount: Int { tasks.filter { !$0.isComplete }.count }

    var body: some View {
        TabView {
            Tab("Today", systemImage: "calendar") {
                NavigationStack {
                    List {
                        Section("Overview") {
                            LabeledContent("Remaining tasks", value: "\(remainingCount)")
                            LabeledContent("Completed", value: "\(tasks.count - remainingCount)")
                        }
                        Section("Up next") {
                            ForEach(tasks.filter { !$0.isComplete }) { task in
                                Label(task.title, systemImage: "circle")
                            }
                            if remainingCount == 0 { Text("All tasks completed.") }
                        }
                    }
                    .navigationTitle("Today")
                }
            }
            Tab("Tasks", systemImage: "checklist") {
                NavigationStack {
                    List($tasks) { $task in
                        NavigationLink {
                            Form {
                                Text(task.title).font(.headline)
                                Toggle("Completed", isOn: $task.isComplete)
                            }
                            .navigationTitle("Task Detail")
                        } label: {
                            Label(task.title, systemImage: task.isComplete ? "checkmark.circle.fill" : "circle")
                        }
                    }
                    .navigationTitle("My Tasks")
                }
            }
            .badge(remainingCount)
            Tab("Messages", systemImage: "message") {
                NavigationStack {
                    ContentUnavailableView(
                        "No Messages", systemImage: "message", description: Text("You have no new messages.")
                    )
                    .navigationTitle("Messages")
                }
            }
            Tab("Profile", systemImage: "person.circle.fill") {
                NavigationStack {
                    Form {
                        LabeledContent("Name", value: name)
                        LabeledContent("Email", value: email)
                    }
                    .navigationTitle("Profile")
                    .toolbar { Button("Edit") { showingProfile = true } }
                    .sheet(isPresented: $showingProfile) {
                        EditProfileView(name: $name, email: $email)
                    }
                }
            }
        }
        .onAppear {
            if let restored = try? JSONDecoder().decode([StudyTask].self, from: savedTasks) {
                tasks = restored
            }
        }
        .onChange(of: tasks.map { $0.isComplete }) {
            if let data = try? JSONEncoder().encode(tasks) { savedTasks = data }
        }
    }
}

struct EditProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var name: String
    @Binding var email: String
    @State private var draftName = ""
    @State private var draftEmail = ""

    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $draftName)
                TextField("Email", text: $draftEmail)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
            }
            .navigationTitle("Edit Profile")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        name = draftName.trimmingCharacters(in: .whitespacesAndNewlines)
                        email = draftEmail.trimmingCharacters(in: .whitespacesAndNewlines)
                        dismiss()
                    }
                    .disabled(
                        draftName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                            || !draftEmail.contains("@"))
                }
            }
            .onAppear {
                draftName = name
                draftEmail = email
            }
        }
    }
}

#Preview { ContentView() }
