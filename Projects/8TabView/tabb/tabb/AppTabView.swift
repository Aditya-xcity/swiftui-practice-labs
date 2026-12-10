//
//  GameView.swift
//  tabb
//

import SwiftUI

struct AppTabView: View {
    var body: some View {
        TabView {
            Tab("Today", systemImage: "doc.text.image") {
                TodayView()
            }
            Tab("Games", systemImage: "gamecontroller.fill"){
                GameView()
            }
            Tab("Apps", systemImage: "square.stack.3d.up.fill") {
                AppsView()
            }

            
        }
    }
}

#Preview {
    AppTabView()
}
