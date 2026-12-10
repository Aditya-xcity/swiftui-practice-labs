import SwiftUI

struct StudentRegistrationFormView: View {
    @State private var cohortNumber = 1
    @State private var teamNumber = 1
    @State private var name = ""
    @State private var admissionNumber = ""
    @State private var isCoreBranchStudent = false

    var body: some View {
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
                TextField("Name", text: $name)
                TextField("Admission number", text: $admissionNumber)
                Toggle("Core branch student?", isOn: $isCoreBranchStudent)
                NavigationLink("Specialization") {
                    SpecializationListView()
                }
            }
        }
        .navigationTitle("Registration Form")
    }
}

struct SpecializationListView: View {
    private let specializations = [
        "None", "Machine Learning", "Data Science", "Cyber Security",
    ]

    var body: some View {
        List(specializations, id: \.self) { specialization in
            Text(specialization)
        }
        .navigationTitle("Specialization")
    }
}

#Preview {
    NavigationStack {
        StudentRegistrationFormView()
    }
}
