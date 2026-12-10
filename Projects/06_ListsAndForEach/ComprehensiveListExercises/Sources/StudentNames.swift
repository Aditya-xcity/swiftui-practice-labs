import SwiftUI

struct StudentNames: View {
    var body: some View {
        let names: [String] = [
            "Student 1", "Student 2", "Student 3", "Student 4", "Student 5",
            "Student 6", "Student 7", "Student 8", "Student 9", "Student 10",
        ]

        List {
            Section {
                ForEach(Array(names.enumerated()), id: \.element) {
                    index, name in
                    Text("\(index+1). \(name)")

                }
            } header: {
                Text("Students")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.primary)
            }
        }
    }
}

#Preview {
    StudentNames()
}
