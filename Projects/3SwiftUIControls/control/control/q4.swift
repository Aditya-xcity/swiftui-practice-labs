//
//  q4.swift
//  control
//

import SwiftUI

struct FavoriteColorView: View {
    @State private var selectedColor = "Teal"

    private let colors: [(String, Color)] = [
        ("Red", .red),
        ("Blue", .blue),
        ("Teal", .teal),
        ("Pink", .pink)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Favorite color")
                .font(.system(size: 18, weight: .bold))

            HStack(spacing: 0) {
                ForEach(colors, id: \.0) { item in
                    Button {
                        selectedColor = item.0
                    } label: {
                        Text(item.0)
                            .font(.system(
                                size: 13,
                                weight: selectedColor == item.0 ? .bold : .regular
                            ))
                            .foregroundColor(selectedColor == item.0 ? .primary : .gray)
                            .frame(maxWidth: .infinity)
                            .frame(height: 30)
                            .background {
                                if selectedColor == item.0 {
                                    RoundedRectangle(cornerRadius: 6)
                                        .fill(Color.white)
                                        .overlay {
                                            RoundedRectangle(cornerRadius: 6)
                                                .stroke(Color.gray.opacity(0.4), lineWidth: 1.5)
                                        }
                                }
                            }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(3)
            .background(Color(red: 0.92, green: 0.91, blue: 0.87))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            RoundedRectangle(cornerRadius: 12)
                .fill(colors.first(where: { $0.0 == selectedColor })?.1 ?? .teal)
                .frame(height: 115)

            Text("Rectangle fills with the picked color")
                .font(.system(size: 12))
                .foregroundColor(.gray)
                .frame(maxWidth: .infinity)
                .padding(.top, 2)

        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.25), lineWidth: 1.5)
        }
        .padding(10)
        .background(Color(red: 0.96, green: 0.955, blue: 0.93))
    }
}

#Preview {
    FavoriteColorView()
}
