import SwiftUI

struct Faq: Identifiable {
    let id = UUID()
    var question: String
    var answer: String
}

struct FAQ: View {

    @State private var expandedQuestions: Set<UUID> = []

    let faqs: [Faq] = [
        Faq(question: "What is SwiftUI?", answer: "Apple's declarative framework"),
        Faq(question: "What is your name?", answer: "Aditya"),
        Faq(question: "What is your age?", answer: "19 years."),
        Faq(question: "When is your birthday?", answer: "28 December"),
        Faq(question: "What is your favourite sport?", answer: "Lawn Tennis"),
    ]

    var body: some View {

        List {
            Section {
                ForEach(faqs) { faq in
                    DisclosureGroup(
                        isExpanded: Binding(
                            get: { expandedQuestions.contains(faq.id) },
                            set: {
                                if $0 { expandedQuestions.insert(faq.id) } else { expandedQuestions.remove(faq.id) }
                            }
                        )
                    ) {
                        Text(faq.answer)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    } label: {
                        Text(faq.question)
                    }
                }
            } header: {
                VStack(alignment: .leading, spacing: 4) {
                    Text("FAQ")
                        .font(.title)
                        .bold()
                        .foregroundStyle(.primary)

                    Text("HELP CENTER")
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

#Preview {
    FAQ()
}
