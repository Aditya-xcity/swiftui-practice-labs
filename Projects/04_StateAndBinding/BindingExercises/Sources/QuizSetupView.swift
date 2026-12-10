import SwiftUI

struct QuizSetupView: View {
    @State private var showingSummary = false
    @State private var subject = "Science"
    @State private var difficulty = "Medium"
    @State private var questions = 10
    @State private var timer = true
    @State private var seconds = 30

    var subjects = ["Science", "Math", "History", "Sports", "Technology"]

    var body: some View {
        VStack(spacing: 20) {
            Text("New quiz")
                .font(.title)
                .bold()

            HStack {
                ForEach(subjects, id: \.self) { item in
                    Text(item)
                        .padding(6)
                        .background(subject == item ? Color.gray.opacity(0.3) : Color.clear)
                        .cornerRadius(5)
                        .onTapGesture {
                            subject = item
                        }
                }
            }

            Picker("Difficulty", selection: $difficulty) {
                Text("Easy").tag("Easy")
                Text("Medium").tag("Medium")
                Text("Hard").tag("Hard")
            }
            .pickerStyle(.segmented)

            Stepper(
                "Questions: \(questions)",
                value: $questions, in: 5...20, step: 5)

            Toggle("Timer", isOn: $timer)

            if timer {
                Stepper(
                    "Seconds: \(seconds)",
                    value: $seconds, in: 10...120, step: 10)
            }

            Button("Start quiz") {
                showingSummary = true
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .alert("Quiz ready", isPresented: $showingSummary) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("\(subject) · \(difficulty) · \(questions) questions")
        }
    }
}

#Preview {
    QuizSetupView()
}
