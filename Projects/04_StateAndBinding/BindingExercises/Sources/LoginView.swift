import SwiftUI

struct LoginView: View {
    @State private var showingLogin = false
    @State private var username = ""
    @State private var password = ""

    @FocusState private var userFocus: Bool
    @FocusState private var passFocus: Bool

    var body: some View {
        VStack(spacing: 20) {
            Text("Login")
                .font(.title)
                .bold()

            TextField("Username", text: $username)
                .textFieldStyle(.roundedBorder)
                .focused($userFocus)

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)
                .focused($passFocus)
                .submitLabel(.done)
                .onSubmit {
                    showingLogin =
                        !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !password.isEmpty
                }

            Button("Log in") {
                showingLogin =
                    !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !password.isEmpty
            }
            .disabled(username.isEmpty || password.isEmpty)
        }
        .padding()
        .alert("Signed in", isPresented: $showingLogin) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Welcome, \(username)!")
        }
    }
}

#Preview {
    LoginView()
}
