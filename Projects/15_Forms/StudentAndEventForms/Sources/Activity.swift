import SwiftUI

struct ActivityFormView: View {
    @State private var eventName = ""
    @State private var eventDescription = ""
    @State private var eventType = "Workshop"
    @State private var startDate = Date()
    @State private var endDate = Date()
    @State private var coordinatorName = ""
    @State private var visibility = "Public"

    var body: some View {
        Form {
                Section("Event Details") {
                    TextField("Title", text: $eventName)

                    TextField("Overview", text: $eventDescription)

                    Picker("Event Type", selection: $eventType) {
                        Text("Workshop").tag("Workshop")
                        Text("Meet-Up").tag("Meet-Up")
                    }
                    .pickerStyle(.segmented)
                }

                Section("Schedule") {
                    DatePicker(
                        "Start Date", selection: $startDate, displayedComponents: [.date, .hourAndMinute])
                    DatePicker(
                        "End Date", selection: $endDate, in: startDate...,
                        displayedComponents: [.date, .hourAndMinute])
                }

                Section("Coordinators") {
                    TextField("Add coordinator name", text: $coordinatorName)
                }

                Section("Event Visibility") {
                    Picker("Visibility", selection: $visibility) {
                        Text("Public").tag("Public")
                        Text("Private").tag("Private")
                    }
                    .pickerStyle(.segmented)
                }
        }
        .onChange(of: startDate) { if endDate < startDate { endDate = startDate } }
        .navigationTitle("New Event")
    }
}

#Preview {
    ActivityFormView()
}
