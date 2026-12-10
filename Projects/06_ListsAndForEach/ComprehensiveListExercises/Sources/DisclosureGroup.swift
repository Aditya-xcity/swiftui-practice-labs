import SwiftUI

struct ToppersView: View {
    @State private var isExpanded: Bool = true

    var body: some View {
        NavigationStack {
            Form {
                Section(
                    footer: Text("Currently: \(isExpanded ? "Expanded" : "Collapsed")")
                ) {
                    DisclosureGroup("Class Toppers", isExpanded: $isExpanded) {
                        HStack {
                            Text("Student 1")
                            Spacer()
                            Text("98%")
                                .foregroundColor(.gray)
                        }

                        HStack {
                            Text("Student 2")
                            Spacer()
                            Text("96%")
                                .foregroundColor(.gray)
                        }

                        HStack {
                            Text("Student 3")
                            Spacer()
                            Text("95%")
                                .foregroundColor(.gray)
                        }
                    }
                }

                Section {
                    Button("Expand") {
                        withAnimation {
                            isExpanded = true
                        }
                    }
                    .foregroundColor(.blue)

                    Button("Collapse") {
                        withAnimation {
                            isExpanded = false
                        }
                    }
                }
            }
            .navigationTitle("Toppers")
        }
    }
}

#Preview {
    ToppersView()
}
