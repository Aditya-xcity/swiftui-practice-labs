import SwiftUI

struct Toppers: Identifiable {
    let id = UUID()
    var name: String
    var marks: String
}

struct ControlledExpansion: View {

    @State private var isExpanded: Bool = false

    let toppers: [Toppers] = [
        Toppers(name: "Student 1", marks: "98%"), Toppers(name: "Student 2", marks: "96%"),
        Toppers(name: "Student 3", marks: "95%"),
    ]

    var body: some View {
        List {
            Section {
                DisclosureGroup(isExpanded: $isExpanded) {
                    ForEach(toppers) { topper in

                        HStack {
                            Text(topper.name)
                            Spacer()
                            Text(topper.marks)
                                .foregroundStyle(.secondary)
                        }
                    }

                } label: {
                    Text("Toppers")
                        .bold()
                }
            } header: {
                Text("Toppers")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.primary)
            } footer: {
                Text("Currently: \(isExpanded ? "Expanded" : "Collapsed")")
            }
            Section {
                Button("Expand") {
                    isExpanded = true
                }
                .foregroundStyle(.blue)

                Button("Collapse") {
                    isExpanded = false
                }
                .foregroundStyle(.red)
            }
        }
    }
}

#Preview {
    ControlledExpansion()
}
