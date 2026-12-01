import SwiftUI

struct ProfileEditorView: View {

  @State private var name = "Ada Lovelace"
  @State private var email = "ada.example"
  @State private var age = 28
  @State private var country = "India"
  @State private var isPublic = false
  @State private var showSummary = false

  private let countries = [
    "India",
    "United States",
    "United Kingdom",
    "Canada",
    "Australia",
    "Germany",
    "France",
    "Japan",
    "Singapore",
    "New Zealand",
  ]

  private var isEmailValid: Bool {
    email.contains("@") && email.contains(".")
  }

  private var shouldShowEmailError: Bool {
    (!email.isEmpty || showSummary) && !isEmailValid
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 16) {
      Text("Edit profile")
        .font(.system(size: 27, weight: .bold))

      TextField("Full name", text: $name)
        .font(.system(size: 18))
        .padding(12)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 9))
        .overlay {
          RoundedRectangle(cornerRadius: 9)
            .stroke(
              Color.gray.opacity(0.45),
              lineWidth: 1.5
            )
        }
      VStack(alignment: .leading, spacing: 6) {
        TextField("Email address", text: $email)
          .font(.system(size: 18))
          .keyboardType(.emailAddress)
          .textInputAutocapitalization(.never)
          .autocorrectionDisabled()
          .padding(12)
          .background(Color(.systemBackground))
          .clipShape(RoundedRectangle(cornerRadius: 9))
          .overlay {
            RoundedRectangle(cornerRadius: 9)
              .stroke(
                shouldShowEmailError
                  ? Color.red
                  : Color.gray.opacity(0.45),
                lineWidth: 1.5
              )
          }

        if shouldShowEmailError {
          Text("Enter a valid email address")
            .font(.system(size: 15))
            .foregroundStyle(.red)
        }
      }
      Stepper(
        "Age: \(age)",
        value: $age,
        in: 1...120
      )
      .font(.system(size: 18))
      Picker(selection: $country) {
        ForEach(countries, id: \.self) { item in
          Text(item).tag(item)
        }
      } label: {
        HStack {
          Text("Country: \(country)")
            .font(.system(size: 18))

          Spacer()

          Image(systemName: "chevron.down")
            .font(.system(size: 13))
            .foregroundStyle(.secondary)
        }
        .contentShape(Rectangle())
      }
      .pickerStyle(.menu)
      .padding(12)
      .background(Color(.systemBackground))
      .clipShape(RoundedRectangle(cornerRadius: 9))
      .overlay {
        RoundedRectangle(cornerRadius: 9)
          .stroke(
            Color.gray.opacity(0.45),
            lineWidth: 1.5
          )
      }
      Toggle("Make profile public", isOn: $isPublic)
        .font(.system(size: 18))
        .tint(.green)
        .padding(.top, 8)

      Button {
        showSummary = true
      } label: {
        Text("Save")
          .font(.system(size: 18))
          .frame(maxWidth: .infinity)
          .padding(.vertical, 12)
          .foregroundStyle(.white)
          .background(Color.black)
          .clipShape(RoundedRectangle(cornerRadius: 10))
      }
      .buttonStyle(.plain)
      .padding(.top, 8)

      if showSummary {
        VStack(alignment: .leading, spacing: 10) {
          Text("Summary")
            .font(.system(size: 19, weight: .bold))

          Text(
            "\(name), \(age), \(country), "
              + "\(isPublic ? "public" : "private")"
          )
          .font(.system(size: 17))
          .fixedSize(horizontal: false, vertical: true)
        }
        .foregroundStyle(Color.green)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color.green.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 13))
        .padding(.top, 8)
      }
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
          Color.gray.opacity(0.3),
          lineWidth: 1.5
        )
    }
    .padding(18)
    .background(Color(.systemGray6))
  }
}

#Preview {
  ProfileEditorView()
}
