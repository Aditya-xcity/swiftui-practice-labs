//
//  PageStyleView.swift
//  tabb
//

import SwiftUI

struct PageStyleView: View {
    var body: some View {
        TabView {
            Tab("Tab1", systemImage: "tab"){
                Text("Welcome to Page 1")
                    .font(.largeTitle)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.red.opacity(0.5))
            }
            Tab("Tab2", systemImage: "tab"){
                Text("Welcome to Page 2")
                    .font(.largeTitle)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.green.opacity(0.5))
            }
            Tab("Tab3", systemImage: "tab"){
                Text("Welcome to Page 3")
                    .font(.largeTitle)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.blue.opacity(0.5))
            }
        }
        .tabViewStyle(.page)
        .ignoresSafeArea()
    }
}

#Preview {
    PageStyleView()
}
