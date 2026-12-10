import SwiftUI

struct StudentContactsView: View {

    var body: some View {
        List {
            Section {
                Label("Aarav Sharma", systemImage: "person.fill")
                Label("Diya Verma", systemImage: "person.fill")
                Label("Kabir Singh", systemImage: "person.fill")
                Label("Meera Singhania", systemImage: "person.fill")
                Label("Rohan Gupta", systemImage: "person.fill")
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
