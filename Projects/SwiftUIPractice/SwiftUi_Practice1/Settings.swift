import SwiftUI

struct SettingsView: View {

  @AppStorage("darkModeEnabled")
  private var darkModeEnabled = false

  @AppStorage("preferredFontSize")
  private var preferredFontSize = "Medium"

  @AppStorage("autoLockMinutes")
  private var autoLockMinutes = 5

  private var sampleFontSize: CGFloat {
    switch preferredFontSize {
    case "Small":
      return 14
    case "Large":
      return 26
    default:
      return 20
    }
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 28) {
      Text("Settings")
        .font(.system(size: 27, weight: .bold))

      Toggle("Dark mode", isOn: $darkModeEnabled)
        .font(.system(size: 19))
        .tint(.green)

      VStack(alignment: .leading, spacing: 8) {
        Text("Font size")
          .font(.system(size: 16))
          .foregroundStyle(.secondary)

        Picker("Font size", selection: $preferredFontSize) {
          Text("Small").tag("Small")
          Text("Medium").tag("Medium")
          Text("Large").tag("Large")
        }
        .pickerStyle(.segmented)
      }

      Text("Sample text changes size")
        .font(.system(size: sampleFontSize))
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Color.secondary.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .animation(.easeInOut, value: preferredFontSize)

      Stepper(
        "Auto-lock: \(autoLockMinutes) min",
        value: $autoLockMinutes,
        in: 1...30
      )
      .font(.system(size: 19))

      Spacer(minLength: 20)
    }
    .padding(22)
    .frame(
      maxWidth: .infinity,
      maxHeight: .infinity,
      alignment: .topLeading
    )
    .background(Color(.systemBackground))
    .clipShape(RoundedRectangle(cornerRadius: 22))
    .overlay {
      RoundedRectangle(cornerRadius: 22)
        .stroke(
          Color.secondary.opacity(0.3),
          lineWidth: 1.5
        )
    }
    .padding(18)
    .background(Color(.systemGray6))
    .preferredColorScheme(darkModeEnabled ? .dark : .light)
  }
}

#Preview {
  SettingsView()
}
