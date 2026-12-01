import SwiftUI

struct PasswordCheckerView: View {

  @State private var password = ""
  @State private var showPassword = false

  private var hasMinimumLength: Bool {
    password.count >= 8
  }

  private var containsNumber: Bool {
    password.contains { $0.isNumber }
  }

  private var containsUppercase: Bool {
    password.contains { $0.isUppercase }
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 24) {
      Text("Password checker")
        .font(.system(size: 26, weight: .bold))
        .foregroundStyle(.primary)

      HStack(spacing: 10) {
        Group {
          if showPassword {
            TextField("Enter password", text: $password)
          } else {
            SecureField("Enter password", text: $password)
          }
        }
        .textInputAutocapitalization(.never)
        .autocorrectionDisabled()

        Button {
          showPassword.toggle()
        } label: {
          Image(systemName: showPassword ? "eye.slash" : "eye")
            .foregroundStyle(.secondary)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(
          showPassword ? "Hide password" : "Show password"
        )
      }
      .padding(12)
      .background(Color(.systemBackground))
      .clipShape(RoundedRectangle(cornerRadius: 10))
      .overlay {
        RoundedRectangle(cornerRadius: 10)
          .stroke(Color.gray.opacity(0.4), lineWidth: 1.5)
      }

      Toggle("Show password", isOn: $showPassword)
        .font(.system(size: 18))
        .tint(.gray)

      VStack(alignment: .leading, spacing: 18) {
        ruleRow(
          "At least 8 characters",
          isValid: hasMinimumLength
        )

        ruleRow(
          "Contains a number",
          isValid: containsNumber
        )

        ruleRow(
          "Contains an uppercase letter",
          isValid: containsUppercase
        )
      }
      .padding(.top, 8)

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

  private func ruleRow(
    _ title: String,
    isValid: Bool
  ) -> some View {
    HStack(spacing: 12) {
      Image(systemName: isValid ? "checkmark" : "xmark")
        .font(.system(size: 16, weight: .bold))
        .frame(width: 16)

      Text(title)
        .font(.system(size: 17))
    }
    .foregroundStyle(isValid ? .green : .red)
    .animation(.easeInOut, value: isValid)
  }
}

#Preview {
  PasswordCheckerView()
}
