//
//  LearningCategoriesView.swift
//  dynamicListView
//

import SwiftUI

struct LearningCategory: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let level: String
    let count: String
    let symbol: String
    let tint: Color
}

struct LearningCategoriesView: View {
    let categories: [LearningCategory] = [
        LearningCategory(title: "Swift Fundamentals", subtitle: "Variables, functions and structures", level: "BEGINNER", count: "8 lessons", symbol: "book.fill", tint: .blue),
        LearningCategory(title: "Build with SwiftUI", subtitle: "Views, modifiers and layouts", level: "INTERMEDIATE", count: "12 lessons", symbol: "square.stack.3d.up.fill", tint: .purple),
        LearningCategory(title: "Design Essentials", subtitle: "Create clear and intuitive interfaces", level: "BEGINNER", count: "6 lessons", symbol: "paintbrush.fill", tint: .orange),
        LearningCategory(title: "App Projects", subtitle: "Turn your learning into practice", level: "PRACTICE", count: "5 projects", symbol: "hammer.fill", tint: .green)
    ]

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 18) {
                ForEach(categories) { category in
                    HStack(spacing: 18) {
                        VStack(spacing: 10) {
                            Image(systemName: category.symbol)
                                .font(.system(size: 38, weight: .medium))
                                .foregroundStyle(.white)
                                .frame(width: 88, height: 88)
                                .background(category.tint.gradient, in: RoundedRectangle(cornerRadius: 22))
                            Text(category.count)
                                .font(.system(size: 14))
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }

                        VStack(alignment: .leading, spacing: 9) {
                            Text(category.title)
                                .font(.system(size: 21, weight: .semibold))
                                .foregroundStyle(.primary)
                            Text(category.subtitle)
                                .font(.system(size: 15))
                                .foregroundStyle(.secondary)
                                .lineLimit(2)
                            Text(category.level)
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(category.tint)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 7)
                                .background(category.tint.opacity(0.10), in: RoundedRectangle(cornerRadius: 8))
                        }

                        Spacer(minLength: 0)

                        Image(systemName: "chevron.right")
                            .font(.system(size: 20, weight: .medium))
                            .foregroundStyle(.secondary)
                    }
                    .padding(16)
                    .background(.white, in: RoundedRectangle(cornerRadius: 24))
                    .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 4)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    LearningCategoriesView()
}
