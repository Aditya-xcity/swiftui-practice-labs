import SwiftUI

struct Book: Identifiable {
    var id = UUID()
    var name: String
}

struct ContentView: View {
    var mysteryBooks: [Book] = [
        Book(name: "The Silent Patient"),
        Book(name: "Gone Girl"),
        Book(name: "The Girl on the Train"),
        Book(name: "The Girl Who Played with Fire"),
        Book(name: "The Night Circus"),
        Book(name: "The Vanishing Half"),
    ]

    var scifiBooks: [Book] = [
        Book(name: "Dune"),
        Book(name: "Neuromancer"),
        Book(name: "Snow Crash"),
        Book(name: "Foundation"),
    ]

    var body: some View {
        List {
            Section {
                Text("Mystery Books")
                    .font(.title)
                    .bold()

                ForEach(mysteryBooks) {
                    Text($0.name)
                }
            }

            Section {
                Text("Science Fiction Books")
                    .font(.title)
                    .bold()

                ForEach(scifiBooks) {
                    Text($0.name)
                }
            }
        }

    }
}

#Preview {
    ContentView()
}
