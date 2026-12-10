import SwiftUI

struct FavoriteColorButtonsView: View {
    @State private var selectedColor = "Teal"
    var body: some View {
        VStack(alignment: .leading, spacing: 25) {
            Text("Favorite color")
                .font(.title)
                .bold()
            HStack(spacing: 0) {
                colorButton("Red")
                colorButton("Blue")
                colorButton("Teal")
                colorButton("Pink")
            }
            .padding(5)
            .background(Color(.systemGray5))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            Rectangle()
                .fill(getColor())
                .frame(height: 180)
                .clipShape(RoundedRectangle(cornerRadius: 18))
            Text("Rectangle fills with the picked color")
                .font(.subheadline)
                .foregroundStyle(.gray)
                .frame(maxWidth: .infinity)
                .padding(.top, 10)
            Spacer()
        }
        .padding(25)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 25))
        .padding(15)
    }
    func colorButton(_ color: String) -> some View {
        Button {
            selectedColor = color
        } label: {
            Text(color)
                .fontWeight(selectedColor == color ? .bold : .regular)
                .foregroundStyle(selectedColor == color ? .black : .gray)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    selectedColor == color ? Color.white : Color.clear
                )
                .clipShape(RoundedRectangle(cornerRadius: 9))
        }
        .buttonStyle(.plain)
    }
    func getColor() -> Color {
        switch selectedColor {
        case "Red":
            return .red
        case "Blue":
            return .blue
        case "Teal":
            return .teal
        case "Pink":
            return .pink
        default:
            return .teal
        }
    }
}
#Preview {
    FavoriteColorButtonsView()
}
