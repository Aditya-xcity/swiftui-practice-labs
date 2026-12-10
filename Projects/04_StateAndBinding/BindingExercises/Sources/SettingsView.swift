import SwiftUI

struct SettingsView: View {
    @AppStorage("darkMode") var darkMode = false
    @AppStorage("fontSize") var fontSize = "Medium"
    @AppStorage("lockTime") var lockTime = 5

    var body: some View {
        VStack(spacing: 20) {
            Text("Settings")
                .font(.title)

            Toggle("Dark mode", isOn: $darkMode)

            Picker("Font size", selection: $fontSize) {
                Text("Small").tag("Small")
                Text("Medium").tag("Medium")
                Text("Large").tag("Large")
            }
            .pickerStyle(.segmented)

            Text("Sample text")
                .font(.system(size: fontSize == "Small" ? 14 : fontSize == "Large" ? 28 : 20))

            Stepper(
                "Auto-lock: \(lockTime) min",
                value: $lockTime, in: 1...30)
        }
        .padding()
        .preferredColorScheme(darkMode ? .dark : .light)
    }
}

#Preview {
    SettingsView()
}
