//
//  q9.swift
//  UIExerice
//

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

var team1: [Employee] = [Employee("Member", "Antriksh Rana", nil),
                         Employee("Member", "Akhil Padiyar", nil)]
var team2: [Employee] = [Employee("Member", "Hrishabh Singh Negi", nil),
                         Employee("Member", "Saneep Singh", nil),
                         Employee("Member", "Ishant Singh Bisht", nil)]
var team3: [Employee] = [Employee("Member", "Aditya Bhardwaj", nil),
                         Employee("Member", "Piyush Kharola", nil)]
var managers: [Employee] = [Employee("Manager", "Priyanshu Sharma", team1),
                            Employee("Manager", "Naitik Dhiman", team2),
                            Employee("Manager", "Rayyan Ul Haq", team3)]

struct CompanyHierarchy: View {
   
    var company = [Employee("CEO", "Lakshya Singhal", managers)]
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
    CompanyHierarchy()
}
