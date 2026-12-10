import SwiftUI

struct FAQ: Identifiable {
    var id = UUID()
    var question: String
    var answer: String
}

struct ContentView: View {
    @State private var expandedFAQs: Set<UUID> = []

    let faqs: [FAQ] = [
        FAQ(
            question: "What is SwiftUI?",
            answer: "SwiftUI is a framework used to create apps for Apple devices."
        ),
        FAQ(
            question: "What is the team name?",
            answer: "Team 0"
        ),
        FAQ(
            question: "What Time is it?",
            answer: "The current time is shown in your device status bar."
        ),
    ]

    var body: some View {
        NavigationStack {
            VStack {
                List {
                    ForEach(faqs) { faq in
                        DisclosureGroup(
                            isExpanded: Binding(
                                get: { expandedFAQs.contains(faq.id) },
                                set: { isExpanded in
                                    if isExpanded {
                                        expandedFAQs.insert(faq.id)
                                    } else {
                                        expandedFAQs.remove(faq.id)
                                    }
                                }
                            ),
                            content: {
                                Text(faq.answer)
                                    .padding(.vertical, 5)
                            },
                            label: {
                                Text(faq.question)
                            }
                        )
                    }
                }

                NavigationLink("Folder outline") { FolderOutlineView() }
                Button {
                    if expandedFAQs.count == faqs.count {
                        expandedFAQs.removeAll()
                    } else {
                        expandedFAQs = Set(faqs.map(\.id))
                    }
                } label: {
                    if expandedFAQs.count == faqs.count {
                        Text("Collapse all")
                    } else {
                        Text("Expand all")
                    }
                }
                .padding()
            }
            .navigationTitle("Questions")
        }
    }
}

#Preview {
    ContentView()
}
