import SwiftUI

struct BasicGridView: View {
    var body: some View {
        Grid(alignment: .bottom, horizontalSpacing: 10, verticalSpacing: 10){
            GridRow {
                Text("Hello")
                Image(systemName: "star")
            }
            Color.blue
                .frame(height: 100)
            GridRow {
                Image(systemName: "hand.wave")
                Text("Hello")
            }
            Color.red
                .frame(height: 100)
        }
    }
}

#Preview {
    BasicGridView()
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Basic grid") { BasicGridView() }
                NavigationLink("Uneven grid") { JaggedGridView() }
                NavigationLink("Calculator layout") { Calc() }
                NavigationLink("Button modifier") { TextButtonModifierExampleView() }
            }
            .navigationTitle("Grid Examples")
        }
    }
}
