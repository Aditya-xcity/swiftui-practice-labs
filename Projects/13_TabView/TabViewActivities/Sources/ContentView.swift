import SwiftUI

struct ClockTabsActivityView: View {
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
        }
        .tabViewStyle(.sidebarAdaptable)
    }
}

#Preview {
    ClockTabsActivityView()
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Clock tabs") { ClockTabsActivityView() }
                NavigationLink("Task tabs") { TaskTabsView() }
                NavigationLink("Nested tabs") { AppTabView() }
            }
            .navigationTitle("Tab View Activities")
        }
    }
}
