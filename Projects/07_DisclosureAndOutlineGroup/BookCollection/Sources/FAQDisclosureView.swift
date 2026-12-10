import SwiftUI

struct FAQ: Identifiable {
    var id = UUID()
    var question: String
    var answer: String
    init(_ q: String, _ a: String){
        question = q
        answer = a
    }
}

struct FAQDisclosureView: View {
    @State private var expandedFAQs: Set<UUID> = []
    let faqs: [FAQ] = [FAQ("What is SwiftUI", "Apple's declarative framework"),
                        FAQ("What is SwiftUI1", "Apple's declarative framework"),
                        FAQ("What is SwiftUI2", "Apple's declarative framework"),
                        FAQ("What is SwiftUI3", "Apple's declarative framework"),
                        FAQ("What is SwiftUI4", "Apple's declarative framework")]

    var body: some View {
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
                    )
                ) {
                    Text(faq.answer)
                } label: {
                    Text(faq.question)
                }
            }

            Button(expandedFAQs.count == faqs.count ? "Collapse All" : "Expand All") {
                if expandedFAQs.count == faqs.count {
                    expandedFAQs.removeAll()
                } else {
                    expandedFAQs = Set(faqs.map(\.id))
                }
            }
        }
        .navigationTitle("Frequently Asked Questions")
    }
}

#Preview {
    FAQDisclosureView()
}
