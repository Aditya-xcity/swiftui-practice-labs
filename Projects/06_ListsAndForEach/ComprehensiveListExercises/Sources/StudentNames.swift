import SwiftUI

struct StudentNames: View {
    var body: some View {
        let names: [String] = [
            "Aman", "Riya", "Kabir", "Meera", "Rohan", "Sneha", "Vikram", "Ananya", "Ishaan", "Tanvi",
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
