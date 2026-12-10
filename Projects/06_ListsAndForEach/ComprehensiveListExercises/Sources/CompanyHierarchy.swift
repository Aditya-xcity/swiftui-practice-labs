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
            name: "Employee 1 (CEO)",
            icon: "crown.fill",
            children: [
                Employee(
                    name: "Employee 2 (Manager)",
                    icon: "person.2.fill",
                    children: [
                        Employee(
                            name: "Employee 3",
                            icon: "person.fill",
                            children: nil
                        ),
                        Employee(
                            name: "Employee 4",
                            icon: "person.fill",
                            children: nil
                        ),
                    ]
                ),
                Employee(
                    name: "Employee 5 (Manager)",
                    icon: "person.2.fill",
                    children: nil
                ),
                Employee(
                    name: "Employee 6 (Manager)",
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
