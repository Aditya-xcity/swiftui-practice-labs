import SwiftUI

struct Employee: Identifiable {
    var id = UUID()
    var role: String
    var name: String
    var icon: String {
        if(role == "CEO") {
            return "crown.fill"
        }
        if(role == "Manager") {
            return "person.2.fill"
        }
        return "person.fill"
    }
    var iconColor: Color {
        if(role == "CEO") {
            return .yellow
        }
        if(role == "Manager") {
            return .blue
        }
        return .gray
    }
    var children: [Employee]?

    init(_ role: String, _ name: String, _ children: [Employee]?){
        self.role = role
        self.name = name
        self.children = children
    }
}

var team1: [Employee] = [Employee("Member", "Employee 1", nil),
                        Employee("Member", "Employee 2", nil)]
var team2: [Employee] = [Employee("Member", "Employee 3", nil),
                        Employee("Member", "Employee 4", nil),
                        Employee("Member", "Employee 5", nil)]
var team3: [Employee] = [Employee("Member", "Employee 6", nil),
                        Employee("Member", "Employee 7", nil)]
var managers: [Employee] = [Employee("Manager", "Employee 8", team1),
                            Employee("Manager", "Employee 9", team2),
                            Employee("Manager", "Employee 10", team3)]

struct CompanyHierarchyView: View {

    var company = [Employee("CEO", "Employee 11", managers)]
    var body: some View {
        NavigationView{
            Section{
                List{
                    OutlineGroup(company, children: \.children){ employee in
                        HStack{
                            Image(systemName: employee.icon)
                                .foregroundStyle(employee.iconColor)
                            Text("\(employee.name) \(employee.role == "Member" ? "" : "(\(employee.role))")")
                        }
                    }
                }
            }
            .navigationTitle("Company")
        }
    }
}

#Preview {
    CompanyHierarchyView()
}
