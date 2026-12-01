import SwiftUI

struct LoginView: View {
  @State private var showingSuccess = false

  @State private var username = ""
  @State private var password = ""

  @FocusState private var focusedField: Field?

  enum Field {
    case username
    case password
  }

  private var isFormValid: Bool {
    !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
      && !password.isEmpty
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 10) {

      Text("Login")
        .font(.system(size: 27, weight: .bold))
        .padding(.bottom, 8)

      TextField("Username", text: $username)
        .textFieldStyle(.roundedBorder)
        .textInputAutocapitalization(.never)
        .autocorrectionDisabled()
        .focused($focusedField, equals: .username)
        .submitLabel(.next)
        .onSubmit {
          focusedField = .password
        }

      Text("Return moves focus to password")
        .font(.system(size: 15))
        .foregroundStyle(.secondary)

      SecureField("Password", text: $password)
        .textFieldStyle(.roundedBorder)
        .focused($focusedField, equals: .password)
        .submitLabel(.done)
        .onSubmit {
          if isFormValid {
            login()
          }
        }

      Text("Return submits the form")
        .font(.system(size: 15))
        .foregroundStyle(.secondary)

      Button {
        login()
      } label: {
        Text("Log in")
          .font(.system(size: 18))
          .frame(maxWidth: .infinity)
          .padding(.vertical, 12)
      }
      .buttonStyle(.borderedProminent)
      .tint(.blue)
      .disabled(!isFormValid)
      .padding(.top, 24)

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
    .alert("Signed in", isPresented: $showingSuccess) {
      Button("OK", role: .cancel) {}
    } message: {
      Text("Welcome, \(username)!")
    }
  }

  private func login() {
    guard isFormValid else { return }

    showingSuccess = true

    focusedField = nil
  }
}

#Preview {
  LoginView()
}
