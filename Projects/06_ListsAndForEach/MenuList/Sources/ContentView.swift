import SwiftUI

struct Menu: Identifiable {
    var id = UUID()
    var item: String
}

struct ContentView: View {
    var breakfast: [Menu] = [
        Menu(item: "Omelette 🍳"),
        Menu(item: "Pancakes 🥞"),
        Menu(item: "Bagel 🥯"),
        Menu(item: "Croissant 🥐"),
        Menu(item: "Smoothie 🧋"),
        Menu(item: "Coffee ☕️"),
    ]

    var lunch: [Menu] = [
        Menu(item: "Caesar Salad 🥗"), Menu(item: "Spaghetti Aglio E Olio 🍝"),
        Menu(item: "Pizza 🍕"),
        Menu(item: "Apple Pie 🥧"),
        Menu(item: "Kimchi Fried Rice 🥙"),
        Menu(item: "Dumplings 🥟"),
    ]

    var dinner: [Menu] = [
        Menu(item: "Tacos 🌮"),
        Menu(item: "Burrito 🌯"),
        Menu(item: "Bento Box 🍱"),
        Menu(item: "Curry Rice 🍛"),
        Menu(item: "Doughnuts 🍩"),
    ]

    var body: some View {
        List {
            Section {
                ForEach(breakfast) {
                    Text($0.item)
                }
            } header: {
                Text("Breakfast")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.primary)
            } footer: {
                Text("A delightful start of the day!")
            }
            Section {
                ForEach(lunch) {
                    Text($0.item)
                }
            } header: {
                Text("Lunch")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.primary)
            } footer: {
                Text("Savor the rich flavors!")
            }
            Section {
                ForEach(dinner) {
                    Text($0.item)
                }
            } header: {
                Text("Dinner")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.primary)
            } footer: {
                Text("Finish off the day with some delicious food!")
            }
        }
    }
}

#Preview {
    ContentView()
}
