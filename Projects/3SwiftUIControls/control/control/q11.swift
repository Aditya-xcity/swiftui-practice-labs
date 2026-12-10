//
//  q11.swift
//  control
//

import SwiftUI

struct NewQuizView: View {
    @State private var category = "Science"
    @State private var difficulty = "Medium"
    @State private var questions = 10
    @State private var timerEnabled = true
    @State private var seconds = 30
    @State private var showAlert = false

    private let categories = ["Science", "Mathematics", "History", "Geography", "Technology"]
    private let difficulties = ["Easy", "Medium", "Hard"]

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("New quiz")
                .font(.system(size: 25, weight: .bold))

            Menu {
                ForEach(categories, id: \.self) { item in
                    Button(item) {
                        category = item
                    }
                }
            } label: {
                HStack {
                    Text("Category: \(category)")
                    Spacer()
                    Image(systemName: "chevron.down")
                        .foregroundColor(.gray)
                }
                .font(.system(size: 17))
                .foregroundColor(.primary)
                .padding(.horizontal, 16)
                .frame(height: 58)
                .overlay {
                    RoundedRectangle(cornerRadius: 11)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                }
            }

            HStack(spacing: 0) {
                ForEach(difficulties, id: \.self) { item in
                    Button {
                        difficulty = item
                    } label: {
                        Text(item)
                            .font(.system(size: 16, weight: difficulty == item ? .bold : .regular))
                            .foregroundColor(difficulty == item ? .primary : .gray)
                            .frame(maxWidth: .infinity)
                            .frame(height: 42)
                            .background {
                                if difficulty == item {
                                    RoundedRectangle(cornerRadius: 9)
                                        .fill(Color.white)
                                        .overlay {
                                            RoundedRectangle(cornerRadius: 9)
                                                .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                                        }
                                }
                            }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(5)
            .background(Color(red: 0.92, green: 0.91, blue: 0.87))
            .clipShape(RoundedRectangle(cornerRadius: 11))

            HStack {
                Text("Questions: \(questions)")
                    .font(.system(size: 18))

                Spacer()

                HStack(spacing: 0) {
                    Button {
                        if questions > 1 { questions -= 1 }
                    } label: {
                        Image(systemName: "minus")
                            .frame(width: 48, height: 46)
                    }

                    Rectangle()
                        .fill(Color.gray.opacity(0.5))
                        .frame(width: 1, height: 34)

                    Button {
                        if questions < 50 { questions += 1 }
                    } label: {
                        Image(systemName: "plus")
                            .frame(width: 48, height: 46)
                    }
                }
                .foregroundColor(.primary)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 11))
                .overlay {
                    RoundedRectangle(cornerRadius: 11)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                }
            }

            HStack {
                Text("Timer")
                    .font(.system(size: 18))

                Spacer()

                Toggle("", isOn: $timerEnabled)
                    .labelsHidden()
                    .tint(Color(red: 0, green: 0.67, blue: 0.49))
            }

            if timerEnabled {
                HStack {
                    Text("Seconds per question: \(seconds)")
                        .font(.system(size: 16))
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)

                    Spacer(minLength: 8)

                    HStack(spacing: 0) {
                        Button {
                            if seconds > 5 { seconds -= 5 }
                        } label: {
                            Image(systemName: "minus")
                                .frame(width: 48, height: 42)
                        }

                        Rectangle()
                            .fill(Color.gray.opacity(0.5))
                            .frame(width: 1, height: 30)

                        Button {
                            if seconds < 180 { seconds += 5 }
                        } label: {
                            Image(systemName: "plus")
                                .frame(width: 48, height: 42)
                        }
                    }
                    .foregroundColor(.primary)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 9))
                    .overlay {
                        RoundedRectangle(cornerRadius: 9)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                    }
                }
                .padding(12)
                .overlay {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                }
            }

            Text("Dashed area only shows when Timer is on")
                .font(.system(size: 15))
                .foregroundColor(.gray)


            Button {
                showAlert = true
            } label: {
                Text("Start quiz")
                    .font(.system(size: 17))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 62)
                    .background(Color(red: 0.17, green: 0.17, blue: 0.16))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 26))
        .overlay {
            RoundedRectangle(cornerRadius: 26)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1.5)
        }
        .padding(12)
        .background(Color(red: 0.96, green: 0.955, blue: 0.93))
        .animation(.easeInOut(duration: 0.2), value: timerEnabled)
        .alert("Quiz Ready!", isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Category: \(category)\nDifficulty: \(difficulty)\nQuestions: \(questions)\nTimer: \(timerEnabled ? "\(seconds) seconds" : "Off")")
        }
    }
}

#Preview {
    NewQuizView()
}
