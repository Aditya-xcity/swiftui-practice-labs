import SwiftUI

struct StudentContactsView: View {

    var body: some View {
        List {
            Section {
                Label("Student 1", systemImage: "person.fill")
                Label("Student 2", systemImage: "person.fill")
                Label("Student 3", systemImage: "person.fill")
                Label("Student 4", systemImage: "person.fill")
                Label("Student 5", systemImage: "person.fill")
            } header: {
                Text("Contacts")
                    .font(.title)
                    .foregroundStyle(.primary)
                    .bold()
            }
        }
    }
}

#Preview {
    StudentContactsView()
}
