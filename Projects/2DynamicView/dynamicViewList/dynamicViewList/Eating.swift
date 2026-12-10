//
//  Eating.swift
//  dynamicViewList
//

import SwiftUI

struct Food: Identifiable {
    var id = UUID()
    var name: String
    
    init(_ name: String){
        self.name = name
    }
}

struct Eating : View {
    @State var breakfast: [Food] = [Food("Aalu Paratha"), Food("Milk"), Food("Sandwich")]
    @State var lunch: [Food] = [Food("Daal Makhni"), Food("Rice"), Food("Roti")]
    @State var dinner: [Food] = [Food("Shahi Paneer"), Food("Naan"), Food("Pasta")]
    var body: some View {
        List {
            Section {
                ForEach(breakfast) {
                    Text($0.name)
                }
            } header: {
                Text("Breakfast")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.black)
            } footer: {
                Text("Light breakfast to start the day")
            }
            Section {
                ForEach(lunch) {
                    Text($0.name)
                }
            } header: {
                Text("Lunch")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.black)
            } footer: {
                Text("Filling lunch to complete you calories")
            }
            Section {
                ForEach(dinner) {
                    Text($0.name)
                }
            } header: {
                Text("Dinner")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.black)
            } footer: {
                Text("Delicious dinner to finish the day")
            }
        }
    }
}

#Preview {
    Eating()
}
