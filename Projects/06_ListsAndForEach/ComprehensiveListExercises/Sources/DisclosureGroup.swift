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
                            Text("Aarav Sharma")
                            Spacer()
                            Text("98%")
                                .foregroundColor(.gray)
                        }

                        HStack {
                            Text("Diya Verma")
                            Spacer()
                            Text("96%")
                                .foregroundColor(.gray)
                        }

                        HStack {
                            Text("Meera Joshi")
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
