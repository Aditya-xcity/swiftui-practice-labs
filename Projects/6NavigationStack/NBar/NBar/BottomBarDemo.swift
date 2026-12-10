//
//  BottomBarDemo.swift
//  NBar
//

import SwiftUI

struct BottomView: View {
    @State var items = 0
    var body: some View {
        NavigationStack {
            Text("Items: \(items)")
                .font(.title)
                .navigationTitle("Cart")
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(.indigo, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
                .toolbar  {
                    
                    ToolbarItemGroup(placement: .bottomBar){
                        Button("Minus", systemImage: "minus"){
                            items -= 1
                        }
                        Spacer()
                        Button("Plus", systemImage: "plus"){
                            items += 1
                        }
                    }
                }
        }
    }
}

#Preview {
    BottomView()
}
