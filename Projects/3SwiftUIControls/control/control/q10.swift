//
//  q10.swift
//  control
//

import SwiftUI

struct EditProfileView: View {
    @State private var name = "Ada Lovelace"
    @State private var email = "ada.example"
    @State private var age = 28
    @State private var country = "India"
    @State private var isPublic = false
    @State private var isSaved = false

    private let countries = ["India", "USA", "UK", "Canada", "Australia", "Germany", "Japan"]


    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Edit profile")
                .font(.system(size: 25, weight: .bold))

            TextField("Name", text: $name)
                .padding(.horizontal, 16)
                .frame(height: 58)
                .overlay {
                    RoundedRectangle(cornerRadius: 11)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                }

            VStack(alignment: .leading, spacing: 5) {
                TextField("Email address", text: $email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding(.horizontal, 16)
                    .frame(height: 58)
                    .overlay {
                        RoundedRectangle(cornerRadius: 11)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                    }

            }

            HStack {
                Text("Age: \(age)")
                    .font(.system(size: 18))

                Spacer()

                HStack(spacing: 0) {
                    Button {
                        if age > 1 { age -= 1 }
                        isSaved = false
                    } label: {
                        Image(systemName: "minus")
                            .frame(width: 48, height: 46)
                    }

                    Rectangle()
                        .fill(Color.gray.opacity(0.5))
                        .frame(width: 1, height: 34)

                    Button {
                        if age < 120 { age += 1 }
                        isSaved = false
                    } label: {
                        Image(systemName: "plus")
                            .frame(width: 48, height: 46)
                    }
                }
                .foregroundColor(.primary)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 11))
                .overlay {
                    RoundedRectangle(cornerRadius: 11)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                }
            }

            Menu {
                ForEach(countries, id: \.self) { item in
                    Button(item) {
                        country = item
                        isSaved = false
                    }
                }
            } label: {
                HStack {
                    Text("Country: \(country)")
                    Spacer()
                    Image(systemName: "chevron.down")
                        .foregroundColor(.gray)
                }
                .padding(.horizontal, 16)
                .frame(height: 58)
                .foregroundColor(.primary)
                .overlay {
                    RoundedRectangle(cornerRadius: 11)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                }
            }

            HStack {
                Text("Make profile public")
                    .font(.system(size: 17))

                Spacer()

                Toggle("", isOn: $isPublic)
                    .labelsHidden()
                    .tint(Color(red: 0, green: 0.67, blue: 0.49))
            }

            Button {
                if !name.isEmpty {
                    isSaved = true
                }
            } label: {
                Text("Save")
                    .font(.system(size: 17))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 62)
                    .background(Color(red: 0.17, green: 0.17, blue: 0.16))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            if isSaved {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Summary")
                        .font(.system(size: 18, weight: .bold))

                    Text("\(name), \(age), \(country), \(isPublic ? "public" : "private")")
                        .font(.system(size: 16))
                }
                .foregroundColor(Color(red: 0.16, green: 0.39, blue: 0.10))
                .padding(16)
                .frame(maxWidth: .infinity, minHeight: 100, alignment: .leading)
                .background(Color(red: 0.91, green: 0.96, blue: 0.86))
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }

            Text("Summary card appears after Save")
                .font(.system(size: 15))
                .foregroundColor(.gray)
                .frame(maxWidth: .infinity)
                .padding(.top, 8)

        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 26))
        .overlay {
            RoundedRectangle(cornerRadius: 26)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1.5)
        }
        .padding(12)
        .background(Color(red: 0.96, green: 0.955, blue: 0.93))
    }
}

#Preview {
    EditProfileView()
}
