//
//  q8.swift
//  control
//

import SwiftUI

struct LoginView: View {
    @State private var username = "ada_l"
    @State private var password = ""

    @FocusState private var focusedField: Field?

    enum Field {
        case username
        case password
    }

    var canLogin: Bool {
        !username.trimmingCharacters(in: .whitespaces).isEmpty &&
        !password.isEmpty
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Login")
                .font(.system(size: 18, weight: .bold))
                .padding(.bottom, 4)

            TextField("Username", text: $username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .focused($focusedField, equals: .username)
                .submitLabel(.next)
                .onSubmit {
                    focusedField = .password
                }
                .padding(9)
                .overlay {
                    RoundedRectangle(cornerRadius: 7)
                        .stroke(
                            focusedField == .username ? Color.blue : Color.gray.opacity(0.4),
                            lineWidth: focusedField == .username ? 2 : 1.5
                        )
                }

            Text("Return moves focus to password")
                .font(.system(size: 11))
                .foregroundColor(.gray)

            SecureField("Password", text: $password)
                .focused($focusedField, equals: .password)
                .submitLabel(.done)
                .onSubmit {
                    focusedField = nil
                }
                .padding(9)
                .overlay {
                    RoundedRectangle(cornerRadius: 7)
                        .stroke(
                            focusedField == .password ? Color.blue : Color.gray.opacity(0.4),
                            lineWidth: focusedField == .password ? 2 : 1.5
                        )
                }

            Text("Return submits the form")
                .font(.system(size: 11))
                .foregroundColor(.gray)

            Button {
                focusedField = nil
            } label: {
                Text("Log in")
                    .font(.system(size: 14))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 36)
                    .background(canLogin ? Color.blue : Color.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 7))
            }
            .disabled(!canLogin)
            .padding(.top, 12)

            Text("Button disabled until both fields are filled")
                .font(.system(size: 11))
                .foregroundColor(.gray)
                .frame(maxWidth: .infinity)
                .padding(.top, 4)

        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.25), lineWidth: 1.5)
        }
        .padding(10)
        .background(Color(red: 0.96, green: 0.955, blue: 0.93))
    }
}

#Preview {
    LoginView()
}
