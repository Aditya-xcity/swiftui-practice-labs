import SwiftUI

struct Country: Hashable {
    let name: String
    let capital: String
}

struct ContentView: View {
    var body: some View {
        TabView {
            CountriesView()
                .tabItem { Label("Countries", systemImage: "globe") }

            TodoView()
                .tabItem { Label("To-Do", systemImage: "checklist") }
        }
    }
}

struct CountriesView: View {
    let countries = [
        Country(name: "India", capital: "New Delhi"),
        Country(name: "Japan", capital: "Tokyo"),
        Country(name: "France", capital: "Paris"),
        Country(name: "Germany", capital: "Berlin"),
        Country(name: "Italy", capital: "Rome"),
        Country(name: "Canada", capital: "Ottawa"),
        Country(name: "Australia", capital: "Canberra"),
        Country(name: "Brazil", capital: "Brasília"),
        Country(name: "Nepal", capital: "Kathmandu"),
        Country(name: "Thailand", capital: "Bangkok"),
    ]

    private let teal = Color(red: 0.0, green: 0.30, blue: 0.32)

    var body: some View {
        NavigationStack {
            List(countries, id: \.name) { country in
                NavigationLink(value: country) {
                    Text(country.name)
                }
            }
            .navigationTitle("Countries")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: Country.self) { country in
                CountryDetailView(country: country, teal: teal)
            }
            .toolbarBackground(teal, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
        .tint(.white)
    }
}

struct CountryDetailView: View {
    let country: Country
    let teal: Color

    var body: some View {
        Text("Welcome to \(country.name)!")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    VStack(spacing: 2) {
                        Text(country.name).font(.headline)
                        Text(country.capital).font(.caption)
                    }
                    .foregroundStyle(.white)
                }
            }
            .toolbarBackground(teal, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

struct ToolbarTask: Identifiable {
    let id = UUID()
    let title: String
}

struct TodoView: View {
    @State private var tasks = ["Study SwiftUI", "Finish assignment", "Practice coding"].map {
        ToolbarTask(title: $0)
    }
    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(tasks) { task in
                    Text(task.title)
                }
                .onDelete { offsets in
                    tasks.remove(atOffsets: offsets)
                }
            }
            .navigationTitle("To-Do List")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAdd) {
                AddTaskView { task in
                    tasks.append(ToolbarTask(title: task))
                }
            }
        }
    }
}

struct AddTaskView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var task = ""
    let onAdd: (String) -> Void

    var body: some View {
        NavigationStack {
            Form {
                TextField("Enter a task", text: $task)
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        onAdd(task.trimmingCharacters(in: .whitespacesAndNewlines))
                        dismiss()
                    }
                    .disabled(task.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}

#Preview { ContentView() }
