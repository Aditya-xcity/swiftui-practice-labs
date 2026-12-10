//
//  ContentView.swift
//  tabb
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("WorldClock", systemImage: "globe") {
                Text("WorldClock")
                    .font(.largeTitle)
            }
            Tab("Alarm", systemImage: "alarm"){
                Text("Alarm")
                    .font(.largeTitle)
            }
            Tab("StopWatch", systemImage: "stopwatch") {
                Text("StopWatch")
                    .font(.largeTitle)
            }
            Tab("Timer", systemImage: "timer") {
                Text("Timer")
                    .font(.largeTitle)
            }
            Tab("Timer", systemImage: "timer") {
                Text("Timer")
                    .font(.largeTitle)
            }
            Tab("Timer", systemImage: "timer") {
                Text("Timer")
                    .font(.largeTitle)
            }
            Tab("Timer", systemImage: "timer") {
                Text("Timer")
                    .font(.largeTitle)
            }
        }
        .tabViewStyle(.sidebarAdaptable)
    }
}

#Preview {
    ContentView()
}
