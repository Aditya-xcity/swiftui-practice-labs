// xcode: set sdk=iOS

//
//  Exercise1_FruitGuide.swift
//  NavigationStack_Exercises_Solutions
//

import SwiftUI

struct FruitListView: View {
    let fruits = ["Apple", "Banana", "Mango", "Orange"]

    var body: some View {
        NavigationStack {
            List(fruits, id: \.self) { fruit in
                NavigationLink(destination: FruitDetailView(name: fruit)) {
                    Text(fruit)
                }
            }
            .navigationTitle("Fruits")
        }
    }
}

struct FruitDetailView: View {
    let name: String

    var description: String {
        switch name {
        case "Apple":
            return "A sweet and crunchy fruit."
        case "Banana":
            return "A soft fruit rich in potassium."
        case "Mango":
            return "A sweet tropical fruit."
        case "Orange":
            return "A juicy fruit rich in vitamin C."
        default:
            return "A tasty and healthy fruit."
        }
    }

    var body: some View {
        VStack(spacing: 12) {
            Text(name)
                .font(.largeTitle)
                .bold()

            Text(description)
                .font(.title3)
        }
        .padding()
        .navigationTitle(name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    FruitListView()
}
