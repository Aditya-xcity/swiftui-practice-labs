import SwiftUI

struct GreetingApp: View {
  @State private var firstName = ""
  @State private var lastName = ""

  private var trimmedFirstName: String {
    firstName.trimmingCharacters(in: .whitespacesAndNewlines)
  }

  private var trimmedLastName: String {
    lastName.trimmingCharacters(in: .whitespacesAndNewlines)
  }

  var body: some View {
    ZStack {

      VStack(alignment: .leading) {
        Text("Greeting app")
          .font(.system(size: 30, weight: .bold))
          .fontWeight(.bold)
          .padding(.bottom, 20)

        TextField("Enter first name", text: $firstName)
          .font(.system(size: 22))
          .padding(12)
          .background(Color.white)
          .overlay {
            RoundedRectangle(cornerRadius: 11)
              .stroke(Color.gray.opacity(0.45), lineWidth: 1.5)
          }
          .clipShape(RoundedRectangle(cornerRadius: 11))

        TextField("Enter last name", text: $lastName)
          .font(.system(size: 22))
          .padding(12)
          .background(Color.white)
          .overlay {
            RoundedRectangle(cornerRadius: 11)
              .stroke(Color.gray.opacity(0.45), lineWidth: 1.5)
          }
          .clipShape(RoundedRectangle(cornerRadius: 11))
          .padding(.top, 14)

        if !trimmedFirstName.isEmpty && !trimmedLastName.isEmpty {
          Text("Welcome, \(trimmedFirstName) \(trimmedLastName)!")
            .font(.system(size: 30, weight: .bold))
            .foregroundStyle(.primary)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
        }

        Spacer(minLength: 50)
      }
      .padding(24)
      .frame(maxWidth: 600, maxHeight: 500)
      .background(Color.white)
      .clipShape(RoundedRectangle(cornerRadius: 30))
      .overlay {
        RoundedRectangle(cornerRadius: 28)
          .stroke(Color(red: 0.87, green: 0.86, blue: 0.82), lineWidth: 2)
      }
      .padding(24)
    }
  }
}

#Preview {
  GreetingApp()
}
