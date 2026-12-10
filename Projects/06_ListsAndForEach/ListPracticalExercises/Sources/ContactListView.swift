import SwiftUI

struct Contact: Identifiable {
    let id = UUID()
    let name: String
    init(_ name: String){
        self.name = name
    }
}

struct ContactListView: View {
    var Contacts = [Contact("Contact 1"), Contact("Contact 2"), Contact("Contact 3"), Contact("Contact 4")]
    var body: some View {
        NavigationView{
            List {
                ForEach(Contacts){ contact in
                    Label(contact.name, systemImage: "person.fill")
                }
            }
            .listStyle(.plain)
            .navigationTitle("Contacts")
        }
        .background(.white)
    }
}

#Preview {
    ContactListView()
}
