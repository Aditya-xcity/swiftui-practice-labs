import SwiftUI

struct GreetingView: View {
    @State private var firstName: String = ""
    @State private var lastName: String = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("Greeting App")
                .font(.title)
                .bold()
                .offset(x: -100)

            TextField("Enter first name", text: $firstName)
            TextField("Enter last name", text: $lastName)
            GreetingMessageView(firstName: $firstName, lastName: $lastName)
        }
        .padding(40)
    }
}

struct GreetingMessageView: View {
    @Binding var firstName: String
    @Binding var lastName: String

    var body: some View {
        if !firstName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !lastName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        {
            Text("Welcome, \(firstName) \(lastName)!")
                .font(.title2)
                .bold()
        }
    }
}

#Preview {
    GreetingView()
}
