import SwiftUI

struct Contact: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let phone: String
    let city: String
}

struct ContactsView: View {
    let contacts = [
        Contact(name: "Aman Verma", phone: "000-000-0001", city: "Delhi"),
        Contact(name: "Priya Singh", phone: "000-000-0002", city: "Lucknow"),
        Contact(name: "Rohit Sharma", phone: "000-000-0003", city: "Meerut"),
        Contact(name: "Sana Khan", phone: "000-000-0004", city: "Saharanpur"),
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
