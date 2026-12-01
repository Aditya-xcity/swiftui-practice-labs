import SwiftUI

struct CounterView: View {

  @State private var count = 7

  var body: some View {
    VStack(alignment: .leading, spacing: 30) {
      Text("Counter")
        .font(.system(size: 26, weight: .bold))
      VStack(spacing: 8) {
        Text("\(count)")
          .font(.system(size: 84, weight: .bold))
          .foregroundStyle(count == 20 ? .red : .primary)
          .contentTransition(.numericText())

        Text(count == 20 ? "red at maximum" : "normal")
          .font(.system(size: 16))
          .foregroundStyle(.secondary)
      }
      .frame(maxWidth: .infinity)
      .animation(.easeInOut, value: count)

      Stepper(
        "Count (0 to 20)",
        value: $count,
        in: 0...20
      )
      .font(.system(size: 18))

      Text("Stepper range: 0...20")
        .font(.system(size: 15))
        .foregroundStyle(.secondary)
        .frame(maxWidth: .infinity)
    }
    .padding(24)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(Color(.systemBackground))
    .clipShape(RoundedRectangle(cornerRadius: 22))
    .overlay {
      RoundedRectangle(cornerRadius: 22)
        .stroke(Color.gray.opacity(0.3), lineWidth: 1.5)
    }
    .padding(20)
    .background(Color(.systemGray6))
  }
}

#Preview {
  CounterView()
}
