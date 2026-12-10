//
//  WorkoutScheduleView.swift
//  dynamicListView
//

import SwiftUI

struct WorkoutSession: Identifiable {
    let id = UUID()
    let time: String
    let title: String
    let category: String
    let duration: String
    let status: String
    let symbol: String
    let tint: Color
}

struct WorkoutScheduleView: View {
    let sessions: [WorkoutSession] = [
        WorkoutSession(time: "7:00 AM", title: "Morning Yoga", category: "Flexibility", duration: "20 min", status: "COMPLETED", symbol: "figure.yoga", tint: .purple),
        WorkoutSession(time: "12:30 PM", title: "Core Training", category: "Strength", duration: "15 min", status: "UP NEXT", symbol: "figure.core.training", tint: .orange),
        WorkoutSession(time: "5:30 PM", title: "Evening Run", category: "Cardio", duration: "30 min", status: "SCHEDULED", symbol: "figure.run", tint: .blue),
        WorkoutSession(time: "7:00 PM", title: "Full Body Stretch", category: "Recovery", duration: "10 min", status: "SCHEDULED", symbol: "figure.cooldown", tint: .teal)
    ]

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(sessions) { session in
                    HStack(spacing: 16) {
                        RoundedRectangle(cornerRadius: 3)
                            .fill(session.tint)
                            .frame(width: 6)

                        Image(systemName: session.symbol)
                            .font(.system(size: 36, weight: .medium))
                            .foregroundStyle(session.tint)
                            .frame(width: 76, height: 76)
                            .background(session.tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 20))

                        VStack(alignment: .leading, spacing: 7) {
                            Text(session.time)
                                .font(.system(size: 15))
                                .foregroundStyle(.secondary)
                            Text(session.title)
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundStyle(.primary)
                                .lineLimit(1)
                            Text("\(session.category)  •  \(session.duration)")
                                .font(.system(size: 15))
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }

                        Spacer(minLength: 4)

                        Text(session.status)
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(statusColor(session.status))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 10)
                            .background(statusColor(session.status).opacity(0.12), in: RoundedRectangle(cornerRadius: 12))

                        Image(systemName: "chevron.right")
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 12)
                    .padding(.horizontal, 10)
                    .frame(minHeight: 116)
                    .background(.white, in: RoundedRectangle(cornerRadius: 22))
                    .shadow(color: .black.opacity(0.06), radius: 7, x: 0, y: 3)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }

    private func statusColor(_ status: String) -> Color {
        switch status {
        case "COMPLETED": return .green
        case "UP NEXT": return .orange
        default: return .blue
        }
    }
}

#Preview {
    WorkoutScheduleView()
}
