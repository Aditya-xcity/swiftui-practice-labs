//
//  ContentView.swift
//  sceneTry
//

import SwiftUI

struct ContentView: View {
    @Environment(\.colorScheme) var colorScheme
    //to have a mutable value inside a view we have to define it as a @State
    @State var count: Int = 0
    var body: some View {
        VStack {
            Text("Hello, World!")
            Text(colorScheme == .dark ? "Dark Mode" : "Light Mode")
            Divider()
            Text("\(count)")
            Button("Tap This")
            {
                count += 1
            }
            .padding()
            .background(.black)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            Button("Reset")
            {
                count = 0
            }
            .padding()
            .background(.black)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
