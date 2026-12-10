import SwiftUI

struct PasswordCheckerView: View {
    @State private var password = ""
    @State private var showPassword = false
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Password checker")
                .font(.title2).bold()
            Group {
                if showPassword {
                    TextField("Password", text: $password)
                } else {
                    SecureField("Password", text: $password)
                }
            }
            .textFieldStyle(.roundedBorder)
            Toggle("Show password", isOn: $showPassword)
            rule(
                "At least 8 characters",
                password.count >= 8)

            rule(
                "Contains a number",
                password.contains { $0.isNumber })

            rule(
                "Contains an uppercase letter",
                password.contains { $0.isUppercase })
        }
        .padding()
    }

    func rule(_ text: String, _ valid: Bool) -> some View {
        HStack {
            Image(systemName: valid ? "checkmark" : "xmark")
            Text(text)
        }
        .foregroundStyle(valid ? .green : .red)
    }
}

#Preview {
    PasswordCheckerView()
}
