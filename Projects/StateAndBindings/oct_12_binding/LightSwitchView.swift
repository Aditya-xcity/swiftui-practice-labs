import SwiftUI

struct LightSwitchView: View {
  @State private var isOn: Bool = false

  var body: some View {
    VStack(spacing: 20) {
      Toggle("Light Switch", isOn: $isOn)

      HStack {
        VStack {
          Circle()
            .fill(isOn ? .orange : .gray)
            .frame(width: 150, height: 150)

          Text(isOn ? "ON" : "OFF")
            .font(.title)
        }

        VStack {
          Circle()
            .fill(isOn ? .gray : .orange)
            .frame(width: 150, height: 150)

          Text(isOn ? "OFF" : "ON")
            .font(.title)

        }
      }

    }
    .padding()
  }
}

#Preview {
  LightSwitchView()
}
