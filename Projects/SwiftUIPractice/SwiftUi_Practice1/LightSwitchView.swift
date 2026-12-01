import SwiftUI

struct LightSwitch: View {
  @State private var isOn = true

  var body: some View {
    ZStack {
      Color(red: 0.96, green: 0.95, blue: 0.92)
        .ignoresSafeArea()

      VStack(alignment: .leading, spacing: 0) {
        Text("Light switch")
          .font(.system(size: 30, weight: .bold))
          .padding(.bottom, 26)

        HStack(spacing: 45) {
          VStack(spacing: 18) {
            Circle()
              .fill(isOn ? Color.orange : Color.gray.opacity(0.6))
              .frame(width: 145, height: 145)

            Text("ON")
              .font(.system(size: 25, weight: .bold))
          }
          .frame(maxWidth: .infinity)

          VStack(spacing: 18) {
            Circle()
              .fill(isOn ? Color.gray.opacity(0.6) : Color.orange)
              .frame(width: 145, height: 145)

            Text("OFF")
              .font(.system(size: 25, weight: .bold))
          }
          .frame(maxWidth: .infinity)
        }

        Spacer()
          .frame(height: 80)

        Toggle("Light", isOn: $isOn)
          .font(.system(size: 23))
          .tint(.mint)

      }
      .padding(24)
      .frame(maxWidth: 620, maxHeight: 580)
      .background(Color.white)
      .clipShape(RoundedRectangle(cornerRadius: 28))
      .overlay {
        RoundedRectangle(cornerRadius: 28)
          .stroke(
            Color(red: 0.87, green: 0.86, blue: 0.82)
          )
      }
      .padding(24)
    }
  }
}

#Preview {
  LightSwitch()
}
