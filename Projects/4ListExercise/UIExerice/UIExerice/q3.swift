//
//  q3.swift
//  UIExerice
//

import SwiftUI

struct StudentName: View {
    var names: [String] = ["Lakshya", "Priyanshu", "Naitik", "Rayyan", "Hrishabh", "Sandeep", "Ishant", "Sarthak", "Aditya", "Piyush"]
    var body: some View {
        NavigationView{
            List{
                ForEach(Array(names.enumerated()), id: \.element){ index,name in
                    Text("\(index + 1). \(name)")
                }
            }
            .navigationTitle("Students")
            .listStyle(.plain)
        }
    }
}

#Preview {
    StudentName()
}
