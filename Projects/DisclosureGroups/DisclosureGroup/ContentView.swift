import SwiftUI

struct FAQ: Identifiable {
  var id = UUID()
  var question: String
  var answer: String
}

struct ContentView: View {
  @State private var isExpanded = false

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
              isExpanded: $isExpanded,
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
          isExpanded.toggle()
        } label: {
          if isExpanded {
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
