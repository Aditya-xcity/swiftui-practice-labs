import SwiftUI

struct ProfileEditorView: View {
    @State private var name = ""
    @State private var email = ""
    @State private var age = 18
    @State private var country = "India"
    @State private var isPublic = false
    @State private var saved = false

    var body: some View {
        VStack(spacing: 15) {
            Text("Edit profile")
                .font(.title)

            TextField("Name", text: $name)
                .textFieldStyle(.roundedBorder)

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)

            if !email.isEmpty && (!email.contains("@") || !email.contains(".")) {
                Text("Enter a valid email")
                    .foregroundStyle(.red)
            }

            Stepper("Age: \(age)", value: $age, in: 1...100)

            Picker("Country", selection: $country) {
                Text("India").tag("India")
                Text("USA").tag("USA")
                Text("UK").tag("UK")
                Text("Canada").tag("Canada")
                Text("Japan").tag("Japan")
                Text("Australia").tag("Australia")
                Text("France").tag("France")
                Text("Germany").tag("Germany")
            }

            Toggle("Make profile public", isOn: $isPublic)

            Button("Save") {
                saved = true
            }
            .disabled(name.isEmpty || !email.contains("@") || !email.contains("."))

            if saved {
                Text("\(name), \(age), \(country), \(isPublic ? "Public" : "Private")")
                    .padding()
            }
        }
        .padding()
    }
}

#Preview {
    ProfileEditorView()
}
