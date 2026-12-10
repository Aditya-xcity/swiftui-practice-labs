import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Greeting") { GreetingView() }
                NavigationLink("Light switch") { LightSwitchView() }
                NavigationLink("Counter") { CounterView() }
                NavigationLink("Favorite color") { FavoriteColorView() }
                NavigationLink("Password checker") { PasswordCheckerView() }
                NavigationLink("Tip calculator") { TipCalculatorView() }
                NavigationLink("Coffee order") { CoffeeOrderView() }
                NavigationLink("Login") { LoginView() }
                NavigationLink("Settings") { SettingsView() }
                NavigationLink("Profile editor") { ProfileEditorView() }
                NavigationLink("Quiz setup") { QuizSetupView() }
            }
            .navigationTitle("Control Exercises")
        }
    }
}

#Preview {
    ContentView()
}
