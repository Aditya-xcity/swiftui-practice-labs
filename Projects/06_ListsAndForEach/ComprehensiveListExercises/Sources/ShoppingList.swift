import SwiftUI

struct ShoppingItem: Identifiable {
    let id = UUID()
    var name: String
}

struct ShoppingList: View {

    let fruits: [ShoppingItem] = [
        ShoppingItem(name: "Apple"), ShoppingItem(name: "Banana"), ShoppingItem(name: "Strawberry"),
        ShoppingItem(name: "Mango"), ShoppingItem(name: "Kiwi"), ShoppingItem(name: "Grapes"),
    ]
    let vegetables: [ShoppingItem] = [
        ShoppingItem(name: "Tomato"), ShoppingItem(name: "Cucumber"), ShoppingItem(name: "Bell Pepper"),
        ShoppingItem(name: "Potato"), ShoppingItem(name: "Carrot"),
    ]
    let dairy: [ShoppingItem] = [
        ShoppingItem(name: "Milk"), ShoppingItem(name: "Cheese"), ShoppingItem(name: "Paneer"),
        ShoppingItem(name: "Curd"),
    ]

    var body: some View {

        List {
            Section {
                ForEach(fruits) {
                    Text($0.name)
                }
            } header: {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Shopping List")
                        .font(.title)
                        .bold()
                        .foregroundStyle(.primary)

                    Text("Fruits")
                        .foregroundStyle(.gray)
                }
            }

            Section {
                ForEach(vegetables) {
                    Text($0.name)
                }
            } header: {
                Text("Vegetables")
                    .foregroundStyle(.gray)
            }

            Section {
                ForEach(dairy) {
                    Text($0.name)
                }
            } header: {
                Text("Dairy")
                    .foregroundStyle(.gray)
            }

        }
    }
}

#Preview {
    ShoppingList()
}
