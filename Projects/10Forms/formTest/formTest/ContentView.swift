//
//  ContentView.swift
//  formTest
//

import SwiftUI

struct ContentView: View {
    @State var cohortNumber: Int = 1
    @State var teamNumber: Int = 1
    @State var name: String = ""
    @State var admNo: String = ""
    @State var isCore: Bool = false
    
    var body: some View {
        NavigationStack{
            Form {
                Section("Basic Details"){
                    Picker("Cohort", selection: $cohortNumber) {
                        ForEach(1...3, id:  \.self) { cohort in
                            Text("\(cohort)")
                        }
                    }
                    Picker("Team", selection: $teamNumber) {
                        ForEach(1...25, id:  \.self) { team in
                            Text("\(team)")
                        }
                    }
                }
                Section("Student Details"){
                    TextField("Name", text: $name)
                    TextField("Admission no.", text: $admNo)
                    Toggle("Core branch student?", isOn: $isCore)
                    NavigationLink("Specialization") {
                        Specialization()
                    }
                }
            }
            .formStyle(.automatic)
        }
    }
}


struct Specialization: View {
    var specializations: [String] = ["None", "Machine Learning", "Data Science", "Cyber Security"]
    var body: some View {
        List(specializations, id: \.self){ spec in
            Text(spec)
        }
        .navigationTitle("Specialization")
    }
}
/*
 TextField
 SecureField
 TextEditor
 Toggle
 Picker
 Slider/ Stepper
 DatePicker
 Button /Link
 
 
 
 
 struct ContentView: View {
     @State var cohortNumber: Int = 1
     @State var teamNumber: Int = 1
     @State var name: String = ""
     @State var admNo: String = ""
     @State var isCore: Bool = false
     @State var specialization: String = "None"
     var specializations: [String] = ["None", "Machine Learning", "Data Science", "Cyber Security"]
     var body: some View {
         NavigationStack{
             Form {
                 Section("Basic Details"){
                     Picker("Cohort", selection: $cohortNumber) {
                         ForEach(1...3, id:  \.self) { cohort in
                             Text("\(cohort)")
                         }
                     }
                     Picker("Team", selection: $teamNumber) {
                         ForEach(1...25, id:  \.self) { team in
                             Text("\(team)")
                         }
                     }
                 }
                 Section("Student Details"){
                     TextField("Name", text: $name)
                     TextField("Admission no.", text: $admNo)
                     Toggle("Core branch student?", isOn: $isCore)
                     Picker("Specialization", selection: $specialization) {
                         ForEach(specializations, id: \.self) { spec in
                             Text(spec)
                         }
                     }
                 }
             }
             .formStyle(.automatic)
         }
     }
 }
 */

#Preview {
    ContentView()
}
