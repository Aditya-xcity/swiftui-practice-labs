import SwiftUI

struct QuizSetupView: View {
  @State private var showingSummary = false
  @State private var category = "Science"
  @State private var difficulty = "Medium"
  @State private var questions = 10
  @State private var timerEnabled = true
  @State private var secondsPerQuestion = 30

  private let categories = [
    "Science", "Mathematics", "History",
    "Technology", "Geography", "Sports",
  ]

  private let backgroundColor = Color(
    red: 0.96, green: 0.95, blue: 0.92
  )

  var body: some View {
    ZStack {
      backgroundColor
        .ignoresSafeArea()

      VStack {
        VStack(alignment: .leading, spacing: 17) {

          Text("New quiz")
            .font(.system(size: 25, weight: .bold))
            .foregroundStyle(Color.black.opacity(0.85))
            .padding(.top, 3)

          Menu {
            Picker("Category", selection: $category) {
              ForEach(categories, id: \.self) { item in
                Text(item).tag(item)
              }
            }
          } label: {
            HStack(spacing: 4) {
              Text("Category:")
              Text(category)

              Spacer()

              Image(systemName: "chevron.down")
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(.gray)
            }
            .font(.system(size: 18))
            .foregroundStyle(Color.black.opacity(0.78))
            .padding(.horizontal, 13)
            .frame(maxWidth: .infinity)
            .frame(height: 49)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay {
              RoundedRectangle(cornerRadius: 10)
                .stroke(
                  Color.gray.opacity(0.45),
                  lineWidth: 1.5
                )
            }
            .contentShape(RoundedRectangle(cornerRadius: 10))
          }
          .buttonStyle(.plain)

          Picker("Difficulty", selection: $difficulty) {
            Text("Easy").tag("Easy")
            Text("Medium").tag("Medium")
            Text("Hard").tag("Hard")
          }
          .pickerStyle(.segmented)
          .padding(4)
          .background(
            Color(red: 0.92, green: 0.91, blue: 0.88)
          )
          .clipShape(RoundedRectangle(cornerRadius: 12))

          HStack {
            Text("Questions: \(questions)")
              .font(.system(size: 19))
              .foregroundStyle(Color.black.opacity(0.78))

            Spacer()

            Stepper(
              "",
              value: $questions,
              in: 5...20,
              step: 5
            )
            .labelsHidden()
            .frame(width: 108, height: 42)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay {
              RoundedRectangle(cornerRadius: 10)
                .stroke(
                  Color.gray.opacity(0.45),
                  lineWidth: 1.5
                )
            }
          }
          .padding(.top, 1)

          HStack {
            Text("Timer")
              .font(.system(size: 19))
              .foregroundStyle(Color.black.opacity(0.78))

            Spacer()

            Toggle("Timer", isOn: $timerEnabled)
              .labelsHidden()
              .tint(
                Color(
                  red: 0.10,
                  green: 0.64,
                  blue: 0.48
                )
              )
          }
          .padding(.top, 2)

          if timerEnabled {
            VStack(alignment: .leading, spacing: 17) {
              HStack {
                Text(
                  "Seconds per question: \(secondsPerQuestion)"
                )
                .font(.system(size: 17))
                .foregroundStyle(
                  Color.black.opacity(0.78)
                )
                .lineLimit(1)
                .minimumScaleFactor(0.8)

                Spacer(minLength: 8)

                Stepper(
                  "",
                  value: $secondsPerQuestion,
                  in: 10...60,
                  step: 5
                )
                .labelsHidden()
                .frame(width: 108, height: 42)
                .background(Color.white)
                .clipShape(
                  RoundedRectangle(cornerRadius: 10)
                )
                .overlay {
                  RoundedRectangle(cornerRadius: 10)
                    .stroke(
                      Color.gray.opacity(0.45),
                      lineWidth: 1.5
                    )
                }
              }

              Text(
                "Dashed area only shows when Timer is on"
              )
              .font(.system(size: 15))
              .foregroundStyle(.gray)
            }
            .padding(12)
            .frame(
              maxWidth: .infinity,
              alignment: .leading
            )
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay {
              RoundedRectangle(cornerRadius: 12)
                .stroke(
                  Color.gray.opacity(0.65),
                  lineWidth: 1.5
                )
            }
          }

          Button {
            showingSummary = true
          } label: {
            Text("Start quiz")
              .font(.system(size: 19))
              .foregroundStyle(.white)
              .frame(maxWidth: .infinity)
              .frame(height: 51)
              .background(
                Color(
                  red: 0.17,
                  green: 0.17,
                  blue: 0.16
                )
              )
              .clipShape(RoundedRectangle(cornerRadius: 11))
          }
          .buttonStyle(.plain)
          .padding(.top, 25)

          Spacer(minLength: 0)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 620)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay {
          RoundedRectangle(cornerRadius: 22)
            .stroke(
              Color(
                red: 0.87,
                green: 0.86,
                blue: 0.82
              ),
              lineWidth: 2
            )
        }
        .padding(.horizontal, 16)

        Spacer(minLength: 0)
      }
      .padding(.top, 15)
      .padding(.bottom, 15)
    }
    .alert("Quiz ready", isPresented: $showingSummary) {
      Button("OK", role: .cancel) {}
    } message: {
      Text("\(category) · \(difficulty) · \(questions) questions")
    }
  }
}

#Preview {
  QuizSetupView()
}
