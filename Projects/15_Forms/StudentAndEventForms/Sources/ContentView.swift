import SwiftUI

struct ContentView: View {
    @State private var cohortNumber = 1
    @State private var teamNumber = 2
    @State private var studentName = ""
    @State private var rollNumber = ""
    @State private var isCoreBranch = false
    @State private var specialization = "None"

    let specializations = [
        "AI & ML", "Data Science", "Cybersecurity", "Cloud Computing", "IoT", "None",
    ]

    var body: some View {
        NavigationStack {
            Form {
                Section("Basic Details") {
                    Picker("Cohort", selection: $cohortNumber) {
                        ForEach(1...3, id: \.self) { cohort in
                            Text("\(cohort)")
                        }
                    }
                    Picker("Team", selection: $teamNumber) {
                        ForEach(1...25, id: \.self) { team in
                            Text("\(team)")
                        }
                    }
                }

                Section("Student Details") {
                    TextField("Full Name", text: $studentName)
                    TextField("Roll Number", text: $rollNumber)

                    Toggle("Core branch student?", isOn: $isCoreBranch)

                    Picker("Specialization", selection: $specialization) {
                        ForEach(specializations, id: \.self) { spec in
                            Text(spec)
                        }
                    }
                    .pickerStyle(.navigationLink)
                }
            }
            .navigationTitle("Student Details")
            .toolbar {
                NavigationLink("New Event") { ActivityFormView() }
                NavigationLink("Specialization List") {
                    StudentRegistrationFormView()
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
