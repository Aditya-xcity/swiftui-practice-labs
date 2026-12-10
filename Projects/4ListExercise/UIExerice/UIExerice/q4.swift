//
//  q4.swift
//  UIExerice
//

import SwiftUI

struct ShoppingList: View {
    var fruits: [String] = ["Apple", "Banana", "Mango"]
    var vegetables: [String] = ["Carrot", "Potato", "Spinach"]
    var dairy: [String] = ["Milk", "Paneer", "Curd"]
    var body: some View {
        NavigationView{
            List{
                Section{
                    ForEach(fruits, id: \.self) { fruit in
                        Text(fruit)
                    }
                } header: {
                    Text("FRUITS")
                }
                Section{
                    ForEach(vegetables, id: \.self) { vegi in
                        Text(vegi)
                    }
                } header: {
                    Text("VEGETABLES")
                }
                Section{
                    ForEach(dairy, id: \.self) { d in
                        Text(d)
                    }
                } header: {
                    Text("DAIRY")
                }
            }
            .navigationTitle("Shopping List")
        }
    }
}

#Preview {
    ShoppingList()
}
