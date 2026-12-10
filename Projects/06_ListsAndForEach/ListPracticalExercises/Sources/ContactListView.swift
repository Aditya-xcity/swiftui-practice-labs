import SwiftUI

struct Contact: Identifiable {
    let id = UUID()
    let name: String
    init(_ name: String){
        self.name = name
    }
}

struct ContactListView: View {
    var Contacts = [Contact("Aditya Singhal"), Contact("Naitik Dhiman"), Contact("Priyanshu Sharma"), Contact("Rayyan Ul Haq")]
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
