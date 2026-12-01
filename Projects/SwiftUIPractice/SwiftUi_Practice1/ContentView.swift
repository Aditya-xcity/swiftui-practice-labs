import SwiftUI

struct ContentView: View {
  var body: some View {
    NavigationStack {
      List {
        NavigationLink("Greeting") { GreetingApp() }
        NavigationLink("Light switch") { LightSwitch() }
        NavigationLink("Counter") { CounterView() }
        NavigationLink("Favorite color") { FavoriteColorView() }
        NavigationLink("Password checker") { PasswordCheckerView() }
        NavigationLink("Tip calculator") { TipCalculatorView() }
        NavigationLink("Coffee order") { CoffeeOrderView() }
        NavigationLink("Login") { LoginView() }
        NavigationLink("Settings") { SettingsView() }
        NavigationLink("Edit profile") { ProfileEditorView() }
        NavigationLink("Quiz setup") { QuizSetupView() }
      }
      .navigationTitle("SwiftUI Practice")
    }
  }
}

#Preview { ContentView() }
