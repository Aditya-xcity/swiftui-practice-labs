//
//  ContentView.swift
//  NBar
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            Text("Graphic Era University")
                .navigationTitle("Placement")
                .toolbar  {
                    ToolbarItemGroup(placement: .topBarTrailing) {
                        Button("Share", systemImage: "square.and.arrow.up") {}
                        Button("Fav", systemImage: "heart") {
                            print("Heart")
                        }
                        Button("Add", systemImage: "plus") {}
                    }
                    ToolbarItemGroup(placement: .bottomBar){
                        Button("Hello"){}
                        Spacer()
                        Button("Hello World"){}
                    }
                }
        }
    }
}

#Preview {
    ContentView()
}
