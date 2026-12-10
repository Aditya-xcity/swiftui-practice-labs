//
//  q5.swift
//  control
//

import SwiftUI

struct PasswordCheckerView: View {
    @State private var password = "Password1"
    @State private var showPassword = false

    var hasEightCharacters: Bool {
        password.count >= 8
    }

    var hasNumber: Bool {
        password.contains { $0.isNumber }
    }

    var hasUppercase: Bool {
        password.contains { $0.isUppercase }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Password checker")
                .font(.system(size: 18, weight: .bold))

            HStack {
                Group {
                    if showPassword {
                        TextField("Password", text: $password)
                    } else {
                        SecureField("Password", text: $password)
                    }
                }

                Button {
                    showPassword.toggle()
                } label: {
                    Image(systemName: showPassword ? "eye.slash" : "eye")
                        .foregroundColor(.gray)
                }
            }
            .padding(10)
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
            }

            Toggle("Show password", isOn: $showPassword)
                .font(.system(size: 14))
                .tint(.gray)

            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: hasEightCharacters ? "checkmark" : "xmark")
                    Text("At least 8 characters")
                }
                .foregroundColor(hasEightCharacters ? .teal : .red)

                HStack {
                    Image(systemName: hasNumber ? "checkmark" : "xmark")
                    Text("Contains a number")
                }
                .foregroundColor(hasNumber ? .teal : .red)

                HStack {
                    Image(systemName: hasUppercase ? "checkmark" : "xmark")
                    Text("Contains an uppercase letter")
                }
                .foregroundColor(hasUppercase ? .teal : .red)
            }
            .font(.system(size: 14))

            Text("Rules update live as the student types")
                .font(.system(size: 11))
                .foregroundColor(.gray)
                .frame(maxWidth: .infinity)
                .padding(.top, 14)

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
    PasswordCheckerView()
}
