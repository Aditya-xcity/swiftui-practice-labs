import SwiftUI

struct Employee: Identifiable {
    let id = UUID()
    var name: String
    var icon: String
    var children: [Employee]?
}

struct CompanyHierarchyView: View {

    let employee: [Employee] = [
        Employee(
            name: "Rohan Mehta (CEO)",
            icon: "crown.fill",
            children: [
                Employee(
                    name: "Priya Nair (Manager)",
                    icon: "person.2.fill",
                    children: [
                        Employee(
                            name: "Aman Kapoor",
                            icon: "person.fill",
                            children: nil
                        ),
                        Employee(
                            name: "Kiran Das",
                            icon: "person.fill",
                            children: nil
                        ),
                    ]
                ),
                Employee(
                    name: "Sanjay Rao (Manager)",
                    icon: "person.2.fill",
                    children: nil
                ),
                Employee(
                    name: "Neha Iyer (Manager)",
                    icon: "person.2.fill",
                    children: nil
                ),
            ]
        )
    ]

    var body: some View {
        List {
            Section {
                OutlineGroup(employee, children: \.children) { item in
                    Label(item.name, systemImage: item.icon)
                }
            } header: {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Company")
                        .font(.title)
                        .bold()
                        .foregroundStyle(.primary)

                    Text("ORGANIZATION CHART")
                        .foregroundStyle(.secondary)
                }

            }
        }
    }

}

#Preview {
    CompanyHierarchyView()
}
