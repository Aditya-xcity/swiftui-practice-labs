import SwiftUI

enum FavoriteColor: String, CaseIterable, Identifiable {
    case red = "Red"
    case blue = "Blue"
    case teal = "Teal"
    case pink = "Pink"

    var id: Self { self }

    var color: Color {
        switch self {
        case .red:
            return .red
        case .blue:
            return .blue
        case .teal:
            return .teal
        case .pink:
            return .pink
        }
    }
}

struct FavoriteColorPickerView: View {
    @State private var selectedColor: FavoriteColor = .teal

    var body: some View {
        VStack(alignment: .leading, spacing: 28) {
            Text("Favorite color")
                .font(.system(size: 26, weight: .bold))
                .foregroundStyle(.primary)
            Picker("Favorite color", selection: $selectedColor) {
                ForEach(FavoriteColor.allCases) { color in
                    Text(color.rawValue)
                        .tag(color)
                }
            }
            .pickerStyle(.segmented)
            Rectangle()
                .fill(selectedColor.color)
                .frame(height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .animation(.easeInOut, value: selectedColor)

            Text("Rectangle fills with the picked color")
                .font(.system(size: 16))
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)

            Spacer(minLength: 0)
        }
        .padding(22)
        .frame(
            maxWidth: .infinity, maxHeight: .infinity,
            alignment: .topLeading
        )
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1.5)
        }
        .padding(18)
        .background(Color(.systemGray6))
    }
}

#Preview {
    FavoriteColorPickerView()
}
