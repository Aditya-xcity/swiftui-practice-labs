import SwiftUI

struct Contact: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let phone: String
    let city: String
}

struct ContactsView: View {
    let contacts = [
        Contact(name: "Contact 1", phone: "Not provided", city: "Delhi"),
        Contact(name: "Contact 2", phone: "Not provided", city: "Lucknow"),
        Contact(name: "Contact 3", phone: "Not provided", city: "Meerut"),
        Contact(name: "Contact 4", phone: "Not provided", city: "Saharanpur"),
    ]

    var body: some View {
        NavigationStack {
            List(contacts) { contact in
                NavigationLink(value: contact) {
                    Text(contact.name)
                }
            }
            .navigationTitle("Contacts")
            .navigationDestination(for: Contact.self) { contact in
                ContactDetailView(contact: contact)
            }
        }
    }
}

struct ContactDetailView: View {
    let contact: Contact

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "person.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue)

            Text(contact.name)
                .font(.largeTitle)
                .bold()

            Text("Phone: \(contact.phone)")
            Text("City: \(contact.city)")
        }
        .font(.title3)
        .padding()
        .navigationTitle(contact.name)
    }
}

#Preview {
    ContactsView()
}
