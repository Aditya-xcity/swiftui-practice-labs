import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Greeting") { GreetingView() }
                NavigationLink("Light switch") { LightSwitchView() }
                NavigationLink("Counter") { CounterView() }
                NavigationLink("Colors with buttons") { FavoriteColorButtonsView() }
                NavigationLink("Colors with a picker") { FavoriteColorPickerView() }
                NavigationLink("Password") { PasswordCheckerView() }
                NavigationLink("Tip calculator") { TipCalculatorView() }
                NavigationLink("Coffee") { CoffeeOrderView() }
                NavigationLink("Login") { LoginView() }
                NavigationLink("Settings") { SettingsView() }
                NavigationLink("Profile") { ProfileEditorView() }
                NavigationLink("Quiz setup") { QuizSetupView() }
            }
            .navigationTitle("State and Bindings")
        }
    }
}

#Preview { ContentView() }
