import SwiftUI

struct StudentNamesView: View {
    var names: [String] = ["Aditya", "Priyanshu", "Naitik", "Rayyan", "Hrishabh", "Sandeep", "Ishant", "Sarthak", "Arjun", "Piyush"]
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
    StudentNamesView()
}
