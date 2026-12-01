import SwiftUI

struct GreetingView: View {
  @State private var firstName = ""
  @State private var lastName = ""

  var body: some View {
    VStack(spacing: 20) {
      Text("Greeting App")
        .font(.largeTitle)
      TextField("First name", text: $firstName)
        .textFieldStyle(.roundedBorder)
      TextField("Last name", text: $lastName)
        .textFieldStyle(.roundedBorder)
      if !firstName.isEmpty && !lastName.isEmpty {
        Text("Welcome, \(firstName) \(lastName)!")
          .font(.title2)
      }
      Spacer()
    }
    .padding()
  }
}

#Preview {
  GreetingView()
}
