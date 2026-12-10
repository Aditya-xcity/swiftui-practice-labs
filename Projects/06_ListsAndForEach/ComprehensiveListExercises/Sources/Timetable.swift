import SwiftUI

struct TimetableSubject: Identifiable {
    var id = UUID()
    var subjectName: String
    var time: String
}

struct TimetableDay: Identifiable {
    var id = UUID()
    var day: String
    var subjects: [TimetableSubject]
}

struct TimetableView: View {

    let schedule: [TimetableDay] = [
        TimetableDay(
            day: "Monday",
            subjects: [
                TimetableSubject(subjectName: "Maths", time: "9:00 AM"),
                TimetableSubject(subjectName: "English", time: "10:00 AM"),
            ]),
        TimetableDay(
            day: "Tuesday",
            subjects: [
                TimetableSubject(subjectName: "Science", time: "9:00 AM"),
                TimetableSubject(subjectName: "History", time: "10:00 AM"),
            ]),
        TimetableDay(
            day: "Wednesday",
            subjects: [
                TimetableSubject(subjectName: "Physics", time: "9:00 AM"),
                TimetableSubject(subjectName: "Chemistry", time: "10:00 AM"),
            ]),
        TimetableDay(
            day: "Thursday",
            subjects: [
                TimetableSubject(subjectName: "Computer", time: "9:00 AM"),
                TimetableSubject(subjectName: "English", time: "10:00 AM"),
            ]),
        TimetableDay(
            day: "Friday",
            subjects: [
                TimetableSubject(subjectName: "Maths", time: "9:00 AM"),
                TimetableSubject(subjectName: "Sports", time: "10:00 AM"),
            ]),
    ]

    @State private var selectedDay: String? = nil

    var body: some View {
        List {
            Section {
                ForEach(schedule) { day in
                    DisclosureGroup(
                        isExpanded: Binding(
                            get: {
                                selectedDay == day.day
                            },
                            set: {
                                selectedDay = $0 ? day.day : nil
                            }
                        )
                    ) {
                        ForEach(day.subjects) { item in
                            HStack {
                                Text(item.subjectName)

                                Spacer()

                                Text(item.time)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    } label: {
                        Text(day.day)
                    }
                }
            } header: {
                Text("Timetable")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.primary)
            } footer: {
                Text("Only one day stays open at a time")
            }
        }
    }
}

#Preview {
    TimetableView()
}
